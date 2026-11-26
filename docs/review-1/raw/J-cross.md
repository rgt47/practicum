# Raw report J-cross
*2026-11-26 09:35 PST*

## Header
- Agent: J-cross
- Files read in full: C-alternative-wrangling.qmd (253 lines), D-peer-survey.qmd (115 lines), E-lab-software.qmd (174 lines), F-glossary.qmd (563 lines), H-tooling.qmd (278 lines), I-rmd-migration.qmd (536 lines), J-cheat-sheets.qmd (59 lines), K-interactive-deliverables.qmd (443 lines), credits.qmd (85 lines), colophon.qmd (151 lines), references.qmd (4 lines), vol1-about.qmd (37 lines), vol1-part-1.qmd (20 lines), vol1-part-3.qmd (25 lines), vol1-preview.qmd (22 lines), vol2-about.qmd (36 lines), vol2-part-7.qmd (15 lines), vol3-about.qmd (37 lines), vol3-compliance.qmd (17 lines), _habits.md (27 lines), _pipeline.R (84 lines), _variables.yml (4 lines)
- Files only inspected: preface.qmd (lines 1-40, 195-270), 00-intro.qmd (lines 36-100, 165-232), G-instructor-guide.qmd (lines 1-40, grep), 10-zzcollab.qmd (heading map, 1196-1252), 18-analysis-plan.qmd (52-70, 505-605), 08-renv.qmd (315-335, 488-522), 16-graphics.qmd (976-1020), 23-penguins.qmd (150-195, 350-370, 1105-1115), 24-adni.qmd (205-230, 745-845, 1252-1280), 'You'll need' cards of the 20 core chapters, tools/build-volumes.py (VOLUME_STRUCTURE), _quarto.yml (chapter list), REFACTOR-PLAN.md (sections required by the brief, plus Findings 23 and 29), docs/voice-pass-concerns.md (grep)
- Code executed: No code executed (book code). Read-only grep, sed, awk, and two grep-only shell scripts over the source in the scratchpad.
- Web sources opened: 3 (ellmer Chat reference; vitals Task reference; Quarto JupyterLab page), all accessed 2026-11-26

## Chapter summaries

### C-alternative-wrangling.qmd
- Verdict: A compact, useful reading-fluency appendix whose admiral and `melt` errors (Part 6) are fixed. Two performance claims overstate, and the `polars` status is dated in three separate places rather than one dated note.
- Goals: persuasion n/a; novice access met; accuracy and currency partly; course and self-study met
- Strengths to keep: the side-by-side table; the `j`-return-type trap; executed arrow example on a temporary dataset.

### D-peer-survey.qmd
- Verdict: An honest statement of the evidence and its limits. It surveys biostatistics programs only, so it cannot support the book's claims for data science readers.
- Goals: persuasion partly; novice access n/a; accuracy and currency partly; course and self-study n/a
- Strengths to keep: the two stated limits (catalog versus teaching; annual change); the Vanderbilt dialect note.

### E-lab-software.qmd
- Verdict: The disclosure is commendable, but the appendix now contradicts the chapters it inventories (zzcollab chapter, case studies) and gives validation status for some tools and not others.
- Goals: persuasion n/a; novice access met; accuracy and currency not met; course and self-study partly
- Strengths to keep: the candid defects ('encrypted' SQLite, rewritable audit trail, zztable1 missing row); 'pin them by commit'.

### F-glossary.qmd
- Verdict: Definitions are accurate and well judged (complete-case condition, MMRM, tipping point are correct after Phase E). Coverage and linking are thin: 26 of 107 entries are linked from any chapter, and high-frequency acronyms (LLM, CDISC, FDA, NIH, ICH, API, CRAN) and the running study HF-HOME are absent.
- Goals: persuasion n/a; novice access partly; accuracy and currency met; course and self-study partly
- Strengths to keep: working definitions with a chapter pointer; the complete-case entry.

### H-tooling.qmd
- Verdict: The right design (a dated, replaceable appendix holding perishable LLM tooling). Its code is already partly stale one month after its date: `$extract_data()` is not in current `ellmer`, and the `vitals` call does not match the package's interface.
- Goals: persuasion n/a; novice access met; accuracy and currency partly; course and self-study met
- Strengths to keep: model ID in one variable and logged; threshold enforced with `stopifnot()`; append-only evaluation log.

### I-rmd-migration.qmd
- Verdict: Strong and executed: the conversions run in a temporary directory, the `quarto convert` error from Part 6 is fixed, and the silent cross-reference failure is taught well. Two claims need qualification (ipynb round trip; `py_require()` as pinning).
- Goals: persuasion n/a; novice access met; accuracy and currency partly; course and self-study met
- Strengths to keep: the opening story; the 'whether to convert' decision figure; the two-count Verification.

### J-cheat-sheets.qmd
- Verdict: A sound index design, but it omits two existing cheat sheets.
- Goals: persuasion n/a; novice access met; accuracy and currency partly; course and self-study met
- Strengths to keep: index rather than copy, with the reason stated.

### K-interactive-deliverables.qmd
- Verdict: The decision framework (who re-runs it; maintainer; shinylive privacy row) is excellent for this reader. The worked Shiny sketch models the governance error the appendix later warns against, and the `teal` sketch uses an unverified class and a time-to-event module on the subject-level dataset.
- Goals: persuasion n/a; novice access met; accuracy and currency partly; course and self-study met
- Strengths to keep: the three patterns; the shinylive trade-off table; the LLM prompt's failure mode.

### credits.qmd
- Verdict: Careful license reasoning for portraits, but the published page carries a TODO, and the in-house license list is incomplete.
- Goals: n/a; n/a; accuracy partly; n/a
- Strengths to keep: 'A photograph being publicly visible is not a license.'

### colophon.qmd
- Verdict: Exemplary: it reports honestly that the lockfile was not restored and generates the version table at render time. This answers Part 6's colophon defect.
- Goals: n/a; n/a; accuracy met; n/a
- Strengths to keep: the generated tables and the 'Match' column.

### references.qmd
- Verdict: Standard `#refs` container; nothing to review.
- Goals: n/a
- Strengths to keep: none needed.

### vol1-about.qmd, vol2-about.qmd, vol3-about.qmd
- Verdict: Clear about the split and the cross-volume reference convention (the three example chapter numbers match `VOLUME_STRUCTURE`, checked by hand). They misdescribe Volume 3 as a pharmaceutical supplement although it holds four one-quarter core chapters.
- Goals: persuasion n/a; novice access met; accuracy partly; course and self-study partly
- Strengths to keep: the plain-text cross-volume reference convention, stated with an example.

### vol1-part-1.qmd, vol1-part-3.qmd, vol1-preview.qmd, vol2-part-7.qmd, vol3-compliance.qmd
- Verdict: Short, accurate part blurbs; `vol1-part-3` correctly lists `@sec-functions`, which the single-book apparatus omits. The preview page frames the case studies well ('not expected to work through them yet').
- Goals: n/a; novice access met; accuracy met; course and self-study met
- Strengths to keep: the explicit 'you may skip' in the preview.

### _habits.md, _pipeline.R, _variables.yml
- Verdict: The twelve habits are crisp and used consistently by number across 30 files (grep), with minor drift in glosses of Habit 8. `_pipeline.R` is clean, roxygen-documented, and generates alt text. `_variables.yml` is unused and carries a URL that disagrees with the site.
- Goals: n/a
- Strengths to keep: the habit list; generated alt text.

## Cross-cutting analysis 1: audience framing

| Where | Quote (abridged) | Addresses |
|---|---|---|
| half-title.qmd:3 | 'Reproducible analysis workflows for biostatisticians.' | biostatistics only |
| copyright.qmd:9 | 'A graduate textbook in applied biostatistics.' | biostatistics only |
| index.qmd:4-5 | 'a graduate textbook in applied biostatistics practice' | biostatistics only |
| preface.qmd:5 | 'Most biostatistics graduate curricula teach statistical theory' | biostatistics only |
| preface.qmd:20, 35, 91, 109, 169, 173 | 'biostatistician' as the reader | biostatistics only |
| 00-intro.qmd:173-174 | 'graduate student or early-career biostatistician' | biostatistics only |
| D-peer-survey.qmd:14-16 | survey of biostatistics curricula only | biostatistics only |
| C-alternative-wrangling.qmd:7, 16 | 'biostatistics students', 'A finishing biostatistics student' | biostatistics only |
| 04b-shell.qmd:127 | 'You can go far in data science without the shell' | the only use of 'data science' as a field outside citations of *R for Data Science* |

Result (verified by `grep -n -i 'data scien' --include='*.qmd' -r .`): outside citations of R4DS, the phrase 'data science' occurs once in the book, and no sentence names data science students or entry-level data science engineers as readers. Recommendation: keep the biostatistics focus and add bridges (finding J-cross-12).

## Cross-cutting analysis 2: author-tool compliance

Classification: CF = community tool taught first at that point; D = authorship disclosed at the point of use ('in-house', with a link to appendix E); F = a reader without the tool can follow.

| file:line | Tool | CF | D | F | Note |
|---|---|---|---|---|---|
| 04-workstation.qmd:719 | zzvim-R | yes (R.nvim) | yes | yes | rgtlab correction 3 applied |
| 05-git-solo.qmd:170-185 | zzgit | yes (gitleaks hook) | yes, footnote | yes | correction 2 applied |
| 08-renv.qmd:324-329 | zzpower (in book lockfile) | n/a | no | yes | executed; lockfile entry shown without saying it is in-house |
| 08-renv.qmd:493-517 | zzrenvcheck | yes (`renv::status()`) | yes | yes | correction 1 applied |
| 10-zzcollab.qmd:1235-1433 | zzcollab | yes (by hand, rrtools first) | yes | yes | chapter is tool-neutral; label `sec-zzcollab` is invisible to readers |
| 16-graphics.qmd:979-1020 | zzlongplot | yes (`stat_summary`) | yes, with version and agreement check | yes | model of compliance |
| 17-missing.qmd:1295 | zzmesoimpute | partly (methods named, no community package) | yes | yes | `survreg`/NADA2 not named |
| 18-analysis-plan.qmd:516-605 | zzpower | yes (`power.t.test`, `pwr`, `rpact`) | yes | **no** | two executed chunks call `library(zzpower)` |
| 20-testing.qmd:258 | zzcollab | yes (`setup_tinytest()`) | no | yes | incidental |
| 23-penguins.qmd:163-189 | zzcollab | yes (by hand first) | yes | yes | |
| 23-penguins.qmd:357 | zztable1 | yes (gtsummary) | yes | yes | correction 5 applied |
| 23-penguins.qmd:1111 | zzcollab | yes | no (solution) | yes | |
| 24-adni.qmd:211-225 | zzcollab | partly | yes | partly | package-install steps given only for the zzcollab path |
| 24-adni.qmd:754 | zztable1 | yes | yes | yes | |
| 24-adni.qmd:811-836 | zzlongplot | yes (ggplot2 first) | yes | yes | `fda` theme footnote fixes Part 6 item |
| 24-adni.qmd:1258-1268 | zzcollab | no (make targets first; neutral version by pointer) | no | yes | |
| 25-synthesis.qmd:370, 410 | zzcollab | yes | yes | yes | |
| 25b-communicating.qmd:1077 | zztable1 | yes | yes | yes | |
| F-glossary.qmd:530 | zzcollab | no | no | yes | 'Makefile' defined through a zzcollab project |
| credits.qmd:77-80 | eight zz tools | n/a | yes | n/a | list incomplete |
| E-lab-software.qmd (all) | inventory | n/a | yes | n/a | stale on two points; zzrctsim absent |

Summary: 21 point-of-use locations; 15 fully compliant, 4 partly, 2 not (18-analysis-plan executed chunks; 24-adni verification block). `zzrctsim` (decision 22, 'Feature both') appears nowhere in the book (verified: `grep -o -h -E 'zz[a-zA-Z0-9-]+' --include='*.qmd' -r .` lists no zzrctsim).

## Cross-cutting analysis 3: the one-quarter core

- Agreement: preface.qmd:227-247, 00-intro.qmd:222-225, and G-instructor-guide.qmd:10-26 agree on two quarters (Parts I-III, then IV-VIII) and a twenty-chapter core printed in the preface (inspected).
- Accounting gap: the core (20), 'outside the core' (11), and 'optional' (2) lists name 33 of the 34 numbered chapters; `@sec-functions` (14b) is in none (J-cross-04).
- Core-to-non-core dependencies, from each core chapter's 'You'll need' card (inspected): 02b-deidentification:52-54 needs @sec-team-science; 15-joins:48-49 needs @sec-types; 20-testing:53-54 needs @sec-types; 18-analysis-plan:52-54 needs @sec-deident-practice; 25d-ethics:53-54 needs @sec-team-science; 25b-communicating:51 needs @sec-team-science (J-cross-03).
- Volumes: of the 20 core chapters, 14 are in Volume 1, 2 in Volume 2 (quarto, communicating), 4 in Volume 3 (deident, analysis plan, testing, ethics), per tools/build-volumes.py:119-137. Week 1 of the core pairs a Volume 1 chapter with a Volume 3 chapter (J-cross-01).

## Cross-cutting analysis 4: glossary and acronyms

- Linking: 26 distinct glossary anchors are linked from chapters, of 107 anchors defined (`grep -o -h -E 'F-glossary\.qmd#gloss-[a-z0-9-]+' ... | sort -u | wc -l` gives 26; anchors in F-glossary.qmd give 107).
- Frequent terms absent from the glossary (counts from a whole-word grep): LLM (107), SAS (148), SQL (65), CRAN (45), ADNI (41), FDA (39), NIH (32), API (31), IDE (30), CDISC (29), ICH (24), SHA (22), WSL (19), ICMJE (20), YAML (15), TRE (15), MCSE (14), CFR (15), ITT (11), HF-HOME (40 files); also Dockerfile, container, GitHub Actions, pre-commit hook, digest, Parquet, coding agent, MCP.
- Acronyms never expanded in a chapter that uses them (line-joined grep, so wrapped expansions count): API in 12c-apis (11 uses), 09, 20, 21; NIH in 25c-federal (13) and 18-analysis-plan (11); DOI in 25c-federal (18); ICH in 19-cdisc (11); CDISC in 18, 25c, preface, 00-intro; CRAN in 09, 10b, 18, 20, 21, 25c; LLM in 33 chapter files (mostly the callout title); SQL in 15-joins, 22-sas; CSV in 9 chapters.
- Collision: 'CI' means continuous integration (glossary, 20, 25-synthesis) and confidence interval (03, 16, 18, 19, 24, 25b).

## Cross-cutting analysis 5: aging phrases

| file:line | Phrase | Type | Risk | Suggested form |
|---|---|---|---|---|
| preface.qmd:25, 34 | 'in 2026' | explicit year in argument | high: dates the thesis | 'today' removed; state the three developments with their years |
| preface.qmd:81 | 'The tooling finally settled.' / 'Until recently' | relative time | high | 'Since about 2022 (Quarto 1.0, renv 1.0)...' |
| preface.qmd:89 | 'tools that are now deprecated' | relative | low | keep |
| preface.qmd:160 | 'Students in 2026 will' | explicit year | high | 'Students now' is worse; use 'Students' |
| preface.qmd:187 | 'R 4.4' | version floor | medium | keep, but reconcile with build (R 4.6.1, 12b:405) |
| C-alternative-wrangling.qmd:8 | 'read and write in 2026' | explicit year | medium | drop the year |
| C-alternative-wrangling.qmd:12 | 'more recently, `polars`' | relative | medium | 'since 2023' |
| C-alternative-wrangling.qmd:30, 196, 229 | 'as of early 2026' (three times) | dated status | high | one dated note |
| H-tooling.qmd:1, 10, 99, 117, 182, 257 | 'as of October 2026' | dated by design | intended | keep; title and model ID are the right pattern |
| H-tooling.qmd:44, 217, 269 | 'claude-opus-5-5' | model ID | intended | keep, in one variable |
| I-rmd-migration.qmd:459 | 'Modern `reticulate`' | relative version | medium | 'reticulate 1.41 or later' (verify) |
| K-interactive-deliverables.qmd:120 | 'As of this writing `teal`...' | dated, undated | medium | give a date |
| K-interactive-deliverables.qmd:299 | `start = "2026-01-01"` | hard-coded date | low | derive from data |
| E-lab-software.qmd:80, 98, 113, 147 | 'as of this writing' (four times) | undated | high for defects of a moving target | 'as of 2026-10 (version x.y.z)' |
| 23-penguins.qmd:189 | 'as of the repository in October 2026' | dated | low | keep |
| 24-adni.qmd:233, 756 | 'As of October 2026'; 'as of this writing' | mixed | medium | use dates throughout |
| 18-analysis-plan.qmd:426, 955 | 'As of this writing' | undated regulatory status (M11) | high | date it |
| 19-cdisc.qmd:1043, 1390 | 'As of this writing' (riskmetric) | undated | high | date it |
| 20-testing.qmd:861 | 'As of this writing `Air` is in beta' | undated | high | date it |
| 25c-federal.qmd:120, 161 | 'as of 2026-10-09', 'As of 2026-10-11' | dated | intended | keep |
| 25c-federal.qmd:177-178, 221 | 'As of this writing'; 'anticipates a final version in 2026' | undated plus year | high | date it |
| 04-workstation.qmd:141, 187 | 'As of 2026-10' | dated | intended | keep |
| 09-docker.qmd (14 lines), 08-renv.qmd:579, 654, 10-zzcollab.qmd:796 | `rocker/r-ver:4.4.0` | pinned version | medium: R 4.4.0 is from 2024 while the book builds on R 4.6.1 | state why 4.4.0 |
| 10-zzcollab.qmd:745, 1024, 1277 | R 4.3.1, 4.6.0 | versions | low (examples) | keep |
| 04-workstation.qmd:311 | `quarto-required: ">= 1.5.55"` | version floor | low | CI pins 1.10.18 |
| 12b-acquisition.qmd:405 | 'R 4.6.1, `readr` 2.2.0' | dated run | intended | keep |

Totals (grep): 'as of this writing' or similar undated hedges in 12 places in 9 files; dated 'as of YYYY-MM' stamps in 14 places. House rule 9 asks for one dated box per chapter; undated 'as of this writing' is the main residual risk.

## Cross-cutting analysis 6: house style

- Em dashes: none (verified: `grep -n -E '—'` finds none). En dashes occur only in the CRediT role names at 03-team-science.qmd:674, 684, 764, 768, 772, which are the official taxonomy names.
- Double-quoted prose: none found outside code by an awk scan that skips fences and backticks; the hits at 03-team-science.qmd:383, 410, 421 are correctly nested inside single quotes.
- British spellings: the Part 6 items ('per cent', 'fortnightly', 'catalogues') are gone. Remaining: `summarise()` in code at 02c-deident-practice.qmd:659 (the book otherwise uses `summarize()`); 'Harmonisation' at 17:951, 18:231, 18:421 is the proper name and correct.

## Findings

### J-cross-01
File: analysis/report/vol1-about.qmd
Line: 30
Quote: It is the one-quarter supplement for pharmaceutical-track students.
Severity: major
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.3
Problem: Volume 3 holds four of the twenty core chapters (de-identification, analysis plans, testing, ethics; tools/build-volumes.py:132-136), yet vol1-about:27-31, vol2-about.qmd:26-30, and vol3-about.qmd:15-17 describe it as a supplement for pharmaceutical-track students 'alongside the one-quarter core'. The preface core places de-identification in Week 1 (preface.qmd:236), so a print reader needs Volumes 1 and 3 in the first week. vol1-about:17 says Volume 1 follows 'the first quarter', which it does not.
Why it matters: An instructor or self-study reader buying print volumes will omit Volume 3 and lose a third of the core, including the SAP and testing chapters that the capstone and communicating chapter depend on.
Fix: Replace the sentence in all three about pages with: 'Volume 3 holds four chapters of the one-quarter core (de-identification, analysis plans, testing, ethics) and the industry chapters (CDISC, SAS); every course needs it.' In vol1-about:17 write 'Together these cover most of the first quarter; Week 1's de-identification chapter is in Volume 3.' Alternatively move 02b, 18, 20, 25d out of Volume 3.

### J-cross-02
File: analysis/report/E-lab-software.qmd
Line: 26
Quote: @sec-zzcollab is about `zzcollab` and cannot be separated from it
Severity: major
Viewpoint: PI
Evidence: inspected
Prior: fix for Finding 29 incomplete
Section: 5.5
Problem: Two of the appendix's central claims are stale. (a) The chapter is now the tool-neutral 'Assembling the Compendium', with zzcollab in an optional section that 'nothing else in the book depends on' (10-zzcollab.qmd:1237-1239). (b) Lines 28-32 say the case studies 'use `zztable1` and `zzlongplot` for table and figure production', but both now use gtsummary and ggplot2 and show the zz tools only as optional (23-penguins.qmd:357; 24-adni.qmd:754, 811), and 25b-communicating.qmd:1077 says zztable1 'is not used in this book's worked examples'. Line 34-39 ('Not every chapter meets that standard yet') names no chapter.
Why it matters: The disclosure appendix is where a skeptical PI or referee checks how much rests on the authors' software; it currently overstates the dependence the authors worked to remove, and contradicts three chapters.
Fix: Rewrite lines 26-39 as: 'No chapter requires any of this software. @sec-zzcollab assembles the compendium by hand and shows `zzcollab` in one optional section. The case studies use `gtsummary` and `ggplot2` and mention `zztable1` and `zzlongplot` as options. The one exception is @sec-analysis-plan, which executes `zzpower` beside base R (see below).' Then fix J-cross-05 and delete the exception.

### J-cross-03
File: analysis/report/preface.qmd
Line: 246
Quote: Outside the core, and suited to the second quarter or to independent reading: @sec-team-science, @sec-apis, @sec-types,
Severity: major
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.3
Problem: Six core chapters list non-core chapters as prerequisites on their 'You'll need' cards: 02b-deidentification.qmd:52-54 and 25d-ethics.qmd:53-54 and 25b-communicating.qmd:51 need @sec-team-science; 15-joins.qmd:48-49 and 20-testing.qmd:53-54 need @sec-types; 18-analysis-plan.qmd:52-54 needs @sec-deident-practice. Team science is needed by three core chapters, types by two.
Why it matters: A one-quarter student told those chapters are 'outside the core' meets prerequisites they were told to skip, in Week 1 (02b) and Week 6 (joins).
Fix: Either add @sec-team-science and @sec-types to the core (and drop @sec-ai-coding to Week 10 reading or move @sec-penguins out, keeping twenty), or rewrite each card to name the specific section needed ('the three registers of a claim, @sec-team-science-registers, ten minutes') and add a row to the preface table: 'Core chapters cite these sections of non-core chapters: ...'.

### J-cross-04
File: analysis/report/00-intro.qmd
Line: 58
Quote: @sec-acquisition, @sec-apis, @sec-wrangling, @sec-types, @sec-joins, @sec-databases (optional)
Severity: minor
Viewpoint: student
Evidence: verified (`grep -c '@sec-functions'` on preface, 00-intro, J-cheat-sheets returns 0; 14b-functions.qmd:1 and :1218 define the chapter and its cheat sheet)
Prior: new
Section: 5.3
Problem: The Phase K functions chapter (14b) is missing from the intro's parts table, from all three of the preface's core, outside-core, and optional lists (preface.qmd:227-253), and from the cheat-sheet index. The plan (13.7) fixed the same omission in part-3.qmd only; vol1-part-3.qmd:16 lists it.
Why it matters: A reader planning a course or a self-study path cannot place the chapter that teaches functions and debugging, which testing (core) presumes.
Fix: Add @sec-functions after @sec-types in 00-intro:58, to the preface 'outside the core' list (or the core; see J-cross-03), and a row '| | @sec-functions | @tbl-functions-cheat-sheet |' in J-cheat-sheets.qmd after line 31.

### J-cross-05
File: analysis/report/18-analysis-plan.qmd
Line: 525
Quote: library(zzpower)
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: fix for Finding 29 incomplete
Section: 5.2
Problem: Two executed chunks (`sap-power-calc` at 521-531 and `soln-18-1-zzpower` at 591-605) attach `zzpower`, a GitHub-only in-house package, in a core chapter. The chapter's library list (52-61) omits it, so a reader running the code fails at line 525 with no warning. Plan 13.6 rated zzpower MENTION ('at most a sentence'), not a featured alternative. 08-renv.qmd:324 also displays the book's lockfile entry for zzpower without saying it is in-house.
Why it matters: The prompt requires that a reader without zz tools can follow every chapter; this is the one place where following the chapter breaks, and a pharma referee will read executed in-house code in a SAP chapter as an endorsement.
Fix: Make both chunks display-only (`eval: false`) with a one-line note 'requires the in-house `zzpower`, @sec-lab-software', or cut them to a sentence per plan 13.6. In 08-renv:324 add 'the in-house `zzpower` (@sec-lab-software)'.

### J-cross-06
File: analysis/report/E-lab-software.qmd
Line: 44
Quote: A Docker-based research collaboration framework.
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: fix for Finding 29 incomplete
Section: 5.5
Problem: Decision 5 requires each zz package to be presented 'with its validation status'. Entries are inconsistent: zztable1, zzobj2fig, zzpower, zzedc state defects; zzcollab (44-47), zzrenvcheck, zzgit (which has no test suite per plan 13.6), zzvim-R, zzlongplot (87-91), zzmesoimpute, zzfisher give none. zzlongplot's agreement check is in 16-graphics.qmd:993-1006 but not here. The appendix also lists nof1power (118-123), an empty scaffold, and zzworld (155-159), which 'No chapter uses'.
Why it matters: A referee cannot judge which tools are tested and trusted from the one place the book promises to make that visible.
Fix: Replace the prose entries with one table: Tool, Version, Tests (count and whether correctness tests), Comparison with the community tool (result), Status (Feature, Mention, Not yet), Used in. Plan 13.6 supplies every cell. Cut nof1power and zzworld, or move them to a one-line 'other lab software not used in the book'. Date the table ('as of 2026-10').

### J-cross-07
File: analysis/report/12c-apis.qmd
Line: 85
Quote: API on the day you begin the analysis.
Severity: major
Viewpoint: student
Evidence: verified (line-joined grep for the expansion in each file using the acronym; script in scratchpad acr2.sh)
Prior: new
Section: 5.2
Problem: House rule 3 and decision 1 require expansion at first use in each chapter. The APIs chapter never expands API (11 uses). Others never expanded in a chapter that uses them: NIH in 25c-federal (13) and 18-analysis-plan (11); DOI in 25c-federal (18); ICH in 19-cdisc (11); CDISC in 18, 25c, preface, 00-intro; CRAN in 09, 10b, 18, 20, 21, 25c; SQL in 15-joins and 22-sas; 'LLM' in 33 chapter files, where only conventions.qmd:93 says 'language model'.
Why it matters: The stated reader has one R course; an unexpanded acronym in the chapter title topic (API) or the governing regulator (NIH) is exactly the silent jump goal 2 excludes.
Fix: Expand at first use: 12c 'an application programming interface (API)'; 25c 'the National Institutes of Health (NIH)', 'digital object identifier (DOI)'; 19 'International Council for Harmonisation (ICH)'. Make the LLM callout title 'LLM (large language model) prompt' in conventions.qmd:92 and add a glossary entry. Add a CI check that greps each chapter for the 30 most frequent acronyms without an expansion.

### J-cross-08
File: analysis/report/F-glossary.qmd
Line: 6
Quote: A term set in bold in a chapter links to its entry here.
Severity: major
Viewpoint: student
Evidence: verified (`grep -o -h -E 'F-glossary\.qmd#gloss-[a-z0-9-]+' --include='*.qmd' -r . | sort -u | wc -l` returns 26; 107 anchors defined)
Prior: fix for Finding 23 incomplete
Section: 5.6
Problem: Only 26 of 107 entries are reachable from any chapter, so the stated rule is mostly untrue. High-frequency terms are absent: LLM, CDISC, FDA, NIH, ICH, API, CRAN, SQL, YAML, SHA/digest, Dockerfile, container, GitHub Actions, pre-commit hook, coding agent, MCP, trusted research environment, MCSE, intention-to-treat, and the running study HF-HOME (40 files). Ten entries have no chapter pointer (FMI, Define-XML, end-to-end, integration, and snapshot test, alt text, CC BY, OER, `snapshot()`/`restore()`, cross-reference).
Why it matters: The glossary is the novice's safety net for unexpanded terms (J-cross-07); a net with these holes fails the reader the book names.
Fix: Change line 6-7 to 'Terms in bold at first use link here' and make it true by linking every glossary term at its first bold use per chapter. Add the twenty missing entries above, including 'HF-HOME. The book's running study: a synthetic multi-site trial of home-health visits after heart-failure discharge. See @sec-synthesis.' Add a 'See' pointer to each of the ten entries lacking one.

### J-cross-09
File: analysis/report/F-glossary.qmd
Line: 81
Quote: Continuous integration (CI).
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: 'CI' is defined only as continuous integration, while the book uses '95% CI' for confidence interval in 03-team-science.qmd:595, 16-graphics.qmd:462, 18-analysis-plan.qmd:1173, 24-adni.qmd:938, and 25b-communicating.qmd:723. 25-synthesis.qmd:132 uses CI for continuous integration in the same chapter set as 25b.
Why it matters: A first-year student meeting 'CI' in the capstone after the communicating chapter has two meanings and one glossary entry.
Fix: Reserve 'CI' for confidence interval (the statistical reader's default) and write 'continuous integration' in full, or keep both and add to the glossary: 'CI. Confidence interval in statistical output; continuous integration in workflow chapters. Context decides.'

### J-cross-10
File: analysis/report/H-tooling.qmd
Line: 189
Quote: chat$extract_data(
Severity: major
Viewpoint: student
Evidence: verified (https://ellmer.tidyverse.org/reference/Chat.html, accessed 2026-11-26: method list includes `chat_structured()` and no `extract_data()`)
Prior: new
Section: 5.4
Problem: The harness that the appendix says is 'complete enough to run as written' (169-170) calls `$extract_data()`, which the current `ellmer` Chat reference does not list; structured output is `$chat_structured()`. The appendix was dated October 2026 and is already stale.
Why it matters: A student who copies the harness gets an error on the first call, in the appendix whose purpose is to carry current commands.
Fix: Replace line 189 with `chat$chat_structured(` and keep the arguments; add to the date line the `ellmer` version the code was checked against ('checked with ellmer x.y.z, 2026-11').

### J-cross-11
File: analysis/report/H-tooling.qmd
Line: 269
Quote: freq_task$eval(model = "claude-opus-5-5", epochs = 1)
Severity: minor
Viewpoint: student
Evidence: verified (https://vitals.tidyverse.org/reference/Task.html, accessed 2026-11-26: `Task$eval(..., epochs = NULL, view = interactive())`; dataset needs `input` and `target`; `generate()` takes an ellmer Chat object)
Prior: new
Section: 5.5
Problem: Three mismatches with the package: `eval()` has no `model` argument (the model is fixed by the Chat passed to `generate()`); `generate()` is called with no Chat; and `val_set` has columns `med_text` and `label`, not the `input` and `target` the comment at line 265 requires. `model_graded_qa()` is also a poor scorer for a four-category exact label.
Why it matters: The block is labeled display-only but presented as the same harness; a reader who adapts it fails three times.
Fix: Replace with: `val_set_v <- dplyr::rename(val_set, input = med_text, target = label)`; `freq_task <- Task$new(dataset = val_set_v, solver = generate(chat_anthropic(model = model_id)), scorer = detect_exact())`; `freq_task$eval(epochs = 1)` (check `detect_exact()` exists in the installed version).

### J-cross-12
File: analysis/report/00-intro.qmd
Line: 173
Quote: The intended reader is a graduate student or early-career biostatistician who has working R fluency
Severity: major
Viewpoint: student
Evidence: verified (`grep -n -i 'data scien' --include='*.qmd' -r .`)
Prior: new
Section: 5.1
Problem: Every audience statement (half-title.qmd:3, copyright.qmd:9, index.qmd:4-5, preface.qmd:5, 00-intro.qmd:173-174, C-alternative-wrangling.qmd:7 and 16) names biostatistics only; outside R4DS citations, 'data science' appears once (04b-shell.qmd:127). The peer survey (D-peer-survey.qmd:14-16) covers biostatistics curricula only. The running study, case studies, and industry part are clinical. Recommendation on the open tension: keep the focus and add bridges. The clinical setting is the book's distinctive strength (the expert reviews kept it) and supplies the regulated stakes that make the habits matter; broadening would dilute it, and narrowing would discard readers the author wants.
Why it matters: A data science MS student or entry-level engineer reads the title page, preface, and introduction and concludes the book is not for them.
Fix: (1) Subtitle: 'Reproducible analysis workflows for biostatistics and data science'. (2) Add to 00-intro 'Who this book is for': 'Data science students and entry-level data engineers are equally the audience. The examples are clinical because clinical data make the costs of a silent error concrete; every habit transfers to product analytics, ML pipelines, and public data. Parts II to IV and the testing chapter use no clinical knowledge.' (3) One sentence per data chapter mapping the clinical example to a non-clinical one. (4) Add two or three non-clinical cases to 01-why (see K-web case bank).

### J-cross-13
File: analysis/report/00-intro.qmd
Line: 188
Quote: Comfort with the command line and basic file- system operations.
Severity: major
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.2
Problem: The introduction assumes command-line comfort, while the preface (preface.qmd:250-251) and instructor guide (G-instructor-guide.qmd:23-25) make @sec-shell optional 'for readers new to the terminal', and the stated reader has 'no terminal habit'. Decision 16 had included the shell in the core; the core now omits it.
Why it matters: A student who reads the assumption list concludes the book is not for them, or skips the shell chapter that the later chapters quietly lean on.
Fix: Replace the bullet with: 'No command-line experience: @sec-shell teaches what the book uses, and later chapters give every command in full.' Move it to the 'We do not assume' list at 00-intro.qmd:193-198.

### J-cross-14
File: analysis/report/00-intro.qmd
Line: 87
Quote: Eight appendices follow.
Severity: minor
Viewpoint: student
Evidence: verified (`grep -n -E 'appendices:' -A11 _quarto.yml` lists nine appendices, C to K, plus credits and colophon)
Prior: new
Section: 5.5
Problem: The paragraph counts and describes eight appendices and omits K, 'Interactive Deliverables', added in Phase K Tier 3. vol2-about.qmd:14-17 does list it.
Why it matters: The intro is the map; a reader looking for Shiny guidance is told it does not exist.
Fix: 'Nine appendices follow.' and add after the cheat-sheet clause: 'and a guide to interactive deliverables, Shiny, `teal`, and `shinylive` (@sec-interactive-deliverables)'.

### J-cross-15
File: analysis/report/J-cheat-sheets.qmd
Line: 10
Quote: @tbl-cheat-sheet-index lists the chapters in reading order, grouped by part, with a cross-reference to each chapter's table.
Severity: minor
Viewpoint: student
Evidence: verified (`grep -n 'cheat-sheet}' 14b-functions.qmd K-interactive-deliverables.qmd` finds `tbl-functions-cheat-sheet` at 14b:1218 and `tbl-interactive-cheat-sheet` at K:432)
Prior: new
Section: 5.6
Problem: The index omits two existing cheat sheets: 14b-functions and K-interactive-deliverables. The Part I row grouping follows the single book; in Volume 2 (where this appendix is printed) the cross-references to Volume 1 and 3 chapters become plain text, which the page does not mention.
Why it matters: The index is the one place a reader goes for 'which command did I use'; silent omissions undercut it.
Fix: Add '| | @sec-functions | @tbl-functions-cheat-sheet |' after line 31 and '| | @sec-interactive-deliverables | @tbl-interactive-cheat-sheet |' after line 50. Add to line 12-13: 'In a print volume, a chapter in another volume is named with that volume's own number.'

### J-cross-16
File: analysis/report/K-interactive-deliverables.qmd
Line: 271
Quote: How does the primary outcome compare between arms so far?
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The 'smallest Shiny app worth building' is framed as answering a clinical operations team's question (269-272), and its `outcome_table` (330-338) shows events and risk by randomized arm during an active trial. Lines 368-371 then say who may see unblinded arm-level counts is a governance decision, and the LLM prompt (393-396) names exactly this table as the failure mode. The worked example models the error the appendix warns against.
Why it matters: In a blinded trial, operations staff do not see arm-level outcome comparisons; a student who copies the sketch builds an unblinding tool. A pharma referee will reject this.
Fix: Change the second question to 'How do pooled event counts and data completeness track over time?' and replace the `group_by(arm)` table with pooled counts by site and visit window. Add a sentence: 'An arm-level comparison belongs to the unblinded statistician's report to the data monitoring committee, not to an operations dashboard.' Keep the LLM prompt.

### J-cross-17
File: analysis/report/K-interactive-deliverables.qmd
Line: 153
Quote: tm_g_km(label = "Time to event",
Severity: minor
Viewpoint: referee
Evidence: inferred
Prior: new
Section: 5.5
Problem: The `teal` sketch fits a Kaplan-Meier module to `dataname = "ADSL"` (154); time-to-event modules read the ADTTE dataset, which the sketch does not pass. Line 133 names a data class `CDISCFilterableTeal`, which docs/voice-pass-concerns.md:166 already flagged as possibly not a current class (current teal uses `cdisc_data()` returning a `teal_data` object); the item is still open. Not checked against current teal documentation.
Why it matters: The sketch is meant to show 'the shape of the API'; a wrong dataset for a KM module is a clinical-data-standards error that 19-cdisc teaches against.
Fix: Pass `ADTTE = hf_adtte` to `cdisc_data()` and set `dataname = "ADTTE"` in `tm_g_km()`; replace the `CDISCFilterableTeal` phrase with 'a `teal_data` object built by `cdisc_data()`', after checking the current teal reference.

### J-cross-18
File: analysis/report/credits.qmd
Line: 5
Quote: TODO: add source and license of the cover image here once chosen.
Severity: major
Viewpoint: PI
Evidence: inspected
Prior: new
Section: 5.6
Problem: The published book (HTML and the three PDFs) prints a TODO on the credits page. The plan recorded the cover TODO as open (REFACTOR-PLAN.md:230, 576-584); Phase 13.7 reports a cover image used on all three volumes, so an image exists without attribution.
Why it matters: A visible TODO in the license-bearing page undermines the book's argument that provenance is recorded; an unattributed image may breach its license.
Fix: Record the cover's creator, source URL, license, and changes, or, if the cover is original work, write 'Cover: original design by the rgtlab curriculum team, CC BY 4.0.' Add a render check that fails on 'TODO' in any .qmd.

### J-cross-19
File: analysis/report/credits.qmd
Line: 77
Quote: In-house tools `zzcollab`, `zztable1`, `zzlongplot`,
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.6
Problem: The list omits in-house tools the book names: `zzpower` (executed in 18), `zzedc`, `zzfisher`, `zzworld`, `nof1power` (all in appendix E). The GPL-3 license claim for each was not checked against the repositories. Line 28 dates the Wickham photograph 2015-11-04 while the source filename reads 2016-02-04.
Why it matters: A credits page is a compliance record; an incomplete or inconsistent one invites the question of which other entries are wrong.
Fix: List every tool in appendix E with its license as stated in its repository's DESCRIPTION, or write 'the in-house tools in @sec-lab-software, each under the license in its repository'. Confirm the photograph date on the Wikimedia file page.

### J-cross-20
File: analysis/report/I-rmd-migration.qmd
Line: 511
Quote: Declare every language's packages in the document (`py_require()`) or the lockfile, not in a README.
Severity: minor
Viewpoint: referee
Evidence: inferred
Prior: new
Section: 5.5
Problem: The rule of thumb is labeled 'Habit 4: pin the environment', but the example `reticulate::py_require("pandas")` (456) declares an unversioned package, provisioned at render time into an ephemeral environment (459-461). That records the dependency, not its version, and needs network access at every render. The check-answer (463-470) argues it is stronger than `requirements.txt`, which is true for enforcement but not for pinning.
Why it matters: The book's environment argument (08, 09) rests on exact versions; this passage teaches a reader that an unpinned declaration satisfies Habit 4.
Fix: Use `reticulate::py_require("pandas==2.2.3")` (or the current version) and add: 'Give the version, as you would in `renv.lock`; an unversioned requirement resolves to whatever is newest on the day of the render.' Name the `reticulate` version from which `py_require()` exists instead of 'Modern'.

### J-cross-21
File: analysis/report/I-rmd-migration.qmd
Line: 134
Quote: For collaborators who prefer Jupyter, this conversion is lossless:
Severity: minor
Viewpoint: student
Evidence: inferred (https://quarto.org/docs/tools/jupyter-lab.html, accessed 2026-11-26, documents the command but not whether outputs survive)
Prior: new
Section: 5.5
Problem: A `.qmd` stores no cell outputs, so converting an executed `.ipynb` to `.qmd` drops its outputs; the round trip is lossless for source, not for the notebook. Line 505 also glosses Habit 8 as 'a clean render is not a correct render', while _habits.md:15-17 defines Habit 8 as the plausible-number rule (11-quarto.qmd:1198 does the same).
Why it matters: A student who converts a collaborator's executed notebook and back loses the outputs the collaborator expected to see.
Fix: 'This conversion keeps text, code, and cell metadata; outputs are not stored in a `.qmd` and are regenerated only when you render.' At 505 write 'Habit 8, applied to documents: a clean render is not a correct one.'

### J-cross-22
File: analysis/report/C-alternative-wrangling.qmd
Line: 114
Quote: On a million-row cohort this is the difference between an instantaneous update and a multi-second one.
Severity: minor
Viewpoint: referee
Evidence: inferred
Prior: new
Section: 5.5
Problem: Since R 3.1.0, adding or replacing a column copies the list of column pointers, not every column, so `mutate()` on a million rows typically takes milliseconds; the multi-second figure is not supported. Related overstatements: 'much faster than base R or dplyr on any dataset above a few million rows' (73-74); 'Before the tidyverse stabilized in 2016, essentially all R data manipulation was base R' (34-35), which ignores data.table (2006) and plyr (2008); line 155-156 says Parquet is read 'faster than a native `data.frame` can', which compares a reader to a data structure. Not timed by this reviewer.
Why it matters: A referee reads unmeasured performance claims as advocacy; the book elsewhere insists on computed numbers.
Fix: 'By-reference assignment avoids even the shallow copy, which matters most inside loops over many groups or columns; measure with `bench::mark()` before choosing a paradigm for speed.' Replace 34-35 with 'Before the tidyverse, most R data manipulation was base R, with `plyr` and `data.table` as the main alternatives.'

### J-cross-23
File: analysis/report/C-alternative-wrangling.qmd
Line: 196
Quote: As of early 2026 the R binding is usable but not mature enough to recommend as a default.
Severity: minor
Viewpoint: student
Evidence: unverified
Prior: new
Section: 5.4
Problem: The `polars` status is stated three times (30, 196-198, 229), each 'as of early 2026', and the appendix opens with 'in 2026' (8). The R binding's release status as of November 2026 was not checked. Exercise 2 (242-243) says `tools::dependsOnPkgs('data.table')` lists packages that import data.table, but its default `recursive = TRUE` also returns indirect dependents (inferred from the documented default).
Why it matters: Three copies of a perishable fact age three times; house rule 9 asks for one dated box.
Fix: Keep one dated sentence in the `polars` section ('Status as of 2026-11: ...', after checking the current CRAN or r-universe release) and make the table cell and bullet say 'see the `polars` section'. Use `tools::dependsOnPkgs('data.table', recursive = FALSE)`.

### J-cross-24
File: analysis/report/D-peer-survey.qmd
Line: 14
Quote: The survey covers master's-level curricula in biostatistics and allied statistical-computing courses at United States institutions.
Severity: minor
Viewpoint: PI
Evidence: inspected
Prior: new
Section: 5.1
Problem: The survey that justifies seven chapters (5-8) covers US biostatistics programs only, with most sources dated 2024. The plan's October coverage sweep (REFACTOR-PLAN.md:3000-3004: 27 courses including Canada, UK, Europe, Data Carpentry, and an industry course) is not reflected. Line 79-80 calls Broman's book the peer treatment of 'the reproducibility material in Part I', which now sits mainly in Parts II and IV.
Why it matters: For the data science reader and for currency, a 2024 biostatistics-only survey is weaker evidence than the book already holds.
Fix: Add a short section 'The 2026 coverage sweep' summarizing the plan's 13.1 table (counts by source type, read-in-full status) and adding at least three data science MS curricula. Change 'Part I' to 'Parts II and IV'.

### J-cross-25
File: analysis/report/F-glossary.qmd
Line: 530
Quote: A `zzcollab` project's `Makefile` wraps the routine Docker and render commands.
Severity: minor
Viewpoint: PI
Evidence: inspected
Prior: new
Section: 5.6
Problem: The glossary defines a general tool (`make`) through the authors' framework and points only to the optional zzcollab section. Similar partial-compliance points from the author-tool table: 24-adni.qmd:222-225 gives package-install steps only for the zzcollab path ('`zzcollab` has no modeling profile'); 24-adni.qmd:1258-1268 leads with zzcollab `make` targets and relegates the neutral audit to a parenthesis; 17-missing.qmd:1295 names the in-house `zzmesoimpute` without naming `survival::survreg` or NADA2.
Why it matters: Each is small, but decision 5 asks for the community tool first at the point of use, and these are the places a reader without zzcollab is left to infer the step.
Fix: Glossary: 'A `Makefile` names targets and the commands that build them; `make target` runs them. Compendia often use one to wrap Docker and render commands (@sec-rrtools-build; one example is @sec-zzcollab-optional).' 24-adni:222: 'Install `glmnet` and `survival` with `renv::install()` and `renv::snapshot()`; in a zzcollab project, `make snapshot`.' 24-adni:1258: lead with `renv::status()`, `docker build --no-cache`, and the render, then the make equivalents. 17-missing:1295: add 'beside `survival::survreg()` and the NADA2 package'.

### J-cross-26
File: analysis/report/copyright.qmd
Line: 22
Quote: Retrieved from <https://rgtlab.org/practicum>.
Severity: minor
Viewpoint: student
Evidence: verified (`grep -rn 'rgtlab\.org' --include='*.qmd' --include='*.yml' .`: _quarto.yml:32 site-url is https://practicum.rgtlab.org)
Prior: new
Section: 5.6
Problem: The recommended citation gives a URL that differs from the site URL used in _quarto.yml and all three about pages. `_variables.yml` (3-4) carries the same divergent URL and a contact email, but no file uses `{{< var` (grep returns nothing).
Why it matters: A citation URL that may not resolve defeats the book's provenance argument.
Fix: Change copyright.qmd:22 to <https://practicum.rgtlab.org> (after confirming which resolves), and delete `_variables.yml` or use it for the URL in copyright and the about pages.

### J-cross-27
File: analysis/report/preface.qmd
Line: 81
Quote: The tooling finally settled.
Severity: minor
Viewpoint: PI
Evidence: inspected
Prior: new
Section: 5.4
Problem: The aging table above shows two residual risks: relative time in the argument of the preface ('Until recently', 81; 'in 2026', 25, 34; 'Students in 2026', 160), and twelve undated 'as of this writing' hedges on fast-moving facts (E-lab-software.qmd:80, 98, 113, 147; 18-analysis-plan.qmd:426, 955; 19-cdisc.qmd:1043, 1390; 20-testing.qmd:861; 25c-federal.qmd:177, 221; K-interactive-deliverables.qmd:120). The dated stamps in 04, 22, 24, 25c, and H show the book already has the right pattern. Also the PI's objection (c) 'these tools change every year' is the natural reply to 'finally settled'.
Why it matters: An undated 'as of this writing' is unrecoverable once the reader cannot tell the writing date; the preface's year-stamped claims will read as stale in 2027.
Fix: Replace every 'as of this writing' with 'as of 2026-10' (or the verified date). In the preface, replace 'The tooling finally settled. Until recently,' with 'The tooling has been stable since about 2022:' and name the releases, and drop 'in 2026' from 25, 34, and 160.

## Notes for the lead

- zzrctsim (decision 22, 'Feature both') appears nowhere in the book, nor in appendix E; F-repro owns the decision question, but appendix E would need an entry if it ships.
- 10-zzcollab.qmd:1237 says 'the author's in-house framework' and credits.qmd asks readers to 'contact the author', while authorship is now 'rgtlab curriculum team' (commit 7fe882e). Minor consistency point, not raised as a finding.
- The canonical Dockerfile pins `rocker/r-ver:4.4.0` (09-docker.qmd, 14 lines) while the book was built on R 4.6.1 (12b-acquisition.qmd:405) and preface.qmd:187 requires R 4.4; 09-docker.qmd:388-392 itself prints the resulting mismatch message as a pitfall. C-tool2 should judge whether the book's own example shows the gap it warns against.
- Habit numbering is consistent across 30 files (grep of 'Habit N'); glosses of Habit 8 drift (11-quarto:1198, I:505, 14-types:1078, 20-testing:2067). Harmless unless a student uses the gloss as the habit.
- The volume cross-reference examples in the three about pages ('Chapter 2' Quarto in Volume 2; 'Chapter 5' Why in Volume 1; 'Chapter 11' renv in Volume 1) match `chapter_numbers_for()` in tools/build-volumes.py, checked by hand, not by a build.
- The colophon (colophon.qmd:29-41) now discloses the unrestored lockfile and missing Dockerfile honestly; Part 6's colophon defect is resolved as a disclosure, not as a fix.
- Acronym and glossary counts use whole-word grep and include code and YAML, so they overcount slightly; the 'never expanded' results joined lines before matching, so wrapped expansions were found, but an expansion phrased differently (for example 'data-use agreement') would be missed. I checked DUA by hand and removed it.
- Not checked: current teal API, polars-for-R release status, reticulate `py_require()` version, license of each zz repository, photograph dates on Wikimedia.
