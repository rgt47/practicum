# Review 1 Brief for Review Agents
*2026-11-26 09:16 PST*

You are one of eleven agents conducting a critical review of the
textbook *Biostatistics Practicum*. Read this brief, then the review
prompt, then your assigned files. All paths are absolute; the
repository root is `/Users/zenn/prj/tch/02-practicum` (abbreviated
`$REPO` below, but always use the full path in tool calls).

1. **Review prompt (read in full first):**
   `/Users/zenn/prj/tch/02-practicum/docs/review-1-prompt.md`. It
   defines the reader, the author's goals, the three viewpoints, the
   settled and open tensions, and what to assess. Do not relitigate
   what it marks settled.
2. **Book source:** `$REPO/analysis/report/*.qmd`. Cite only these
   paths. Never cite `analysis/report-vol1/`, `-vol2/`, `-vol3/`
   (generated copies) or anything under `_freeze/` or `_book/`.
3. **Your assignment:** see the table at the end of this brief.

## Hard rules

- **Edit nothing** except your own raw report,
  `$REPO/docs/review-1/raw/<your-id>.md`.
- **No renders, no package installs, no `renv` restore, no
  containers, no execution of book code.** A render rewrites the
  tracked `_freeze/` and `_book/`. Read-only commands only (`grep`,
  `sed -n`, `wc`, `git log`, `git show`). Record 'No code executed'
  in your report header.
- **Read every assigned file in full**, in chunks of up to 400 lines
  if long. List each file with its line count in your report header,
  so the lead can confirm coverage.
- **Prior work.** Read `$REPO/REFACTOR-PLAN.md` before writing
  findings. It is about 3,400 lines; the Read tool stops at 2,000, so
  read it in chunks (offset 1, 1000, 2000, 3000). At minimum read:
  the executive summary (lines 132 to 210), Part 3 house rules (1616
  to 1684), Part 6 correctness register (2037 to 2143), the Phase E
  to K implementation record (2486 to 2641), Part 11 decisions (2728
  to 2857), and Part 13 (2989 onward). Then grep for your chapter
  file prefixes in the plan, `$REPO/DEEP-REVIEW.md`,
  `$REPO/REVIEW-CHECKLIST.md`, `$REPO/STA199-ASSESSMENT.md`,
  `$REPO/docs/review-white-paper.md`, and
  `$REPO/docs/voice-pass-concerns.md`.
- **Stale numbering in the plan.** Chapter numbers in the plan are
  file prefixes, and some predate the Phase I restructure:
  `07-rrtools` was merged into `10-zzcollab`; `20b-ci` was merged
  into `20-testing`; `12-rmd-workflow` became
  `I-rmd-migration.qmd`; `12b` was split into `12b-acquisition` and
  `12c-apis`. About 28 commits postdate Part 13 of the plan,
  including two book-wide prose passes (`63df7f4`, `9fee260`), a
  factual fix pass (`c0f0356`), and the first-quarter move
  (`e65549e`). Run `git -C $REPO log --oneline e584ec8..HEAD` to see
  them, and `git -C $REPO log --oneline -- analysis/report/<file>`
  for your files. A fix recorded in the plan may since have been
  altered by a later commit; check the current source.
- **Every finding** carries `file:line`, a verbatim quote of at most
  25 words, severity, viewpoint, evidence status, and prior-work
  status: 'new', 'reopens Dxx', or 'fix for Finding NN incomplete'.
  Do not re-raise a finding recorded as fixed unless the current
  source shows the fix absent.
- **Verbatim quotes.** Copy the quote exactly from the source,
  including punctuation and backticks. You may span a line break
  (write it as a single space). Use `...` only to join two exact
  fragments from the same passage. The lead checks every quote by
  script against the source; a quote that does not match is dropped.
- **Evidence labels.** 'verified' requires a URL you opened (give it
  with the access date) or a command and its output. 'inspected'
  means you read the source and confirmed it. 'inferred' means
  consistent with the pattern, not checked. Anything about current
  versions, prices, policies, or regulations that you did not check
  on the web is 'unverified', because model training data lags the
  review date (2026-11-26).
- **Web queries stay generic.** No author name, email, repository
  name, book title, or project details in any query or URL.
- **Quarto hazard.** In your report, never write a backticked span
  that begins with `r` and a space (it executes as inline R if the
  report is ever rendered). Write `r` code as plain text.
- **Style of your report.** US English, no em dashes, single quotes
  in prose, scholarly tone, no emojis.

## Raw-report format

Write `$REPO/docs/review-1/raw/<your-id>.md` with exactly this
structure. Field names must appear exactly as shown, one per line,
because a script parses them.

```
# Raw report <your-id>
*YYYY-MM-DD HH:MM TZ*

## Header
- Agent: <your-id>
- Files read in full: <file> (<N> lines), ...
- Files only inspected: ...
- Code executed: No code executed
- Web sources opened: <count> (list in findings)

## Chapter summaries
### <file>
- Verdict: <two or three sentences, for the stated reader>
- Goals: persuasion <met|partly|not met|n/a>; novice access <...>;
  accuracy and currency <...>; course and self-study <...>
- Strengths to keep: <terse bullets>

## Findings

### <your-id>-01
File: analysis/report/<file>.qmd
Line: <line number>
Quote: <verbatim, at most 25 words>
Severity: blocking | major | minor
Viewpoint: student | PI | referee
Evidence: verified (<URL, accessed date> or <command>) | inspected | inferred | unverified
Prior: new | reopens Dxx | fix for Finding NN incomplete
Section: 5.1 | 5.2 | 5.3 | 5.4 | 5.5 | 5.6
Problem: <what is wrong>
Why it matters: <for this reader>
Fix: <concrete wording, a specific example to add, or a specific cut>

### <your-id>-02
...

## Notes for the lead
<cross-chapter observations, contradictions with other chapters,
anything you could not check>
```

Severity: **blocking** (wrong, misleading, or loses the reader),
**major** (weakens the book materially), **minor**. Aim for depth
over count: a finding without a concrete fix is not finished. For a
section-wide or chapter-wide problem, anchor it at the first
occurrence and list other line numbers in Problem.

## Assignments

Words include code. Every file in `analysis/report/` that is part of
the book has exactly one owner.

| ID | Files (in book order) | Words | Special duties |
|---|---|---|---|
| A-open | `half-title`, `copyright`, `index`, `contents`, `preface`, `conventions`, `00-intro`, `part-1`, `01-why`, `03-team-science` | about 21k | **Persuasion first (5.1) is your top priority.** Produce a full inventory table of every motivating case in your files (case, `file:line`, discipline, year, source cited, your judgment of accuracy, currency, sourcing, and vividness). Answer each of the PI's four objections in prompt 5.1: where the book answers it, how well, and what to add. Judge the framing tension (prompt Section 2) as it appears in the opening. |
| B-tool1 | `02b-deidentification`, `part-2`, `04b-shell`, `04-workstation`, `05-git-solo`, `05b-git-teams` | about 29k | Failure paths on Windows, WSL, and managed laptops without admin rights. |
| C-tool2 | `08-renv`, `09-docker`, `10-zzcollab`, `21-ai-coding` | about 31k | Author-tool compliance in `10-zzcollab` (community tool first; reader without `zzcollab` can follow). LLM governance and agent safety in `21`. |
| D-data1 | `part-3`, `12b-acquisition`, `12c-apis`, `13-wrangling`, `14-types`, `14b-functions` | about 28k | Overlap with *R for Data Science* 2e (decision 13 cut the generic verb tours; check it held). |
| E-data2 | `15-joins`, `15b-databases`, `16-graphics`, `17-missing`, `02c-deident-practice` | about 33k | Statistical correctness of `17` (complete-case conditions, MMRM, tipping point; Finding 25 history). |
| F-repro | `part-4`, `11-quarto`, `10b-targets`, `06-cloud`, `part-5`, `18-analysis-plan` | about 36k | Estimands and SAP correctness in `18` against ICH E9(R1); whether the zzrctsim simulation-study feature of decision 22 exists anywhere (the lead found no `zzrctsim` in the book). |
| G-practice | `20-testing`, `part-6`, `19-cdisc`, `22-sas` | about 32k | Pharmaceutical correctness (CDISC, SAS, R submissions, double programming). |
| H-cases | `part-7`, `23-penguins`, `24-adni`, `25d-ethics`, `25c-federal` | about 28k | Compliance correctness of `25c`; causal language in `23` and `25d`. |
| I-close | `25b-communicating`, `part-8`, `25-synthesis`, `G-instructor-guide` | about 27k | Whether the capstone is doable; whether the instructor guide's schedule agrees with the preface's one-quarter core and the two-quarter sequence. |
| J-cross | Appendices `C-alternative-wrangling`, `D-peer-survey`, `E-lab-software`, `F-glossary`, `H-tooling`, `I-rmd-migration`, `J-cheat-sheets`, `K-interactive-deliverables`, `credits`, `colophon`, `references`; the volume front pages `vol1-about`, `vol1-part-1`, `vol1-part-3`, `vol1-preview`, `vol2-about`, `vol2-part-7`, `vol3-about`, `vol3-compliance`; the shared partials `_habits.md`, `_pipeline.R`, `_variables.yml` | about 18k, plus book-wide greps | **Cross-cutting analyses across all chapters, by grep:** (1) audience framing: every place the book addresses biostatisticians only, and whether data science readers are ever addressed; (2) author-tool compliance: every `zz*` mention, classified as community-tool-first or not, with disclosure at point of use or not; (3) the one-quarter core: does it agree across `preface.qmd`, `00-intro.qmd`, `G-instructor-guide.qmd`, and the `vol*-about` pages, and does any core chapter depend on a non-core chapter; (4) glossary and acronym consistency: terms used in chapters but absent from `F-glossary`, acronyms never expanded; (5) aging phrases: 'recently', 'new', 'now', 'currently', 'today', explicit years, and version numbers, as a table; (6) house style: em dashes, double-quoted prose, British spellings. Quote `--include='*.qmd'` in grep (the shell is zsh). |
| K-web | No chapter files; web verification | n/a | See below. |

### K-web duties

Load `WebSearch` with ToolSearch (`select:WebSearch`) and use
`WebFetch` if your tool set has it; otherwise use `curl -sL` on the
primary document and grep its text. Prefer primary sources
(regulators, standards bodies, vendors' own release notes and
documentation, original papers). Summary pages can lag binding
documents; for policies, open the binding document.

First, so you do not redo earlier work, read Part 13 of
`$REPO/REFACTOR-PLAN.md` (line 2989 onward) and the diffs of the
October verification commits:
`git -C $REPO show 2d65488 c3afff8 -- 'analysis/report/*.qmd'`.

Then produce three sections in `$REPO/docs/review-1/raw/K-web.md`,
using the Findings format for any book claim you find wrong or stale
(with `file:line` from a grep of `analysis/report/`):

1. **Currency checklist** as of 2026-11-26: for each item in prompt
   5.4, the current state (version, date, status) with URL and access
   date, the book's claim (`file:line`, by grep), and a verdict:
   current, stale, wrong, or not covered.
2. **Motivating cases in the opening.** Grep `preface.qmd`,
   `00-intro.qmd`, and `01-why.qmd` for the cases they cite (named
   incidents, retractions, statistics, policy dates). Verify each
   against a primary source: correct, needs a caveat, wrong, or
   could not verify.
3. **Case bank.** 12 to 18 real, well-documented cases spanning
   several disciplines (clinical trials, epidemiology, genomics,
   economics, psychology, public policy, machine learning, industry
   data science), each showing a reproducibility, data-handling,
   code, or analysis failure, or a success that the book's habits
   would have produced or prevented. For each: a one-line summary,
   the lesson, a primary citation (DOI or official URL), and verified
   (you opened it) or unverified. Include several that speak to a
   data science reader, not only a biostatistician.
