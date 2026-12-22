#!/usr/bin/env python3
"""Build the PDFs for a marked-PDF copyedit of one chapter.

    python3 tools/review-chapter.py mark    01-why
    python3 tools/review-chapter.py list    01-why
    python3 tools/review-chapter.py freeze  01-why
    python3 tools/review-chapter.py render  01-why
    python3 tools/review-chapter.py compare 01-why

The cycle, in order:

1. 'mark' renders the chapter with line numbers in the margin and opens
   the copy in Preview. Highlight the old words and put the new wording
   in the note; strike out text to delete it. Save.
2. 'list' shows every saved mark and the source lines it maps to, then
   prints the two Claude Code commands for step 3.
3. In Claude Code, '/vr-edits resolve' writes the edit list and
   '/vr-edits apply' changes the .qmd. This script never edits the .qmd,
   because the list has to be reviewed between those two commands.
4. 'freeze' re-executes the edited chapter and updates its folder under
   _freeze/. Commit that folder together with the .qmd.
5. 'render' builds the updated PDF, without line numbers.
6. 'compare' opens the marked and updated PDFs side by side.

PDFs go to $VOICE_REVIEW_DIR/_marks (default ~/prj/admin/review/_marks)
as practicum__<chapter>.pdf and practicum__<chapter>-updated.pdf. A
marked copy that would be overwritten is moved to _archive first.

Each build runs in a temporary copy of the tracked files, uncommitted
changes included, so _quarto.yml and the published book never see the
line numbers. Limits of a one-chapter build:

- Links to other chapters print as '?@sec-...'.
- Text in callouts and tables has no line numbers, so marks there are
  not read. Give those edits with '/vr-edits resolve --text'.
- Code runs with this machine's main R library, not renv.lock. When the
  chapter's source matches its _freeze entry, no code runs at all.
"""
import argparse
import filecmp
import hashlib
import json
import os
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
REPORT = Path('analysis/report')
REVIEW = Path(os.environ.get('VOICE_REVIEW_DIR')
              or Path.home() / 'prj/admin/review')
MARKS = REVIEW / '_marks'
PDF_LINES = Path.home() / '.claude/skills/vr-edits/scripts/pdf_lines.py'
LINENO = ('\n\\usepackage[left]{lineno}\n'
          '\\AtBeginDocument{\\linenumbers}\n')

SIDE_BY_SIDE = '''
on run argv
  tell application "Finder" to set b to bounds of window of desktop
  set w to item 3 of b
  set h to item 4 of b
  set m to w div 2
  tell application "Preview"
    activate
    repeat with x in windows
      if name of x starts with (item 2 of argv) then
        set bounds of x to {m, 30, w, h}
      else if name of x starts with (item 1 of argv) then
        set bounds of x to {0, 30, m, h}
      end if
    end repeat
  end tell
end run
'''


CLOSE_IF_SAVED = '''
on run argv
  if application "Preview" is not running then return "closed"
  tell application "Preview"
    repeat with d in (documents whose path is (item 1 of argv))
      if modified of d then return "unsaved"
    end repeat
    close (documents whose path is (item 1 of argv)) saving no
  end tell
  return "closed"
end run
'''


def unit(stem):
  return f'practicum__{stem}'


def marked_pdf(stem):
  return MARKS / f'{unit(stem)}.pdf'


def updated_pdf(stem):
  return MARKS / f'{unit(stem)}-updated.pdf'


def need(path, hint):
  if not path.exists():
    sys.exit(f'review-chapter: {path} not found; {hint}')


def is_frozen(stem, fmt):
  """True when _freeze holds results for the chapter as it now stands."""
  entry = ROOT / REPORT / '_freeze' / stem / 'execute-results' / f'{fmt}.json'
  if not entry.exists():
    return False
  source = (ROOT / REPORT / f'{stem}.qmd').read_bytes()
  return json.loads(entry.read_text())['hash'] == \
    hashlib.md5(source).hexdigest()


def one_chapter_config(report, stem, numbered, html, freeze):
  config = report / '_quarto.yml'
  q = yaml.safe_load(config.read_text())
  q['project'].pop('pre-render', None)
  q.pop('website', None)
  for key in ('appendices', 'downloads', 'cover-image'):
    q['book'].pop(key, None)
  q['book']['chapters'] = ['index.qmd', f'{stem}.qmd']
  pdf = q['format']['pdf']
  pdf['toc'] = False
  pdf['include-before-body'] = {'text': ''}
  if numbered:
    pdf['include-in-header']['text'] += LINENO
  if not html:
    q['format'] = {'pdf': pdf}
  q['execute']['freeze'] = freeze
  config.write_text(yaml.safe_dump(q, sort_keys=False, allow_unicode=True))
  (report / 'index.qmd').write_text(
    f'# Review copy {{.unnumbered}}\n\nChapter source: {stem}.qmd\n')


def build(stem, work, numbered=False, html=False):
  """Render one chapter in 'work'; return that copy's report folder."""
  listed = subprocess.run(['git', 'ls-files', '-z'], cwd=ROOT, check=True,
                          capture_output=True).stdout
  subprocess.run(['rsync', '-a', '--from0', '--files-from=-',
                  '--ignore-missing-args', f'{ROOT}/', f'{work}/'],
                 input=listed, check=True)
  report = Path(work) / REPORT
  # Quarto can still start R under 'freeze: auto' in a fresh copy, so
  # reuse is requested explicitly when the source hash matches.
  freeze = True if not html and is_frozen(stem, 'tex') else 'auto'
  print('review-chapter: ' + ('using frozen results' if freeze is True
                              else 'executing the chapter code'))
  one_chapter_config(report, stem, numbered, html, freeze)
  cmd = ['quarto', 'render'] + ([] if html else ['--to', 'pdf'])
  # The copy has no renv library of its own; without these, renv starts
  # an empty one and knitr is not found.
  env = dict(os.environ, RENV_CONFIG_AUTOLOADER_ENABLED='false',
             RENV_ACTIVATE_PROJECT='false')
  run = subprocess.run(cmd, cwd=report, env=env, text=True,
                       stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
  if run.returncode != 0:
    print(run.stdout[-4000:], file=sys.stderr)
    sys.exit('review-chapter: quarto render failed')
  return report


def built_pdf(report):
  pdfs = list((report / '_book').glob('*.pdf'))
  if len(pdfs) != 1:
    sys.exit(f'review-chapter: expected one PDF, found {len(pdfs)}')
  return pdfs[0]


def release(path):
  """Close Preview's window on 'path' before the file is replaced.

  Preview keeps showing the old pages after a replacement, and saving
  marks from that window would put the old pages back.
  """
  run = subprocess.run(['osascript', '-', str(path)], input=CLOSE_IF_SAVED,
                       text=True, capture_output=True)
  if run.returncode != 0:
    sys.exit(f'review-chapter: cannot check Preview: {run.stderr.strip()}')
  if run.stdout.strip() == 'unsaved':
    sys.exit(f'review-chapter: {path.name} has unsaved marks in Preview; '
             'save or close it first')


def show(path, opening):
  print(path)
  if opening:
    subprocess.run(['open', '-a', 'Preview', str(path)], check=True)


def cmd_mark(stem, opening):
  dest = marked_pdf(stem)
  release(dest)
  with tempfile.TemporaryDirectory(prefix='review-chapter-') as work:
    pdf = built_pdf(build(stem, work, numbered=True))
    MARKS.mkdir(parents=True, exist_ok=True)
    if dest.exists() and not filecmp.cmp(pdf, dest, shallow=False):
      stamp = time.strftime('%Y%m%d-%H%M%S')
      keep = REVIEW / '_archive' / f'{unit(stem)}-{stamp}' / '_marks'
      keep.mkdir(parents=True)
      shutil.move(dest, keep / dest.name)
      print(f'archived previous marked copy to {keep / dest.name}')
    shutil.copyfile(pdf, dest)
  show(dest, opening)


def cmd_list(stem, opening):
  pdf = marked_pdf(stem)
  need(pdf, f"run 'mark {stem}' first")
  need(PDF_LINES, 'the vr-edits skill is not installed')
  source = REPORT / f'{stem}.qmd'
  subprocess.run([sys.executable, '-I', str(PDF_LINES), 'annots', str(pdf),
                  str(source)], cwd=ROOT, check=True)
  print(f'\nIn Claude Code, from {ROOT}:\n'
        f'/vr-edits resolve {unit(stem)} --annots --file {source}'
        f' --pdf {pdf}\n/vr-edits apply {unit(stem)}')


def cmd_freeze(stem, opening):
  live = ROOT / REPORT / '_freeze' / stem
  with tempfile.TemporaryDirectory(prefix='review-chapter-') as work:
    fresh = build(stem, work, html=True) / '_freeze' / stem
    if not fresh.is_dir():
      sys.exit(f'review-chapter: {stem} has no executed code to freeze')
    shutil.copytree(fresh, live, dirs_exist_ok=True)
  if not (is_frozen(stem, 'html') and is_frozen(stem, 'tex')):
    sys.exit('review-chapter: _freeze does not match the chapter source')
  subprocess.run(['git', 'status', '--short', '--', str(live)], cwd=ROOT,
                 check=True)


def cmd_render(stem, opening):
  release(updated_pdf(stem))
  with tempfile.TemporaryDirectory(prefix='review-chapter-') as work:
    pdf = built_pdf(build(stem, work))
    MARKS.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(pdf, updated_pdf(stem))
  show(updated_pdf(stem), opening)


def cmd_compare(stem, opening):
  old, new = marked_pdf(stem), updated_pdf(stem)
  need(old, f"run 'mark {stem}' first")
  need(new, f"run 'render {stem}' first")
  subprocess.run(['open', '-a', 'Preview', str(old), str(new)], check=True)
  time.sleep(2)
  # Window titles may omit '.pdf', so match on the stem. The longer
  # '-updated' name is tested first in the AppleScript.
  subprocess.run(['osascript', '-', old.stem, new.stem], input=SIDE_BY_SIDE,
                 text=True, check=True)


COMMANDS = {'mark': cmd_mark, 'list': cmd_list, 'freeze': cmd_freeze,
            'render': cmd_render, 'compare': cmd_compare}


def main():
  parser = argparse.ArgumentParser(
    description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
  parser.add_argument('command', choices=COMMANDS)
  parser.add_argument('chapter', help="file name, e.g. '01-why'")
  parser.add_argument('--no-open', action='store_true',
                      help='build the PDF without opening Preview')
  args = parser.parse_args()
  stem = Path(args.chapter).name.removesuffix('.qmd')
  need(ROOT / REPORT / f'{stem}.qmd', 'give the chapter file name')
  COMMANDS[args.command](stem, not args.no_open)


if __name__ == '__main__':
  main()
