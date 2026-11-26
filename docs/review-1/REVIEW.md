# Review 1: Critical Review of Biostatistics Practicum
*2026-11-26 09:48 PST*

Prompt: `docs/review-1-prompt.md`. Raw agent reports and the shared
brief: `docs/review-1/raw/`. Nothing in the book source was edited.

**ID scheme.** Findings are numbered R1-001 to R1-294 in book order
(the `_quarto.yml` chapter and appendix order, then the volume front
pages), and by line within a file. Each finding also names its source
(the raw-report ID, for example `A-open-04`), so the reasoning in the
raw report can be traced. Thirteen raw findings were merged into
others as duplicates; a merged finding lists its duplicates under
'Also reported as'. Severity: **blocking** (wrong, misleading, or
loses the reader), **major** (weakens the book materially),
**minor**. Global findings are G1 to G11.

**Counts.** 307 raw findings from eleven agents; 294 after merging:
9 blocking, 108 major, 177 minor (one minor raised to major and one
blocking lowered to major by the lead; see the findings' 'Lead'
notes). Evidence: 195 inspected, 56 verified (a URL opened or a
command run), 22 unverified, 18 inferred, 2 resting on secondary
sources only, 1 mixed. Viewpoint: student 141, pharmaceutical referee
120, skeptical PI 33. Prior work: 279 new, 15 recorded as an
incomplete fix of an earlier finding. No agent finding reopens a
recorded decision, but four of the lead's recommendations do, and are
labeled where they appear: G2 reopens decision 16 (the core list),
the Volume 3 advice in G2 reopens decision 23, Section 2 reopens
decision 22 (`zzrctsim`), and G2 notes that the November commits
already changed decision 16's core list (the shell chapter was
replaced by the compendium chapter in `e65549e`) without a recorded
decision.

## 1. Executive summary

The book is in much better condition than at the October review, and
the October Tier 1 corrections largely held: the missing-data theory
in 17, the estimand section and power calculation in 18, the Safe
Harbor and date-shifting errors in 02b, and the immortal-time and
p-value defects in 03 are fixed in the current source (inspected).
The remaining problems are of a different kind: none of the nine
blocking passages existed in the text the October expert reviewers
read. By `git log -S` and `git blame` (inspected), all nine were
written between 9 and 11 October 2026: three in the Phase K additions
(the `ellmer` example in 21, the accessibility section of 16, the
simulation-study section of 06), three in the Phase I capstone (25),
and three in Phase H rewrites (01-why, 04b, the deposit code of 25c).
Several of the worst major findings share that origin (the
regulated-computing section of 19, most of 14b). The November prose
passes re-read this text for voice, and touched one of the nine
passages, but the plan's own outstanding list records that no second
reader has checked it for correctness (house rule 14). That it was
never checked is therefore inferred from the record, not observed.

**Goals, for the stated reader.**

| Goal | Verdict | Basis |
|---|---|---|
| Persuasion first | Partly met | 01-why makes the case well; the landing page, preface, and introduction a reluctant reader meets first contain no documented case, and the skeptical PI's objection 'I published for twenty years without this' is never answered (G3) |
| Accessible to true novices | Not met in Part II; partly met elsewhere | The shell chapter needs the book's repository, which no earlier page says how to get; setup assumes admin rights and fails on native Windows (G5) |
| Accurate and current (November 2026) | Partly met | Nine blocking errors, two of them a typed verdict that contradicts the number printed beside it, a pattern that recurs in at least five major findings (G1); currency drift concentrated in GitHub Actions, the EU AI Act, OSTP, Rtools, and `ellmer` (G8) |
| Usable for the course and for self-study | Partly met | The one-quarter core is not self-contained, the instructor guide is a revision log, and the capstone cannot be completed as written (G2, G9) |

**The five most important problems.**

1. **The capstone cannot be completed as written** (R1-262, R1-263,
   R1-265, R1-264). It prescribes a private repository archived
   through Zenodo's GitHub integration, which sees only public
   repositories; it requires a deposit that omits the identifier file
   yet rebuilds from raw; its clean-room check runs undisclosed
   `zzcollab` Makefile targets; and milestone 5 tests artifacts due
   two weeks later.
2. **Typed verdicts contradict computed numbers** (G1). The 06
   simulation calls a bias 2.75 Monte Carlo standard errors from zero
   'consistent with an unbiased estimator' (R1-165, confirmed in the
   rendered PDF); 16 says both arm colors clear 3:1 beside its own
   output of 2.25 (R1-133); 25b calls an unadjusted estimate the
   pre-specified primary analysis (R1-240); 23 says 'The main-effects
   model fits well' beside a quadratic term with p = 0.00071 and an
   AIC comparison against it (R1-216).
   House rules 5 and 13 make every number computed and single-sourced;
   nothing yet checks the sentence that judges it.
3. **Data-governance fixes stop short of the code and the habits**
   (G6). The Tier 1 PHI-deposit fix holds in 25c's prose but not in
   its executable manifest (R1-261, blocking); Habit 3 tells students
   to push daily to private GitHub with no word on protected data
   (R1-065); the LLM chapter does not distinguish consumer from
   institution-licensed accounts or keep agents away from `.Renviron`
   and raw data (R1-090 to R1-092); the ADNI chapter's public image
   plausibly ships restricted data (R1-230).
4. **The core path and the first weeks fail a novice** (G2, G5). The
   repository is never introduced before the shell chapter needs it
   (R1-045, blocking); setup assumes admin rights (R1-049); the CRAN
   Windows installer leaves R off the `PATH` (R1-057); six core
   chapters require non-core chapters, and 14b appears in no course
   plan (R1-014, R1-096).
5. **The opening does not persuade the reader it most needs to
   persuade** (G3). No case appears before 01-why; the two cases
   there are 13 to 20 years old; the Duke case is told as honest
   error although ORI found research misconduct in the same paper
   (R1-022, blocking, re-fetched by the lead); and the preface
   overstates the NIH policy it leans on (R1-006).

**Strengths, briefly.** The executed break-it-then-fix-it worked
examples (01-why, 04b, 08, 11, the testing half of 20, 23) are the
book's best teaching device and are rare in the genre. The
clinical-judgment layer and the HF-HOME running study give a
biostatistics student something no general data-science text does.
The colophon's honest report that the lockfile was never restored is
a model for the book's own disclosure; house style is clean (no em
dashes, no double-quoted prose, British spellings gone; J-cross,
verified by grep).

## 2. Audience and scope recommendation

**Recommendation: keep the biostatistics focus and add bridges.**
Two agents reached this independently (A-open, J-cross). Every
audience statement names biostatisticians only (half-title,
copyright page, landing page, preface, introduction, Appendix D);
outside citations of *R for Data Science*, the phrase 'data science'
occurs once in the book (R1-001, verified by grep). Yet most of Parts
II to V (Git, `renv`, Docker, Quarto, `targets`, testing, AI-assisted
coding) is discipline-neutral and serves a data science reader
already. Broadening would mean replacing HF-HOME, CDISC, and SAS,
which are the book's distinctive strengths; narrowing would discard a
reader the material already serves.

The bridges, in order of cost:

1. A subtitle that admits the second reader, for example
   'Reproducible analysis workflows for biostatistics and data
   science'.
2. One paragraph in the preface naming both readers and what each
   can skip (Part VI for most data science readers).
3. A data-science reading path beside the one-quarter core.
4. Three non-clinical cases in 01-why from the case bank (Section 5):
   B8 (74 percent of published R files fail), B10 (leakage in
   ML-based science), B16 (Knight Capital).
5. Bridges in 02b (when HIPAA applies, and what governs consumer and
   app data; R1-040) and 09 (Docker Desktop licensing at large
   employers; R1-073).

**Author tools (settled by decisions 5 and 22; compliance only).** Of
21 point-of-use locations, 15 comply fully, 4 partly, and 2 do not
(J-cross table, inspected): 18 runs `library(zzpower)` in two executed
chunks of a core chapter without listing it (R1-176), and 24's
verification block gives only the `zzcollab` path. Chapter 10
discloses `zzcollab` only after naming it four times and gives no
validation status (R1-083); the capstone uses its Makefile targets
undisclosed (R1-265); Appendix E is stale (R1-276, R1-277).
**`zzrctsim`, which decision 22 said to feature, appears nowhere in
the book** (F-repro and J-cross, verified by grep); the
simulation-study section in 06 was written without it and without
`rsimsum`. Decision 22 needs to be implemented or recorded as
withdrawn (**reopens decision 22**).

## 3. Global findings

**G1. Typed verdicts drift from computed numbers.** The book computes
its numbers inline but types the sentence that judges them, and the
two have drifted apart in at least six places: 06 (bias 'consistent
with unbiased' at 2.75 MCSE; R1-165), 16 (three contrast claims, two
contradicted by printed output; R1-133, R1-135), 10 (a hand-typed
`devtools::check()` transcript the code cannot produce; R1-087), 25b
(the memo's 'pre-specified' primary analysis; R1-240), 24 (a SAP
'pre-specifies' a primary dropout method it never names), and 23
('The main-effects model fits well' beside three computed results
against it; R1-216, and a model called pre-specified though chosen
from a plot). 25b already shows the cure: a hidden assertion beside
the interpretive sentence (25b:1299). *Fix:* extend house rules 5 and
13 from 'every number is computed' to 'every verdict on a number is
asserted'. Where the current output contradicts the verdict, rewrite
the sentence to match the output, never the reverse: in 06 the
sentence should report that the bias is about 2.75 Monte Carlo
standard errors from zero and say what that implies, and the
assertion should then check that sentence's condition
(`stopifnot(abs(bias_hat / mcse_bias) > 2)` while the prose says so).
Changing the seed or the number of replicates until the old sentence
becomes true would be the researcher-degrees-of-freedom error that
decision 18 refused for the HF-HOME seed.

**G2. The one-quarter core is not self-contained.** Six core chapters
list non-core chapters on their 'You'll need' cards (02b, 25d, 25b
need 03-team-science; 15 and 20 need 14-types; 18 needs 02c), and 18
and 25d depend on 03's content, not just its card (R1-014 and five
chapter-level findings). 14b appears in neither the core table nor
the 'outside the core' list, though Part III and Volume 1 place it in
the first quarter (R1-096). Volume 3, described as a pharmaceutical
supplement, holds four core chapters including week 1's
de-identification (R1-294). *Fix:* either add 03 to the core
(replacing, for example, 23 or 25b in week 10) or move 03's intake
section and 'three registers' into 01-why; place 14b explicitly; and
relabel Volume 3 or move its core chapters to Volume 1. **Reopens
decision 16** (the core list) and, for the volume move, **decision
23**. Note also that the core list printed in the preface already
differs from decision 16's list: commit `e65549e` (November) replaced
the shell chapter with the compendium chapter, and no decision
records the change.

**G3. Persuasion arrives late and rests on two old cases.** The
landing page, preface, and introduction contain no documented case
(R1-003, R1-004); 01-why's two cases are from 2006 to 2013, from
genomics and macroeconomics, with none from trials, data science, or
industry, and no success story (R1-024). Of the skeptical PI's four
objections: (a) time is answered without a cost (R1-028); (b)
'published for twenty years without this' is not answered anywhere
(R1-027); (c) 'tools change' is answered with 'the tooling finally
settled', which the book's own 'Tooling as of October 2026' appendix
contradicts, when the durable answer is that the concepts are older
than the tools (R1-009); (d) 'an LLM will do it' is the best
answered, but its strongest argument is never made: an agent can only
run, test, and revert code safely in a project that has a pinned
environment, tests, and version control (R1-021). The one
supervisor-facing script (01-why exercise 5) requires events from the
student's own work that a first-year student does not have (R1-023).

**G4. Audience framing.** See Section 2.

**G5. Setup failure paths.** The novice's first two weeks fail in
predictable places: no instruction to obtain the book's repository
before 04b needs it (R1-045, blocking); every install route needs
admin rights, with no route for a managed laptop (R1-049); the CRAN
Windows installer leaves R off the `PATH`, so the readiness checklist
fails at row one (R1-057); the repository has no `.gitattributes`, so
Git for Windows turns the LF CSVs into CRLF and falsifies 04b's
byte-level claims (R1-052); `gh` is used but never installed
(R1-061); Docker installation, WSL 2, and Docker Desktop licensing
are never covered (R1-073); the Rtools rule is wrong for R 4.6
(R1-053); trailing comments in the first shell commands break when
pasted into zsh (R1-046). The optional shell chapter is in fact
required by the core Git chapters (R1-044). *Fix:* a 'Day zero'
section or appendix with one tested path per platform, including a
no-admin path, verified on a clean Windows and macOS account.

**G6. Data governance at the point of habit.** The rule against PHI
in unapproved places is stated in 02b and 21 but not carried into the
moments where students act: the daily push to GitHub (R1-065), the
LLM account a student actually uses (R1-090), an agent reading the
project directory (R1-091), `btw` exposing a loaded session (R1-092),
the deposit manifest (R1-261), the ADNI container (R1-230), the
seeded de-identification crosswalk that anyone can regenerate
(R1-146), and an unblinded by-arm Shiny table (R1-291). These are the
places a professional reader would look first.

**G7. HF-HOME is consistent in its numbers but not its descriptions.**
House rule 13 holds for numbers. Descriptions of the same study still
disagree: the tipping-point analysis in 17 and 18 imputes given arm
only while the primary analysis is covariate-adjusted and missingness
is argued to depend on area (R1-137, R1-180, found independently by
two agents); 25b's memo misnames the primary estimator and attributes
an MCID to a SAP that names none (R1-240); an open-label trial is
repeatedly 'unblinded'; 11 reports by-arm interim outcomes for 2025
while 18 locks the SAP in 2026 (R1-155); 13 calls discharge vitals
post-randomization in one place and baseline covariates in another;
05 calls an IPW analysis an MNAR sensitivity analysis (R1-063).
*Fix:* a one-page HF-HOME fact sheet (design, blinding, estimand,
primary estimator, timeline, MCID or its absence) generated from the
SAP and cited by every chapter.

**G8. Currency.** The October verification commits hold up on what
they checked (K-web re-verified the checkout SHA, the R submission
pilot dates, ICMJE 2026, NOT-OD-25-132, and the FDA AI draft). What
has aged is concentrated in fast-moving items: GitHub Actions (Node 20
removed from runners on 2026-09-23, checkout now at v7, native
workflow lockfiles since 2026-10-28; R1-190, re-fetched by the lead);
the EU AI Act (the Digital Omnibus reported in force since
2026-07-27, secondary source; R1-255); the OSTP public-access memo
(a repeal reported in secondary sources; R1-005); Rtools45 serving
R 4.6 (R1-053); `ellmer` removing `extract_data()` (R1-094, blocking,
re-fetched); purrr's pre-1.0 error transcripts in 14b; CONSORT 2025
replacing 2010 in 17's reporting table; ICH E6(R3) Annex 2. The
canonical Dockerfile pins R 4.4.0 while the book's lockfile records
R 4.6.1 (R1-075). Twelve undated 'as of this writing' hedges in nine
files remain (J-cross table); house rule 9 calls for dated boxes.

**G9. Apparatus that ships unfinished.** The instructor guide (G) is
about 1,200 lines of revision notes and 100 lines of guidance, with
internal to-do notes addressed to the author (R1-282, R1-283); it has
no first-quarter schedule, setup week, or policy on graded work in a
book that prints every key. The credits page prints a TODO (R1-292).
Only 26 of 107 glossary entries are linked from any chapter, and LLM,
CDISC, FDA, NIH, API, CRAN, SQL, and HF-HOME are absent from it
(R1-278); API is never expanded in the APIs chapter (R1-098); 'CI'
means both continuous integration and confidence interval.

**G10. Industry practice gaps a pharmaceutical referee would note.**
The eCTD folder names in 19 are wrong (R1-201, verified against the
FDA Technical Conformance Guide); Part 11 is presented without the
2003 enforcement-discretion guidance (R1-198); double programming is
presented as applying to every output, with no risk-based QC tiers
(R1-196); PROC COMPARE and cross-language QC appear nowhere (R1-209);
the trial MMRM in 22 omits the baseline covariate; every CI recipe in
20 runs `tinytest::test_all()` without loading the project's
functions, so a real test fails (R1-189, confirmed by the lead).

**G11. Length.** The PDF rendered at HEAD on 2026-11-26 runs to
1,343 pages (verified, `pdfinfo`). That matches the plan's projection
of about 1,350 pages with all tiers (Part 13.4); the 1,188 pages in
the implementation record predate the Tier 2 and 3 additions. The
three volumes were measured after the split (Part 13.7: 648, 448, and
336 pages), but before the November commits that moved `renv`,
Docker, and the compendium into the first quarter and Volume 1
(`e65549e`, `977bec7`); the volume page counts at HEAD are not
recorded and were not measured in this review.

## 4. Chapter-by-chapter findings

Findings are in book order. 'Lead:' marks a note added during
reconciliation, including every claim the lead re-checked.

### `half-title.qmd`

**R1-001** (major) `analysis/report/half-title.qmd:3`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* A-open-10. Also reported as J-cross-12.  
*Quote:* Reproducible analysis workflows for biostatisticians.  
*Problem:* The framing tension is open (prompt Section 2). Every audience statement in the opening names biostatistics only: here, copyright:9, index:4-6, preface:5 and 19-20, 00-intro:173-178 and 354-363. Data science students and entry-level data science engineers, part of the recorded audience, are never addressed, and no motivating case comes from their work.  
*Why it matters:* A data science reader concludes in the first page that the book is not for them, although most of Parts II to V is discipline-neutral.  
*Fix:* Keep the focus and add bridges. (1) Subtitle: 'Reproducible analysis workflows for biostatistics and health data science'. (2) In 00-intro 'Who this book is for', add: 'If you are coming from data science rather than biostatistics, Parts II to V apply to you unchanged; the clinical running study supplies context, not prerequisites. Part VI (CDISC, SAS) is optional for you, and @sec-databases and @sec-cloud may matter more.' (3) Add at least two non-clinical cases to @tbl-why-cases (A-open-03). (4) Mention 'data science' once in index.qmd and in the preface's first section.


### `copyright.qmd`

**R1-002** (minor) `analysis/report/copyright.qmd:22`  
*Viewpoint:* student. *Evidence:* inspected (`_quarto.yml:32` site-url is https://practicum.rgtlab.org; vol1-about.qmd:5 uses the same). *Prior:* new. *Source:* A-open-28. Also reported as J-cross-26.  
*Quote:* Retrieved from <https://rgtlab.org/practicum>.  
*Problem:* The recommended citation URL differs from the site URL used everywhere else. Recorded open in voice-pass-concerns. Also 'First draft: Spring 2026' (28) against the preface signature 'Summer 2026' (275).  
*Why it matters:* A citation that points to a different host may break.  
*Fix:* Treat https://practicum.rgtlab.org (the `site-url` in `_quarto.yml`) as canonical and change the two files that diverge from it, `copyright.qmd:22` and `_variables.yml:3`; reconcile the two dates.


### `index.qmd`

**R1-003** (major) `analysis/report/index.qmd:8`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* A-open-01.  
*Quote:* The book covers the practical workflow that surrounds statistical modeling: reproducibility, Git infrastructure, Docker, Quarto reporting, tidyverse data wrangling, and clinical-trial case studies.  
*Problem:* The HTML landing page, the first page a web reader sees, is a topic list. It names no reader, states no problem, and gives no reason to continue. It also misdescribes the content: the case studies are Palmer penguins and ADNI (an observational cohort), not clinical trials; the clinical trial (HF-HOME) is the running study. It omits AI-assisted coding, testing, CDISC, and team science, which are the book's distinctive topics.  
*Why it matters:* The author's first goal is to convince a reader who did not ask to be convinced. On the web edition, this page decides whether that reader opens the preface.  
*Fix:* Replace lines 8-16 with a three-part opening of about 120 words: (1) one concrete failure in two sentences, for example 'A spreadsheet range that omitted five countries changed a published growth estimate from -0.1 to 2.2 percent, and it took a graduate student with the file to find it'; (2) the reader, named broadly ('for master's students in biostatistics and data science, and for analysts in their first job'); (3) the promise, 'By the end you can hand a stranger a project that rebuilds every number with one command, and you can check what a coding agent writes.' Then the topic list, corrected to 'a running clinical trial (HF-HOME), two worked case studies, and a capstone'.


### `preface.qmd`

**R1-004** (major) `analysis/report/preface.qmd:5`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* fix for Finding 11 incomplete. *Source:* A-open-02.  
*Quote:* Most biostatistics graduate curricula teach statistical theory thoroughly. They teach practical data-analysis skill casually.  
*Problem:* The preface opens with a critique of curricula, addressed to the people who design them, and reaches no concrete case at all; its only examples are policy statements (42-50) and three hypothetical failures (129-135). Finding 11 recorded that 'the best hook in the book ... sits in the preface' and that openings should state a problem; the preface still opens with an argument about credit hours. The phrase 'casually' and 'the degree least prepared them for' (20-21) read as criticism of the faculty who will decide whether the student spends time on this book.  
*Why it matters:* The skeptical PI is often a member of the curriculum committee being criticized. The student reader, meanwhile, gets no vivid reason before line 129.  
*Fix:* Open the preface with the three silent failures, made concrete in one HF-HOME sentence each (move 129-135 to the top), followed by one real case in two sentences (the Duke paragraph of 01-why, condensed). Recast lines 5-22 as a neutral observation: 'Graduate programs examine what can be examined, and the practice of analysis is hard to examine. It is therefore learned by apprenticeship. This book makes the apprenticeship explicit.' Delete 'casually' and 'Unfortunately'.

**R1-005** (major) `analysis/report/preface.qmd:44`  
*Viewpoint:* PI. *Evidence:* secondary sources only (AIP FYI of 2026-05-20, https://www.aip.org/fyi/scholarly-publishing-costs-under-scrutiny-by-trump-administration; CASRAI; both accessed 2026-11-26); no primary OSTP document on a repeal was found, so treat the repeal as reported, not established. *Prior:* new. *Source:* K-web-02.  
*Quote:* directs every federal research funder to require immediate public access to publications and to the data underlying them.  
*Problem:* AIP FYI (May 2026) reports that 'OSTP is now apparently in the process of repealing the Nelson memo'; the January 2026 appropriations joint explanatory statement asked OSTP to report on its 'process of repealing' the memo, and the House FY2027 Commerce-Justice-Science report 'recognizes that OSTP is in the process of repealing' it and asks NSF to pause new public-access policies. The preface presents the memo as the settled foundation of the 'requirement' argument with no caveat. The same issue affects 25c-federal.qmd:126 to 128, whose footnote says trade-press reports that OSTP 'may reconsider the zero-embargo requirement were unconfirmed'; the reports are now of a repeal process, cited in congressional report language. Agency policies already in force (NIH, accepted on or after 2025-07-01, verified at https://grants.nih.gov/policy-and-compliance/policy-topics/public-access) remain binding.  
*Why it matters:* The preface's first argument to a skeptical PI rests on federal mandates. If the PI knows the memo is being repealed and the book does not, the argument loses credibility; the durable part of the argument is the agency policies, which do not depend on the memo's survival.  
*Fix:* Rest the argument on agency policies in force: 'NIH's 2024 Public Access Policy requires accepted manuscripts to be public on publication, without embargo, for manuscripts accepted on or after 1 July 2025, and NIH's data-sharing policy has applied since January 2023. These implement a 2022 White House memorandum whose future was under review in 2026; the agency policies remain in force.' Update the 25c footnote to cite the appropriations language and record the date checked.

**R1-006** (major) `analysis/report/preface.qmd:47`  
*Viewpoint:* referee. *Evidence:* verified (https://grants.nih.gov/grants/guide/notice-files/NOT-OD-21-013.html, accessed 2026-11-26). *Prior:* new. *Source:* K-web-01. Also reported as A-open-12. Lead: Re-fetched by the lead on 2026-11-26 (https://grants.nih.gov/grants/guide/notice-files/NOT-OD-21-013.html); the scope sentence is verbatim.  
*Quote:* Since January 2023, every NIH application has carried a Data Management and Sharing Plan that becomes a term of the award.  
*Problem:* The NIH Data Management and Sharing Policy applies only to research that generates scientific data. NOT-OD-21-013 states that it 'does not apply to research and other activities that do not generate scientific data' (training, infrastructure, non-research). The preface says 'every NIH application'. The book's own 01-why.qmd:574 to 576 and 25c-federal.qmd:113 state the scope correctly, so the preface contradicts the book.  
*Why it matters:* The preface is the first place a skeptical PI or a referee checks a factual claim; an overstatement here invites the reader to discount the rest of the 'why now' argument.  
*Fix:* 'Since January 2023, every NIH application for research that generates scientific data has carried a Data Management and Sharing Plan, and the approved plan becomes a term of the award.'

**R1-007** (minor) `analysis/report/preface.qmd:49`  
*Viewpoint:* referee. *Evidence:* unverified (search results only, not opened: FDA materials state the requirement applies to studies starting after 17 December 2016 for NDA, BLA, and ANDA, and after 17 December 2017 for commercial IND). *Prior:* new. *Source:* A-open-13. Also reported as K-web-03.  
*Quote:* The FDA has required CDISC-conformant submissions since 2016.  
*Problem:* Imprecise: the requirement attaches to study start dates and submission types, and the binding instrument names the FDA Data Standards Catalog, not CDISC as such. Recorded as open in voice-pass-concerns.  
*Why it matters:* The pharma referee will check this sentence; @sec-cdisc presumably states it precisely, so the preface should match.  
*Fix:* 'For studies that began after 17 December 2016, the FDA requires study data in the standards listed in its Data Standards Catalog (in practice CDISC SDTM, ADaM, and SEND) for new drug, biologics, and generic drug applications.' Confirm against the FDA guidance before printing, and make @sec-cdisc's wording identical.

**R1-008** (minor) `analysis/report/preface.qmd:56`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* A-open-33.  
*Quote:* The rest of the book is, in effect, the technical answer to it.  
*Problem:* 'it' has no clear antecedent after 'these policies' (55); the paragraph also ends on a pointer to a late, non-core chapter (@sec-federal) rather than on the student's benefit.  
*Why it matters:* Clarity of the preface's central argument.  
*Fix:* 'The rest of the book is the technical answer to these requirements.'

**R1-009** (major) `analysis/report/preface.qmd:81`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* new. *Source:* A-open-05.  
*Quote:* Until recently, the tools this book teaches changed from year to year.  
*Problem:* This is the book's only answer to objection (c), and it is an assertion that the book itself contradicts: the appendix 'Tooling as of October 2026' (H-tooling), Positron alongside RStudio, and coding agents that change monthly all show continuing churn. 'Until recently' is also an aging phrase. The argument chooses the weak ground (tools are now stable) instead of the strong ground (concepts outlast tools).  
*Why it matters:* The PI who has watched Sweave, knitr, R Markdown, and Quarto in turn will not accept 'finally settled'. The time-is-wasted objection is the one most likely to cost the student permission.  
*Fix:* Replace lines 81-92 with a durability argument and a small table: 'The tools will change; the ideas they implement have not. Version control predates Git; dependency-aware builds date to make in 1976; lockfiles and containers implement one idea, record the environment. This book's twelve habits (@sec-habits) are stated without reference to any tool, and each chapter teaches the current tool for a habit.' Table columns: habit, what it requires, current tool, previous tool. Move 'Quarto matured...' to H-tooling.

**R1-010** (minor) `analysis/report/preface.qmd:81`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* new. *Source:* J-cross-27.  
*Quote:* The tooling finally settled.  
*Problem:* The aging table above shows two residual risks: relative time in the argument of the preface ('Until recently', 81; 'in 2026', 25, 34; 'Students in 2026', 160), and twelve undated 'as of this writing' hedges on fast-moving facts (E-lab-software.qmd:80, 98, 113, 147; 18-analysis-plan.qmd:426, 955; 19-cdisc.qmd:1043, 1390; 20-testing.qmd:861; 25c-federal.qmd:177, 221; K-interactive-deliverables.qmd:120). The dated stamps in 04, 22, 24, 25c, and H show the book already has the right pattern. Also the PI's objection (c) 'these tools change every year' is the natural reply to 'finally settled'.  
*Why it matters:* An undated 'as of this writing' is unrecoverable once the reader cannot tell the writing date; the preface's year-stamped claims will read as stale in 2027.  
*Fix:* Replace every 'as of this writing' with 'as of 2026-10' (or the verified date). In the preface, replace 'The tooling finally settled. Until recently,' with 'The tooling has been stable since about 2022:' and name the releases, and drop 'in 2026' from 25, 34, and 160.

**R1-011** (major) `analysis/report/preface.qmd:137`  
*Viewpoint:* referee. *Evidence:* verified (https://pmc.ncbi.nlm.nih.gov/articles/PMC10685263/, accessed 2026-11-26: the paper defines time and project management as 'managing multiple projects simultaneously' but reports no count of projects). *Prior:* new. *Source:* A-open-14.  
*Quote:* The work of a statistician consists of ten or fifteen simultaneous projects  
*Problem:* The cited source contains no project count. 03-team-science:780 gives a different, uncited range ('five to fifteen'), and 03:839 and 03:1093 say 'fifteen'. The neighboring claim at 03:783-785 (time and project management second only to coding for respondents with five years or less) is correct per the same source (verified, 77.2 versus 89.9 percent 'absolutely essential'), which resolves the open item in voice-pass-concerns for 03:784.  
*Why it matters:* A citation that does not support its number is the kind of error a referee generalizes from.  
*Fix:* Preface 137-139: 'A collaborative statistician usually carries several projects at once, and early-career statisticians rate managing them as the most essential skill after coding [@slade2023team].' At 03:780, 'You will carry several active projects at once (often more than five)' and label any number as the authors' experience. Make 03:839 and 1093 agree.

**R1-012** (minor) `analysis/report/preface.qmd:157`  
*Viewpoint:* student. *Evidence:* inspected for 03-team-science (read in full; no such section) and 01-why (has 'Where judgment enters'); inferred for other chapters from a heading grep for 'judg', 'cannot', 'decide', and 'limit' in 08-renv, 09-docker, 13-wrangling, 15-joins, 20-testing, which found no such section (a differently titled section could exist). *Prior:* fix for Finding 13 incomplete. *Source:* A-open-17.  
*Quote:* section on what the tool cannot decide for you.  
*Problem:* The preface says every chapter contains such a section (156-157). The promise is not kept as stated. Similarly, preface:77-79 and 163-165 say every chapter 'closes' or 'ends' with LLM prompts, whereas conventions:92-97 and 00-intro:312-315 place prompts beside the task inside sections (as in 01 and 03). Finding 13 recorded that the preface misdescribed the chapter pattern.  
*Why it matters:* A reader who looks for the promised section and does not find it discounts the preface's other claims.  
*Fix:* 'Every chapter names the decisions its tools cannot make for you.' and 'LLM prompt callouts sit beside the tasks they help with, each with the check that verifies what the model returns.'

**R1-013** (minor) `analysis/report/preface.qmd:167`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* fix for Finding 14 incomplete. *Source:* A-open-18.  
*Quote:* ADNI MCI prediction) are carried end-to-end, from project  
*Problem:* The preface never mentions HF-HOME, the running study used from 01-why onward, nor the capstone; it presents the two late case studies as the book's thread. Finding 14 recorded the same mismatch.  
*Why it matters:* A self-study reader does not learn that one study carries the book, which is its strongest pedagogical device.  
*Fix:* Replace the bullet with: '**One running study.** HF-HOME, a simulated multi-site trial of home health visits after heart-failure discharge, runs from the first chapter to a capstone that deposits it. Two further case studies (Palmer penguins; ADNI, real data under a use agreement) show the workflow on other data.'

**R1-014** (major) `analysis/report/preface.qmd:246`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* J-cross-03. Also reported as A-open-15. Lead: Five chapter-level instances are kept as separate findings so each card can be fixed in place: B-tool1-19, E-data2-10, F-repro-07, H-cases-24, I-close-20.  
*Quote:* Outside the core, and suited to the second quarter or to independent reading: @sec-team-science, @sec-apis, @sec-types,  
*Problem:* Six core chapters list non-core chapters as prerequisites on their 'You'll need' cards: 02b-deidentification.qmd:52-54 and 25d-ethics.qmd:53-54 and 25b-communicating.qmd:51 need @sec-team-science; 15-joins.qmd:48-49 and 20-testing.qmd:53-54 need @sec-types; 18-analysis-plan.qmd:52-54 needs @sec-deident-practice. Team science is needed by three core chapters, types by two.  
*Why it matters:* A one-quarter student told those chapters are 'outside the core' meets prerequisites they were told to skip, in Week 1 (02b) and Week 6 (joins).  
*Fix:* Either add @sec-team-science and @sec-types to the core (and drop @sec-ai-coding to Week 10 reading or move @sec-penguins out, keeping twenty), or rewrite each card to name the specific section needed ('the three registers of a claim, @sec-team-science-registers, ten minutes') and add a row to the preface table: 'Core chapters cite these sections of non-core chapters: ...'.


### `conventions.qmd`

**R1-015** (minor) `analysis/report/conventions.qmd:73`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* A-open-32.  
*Quote:* The book uses five kinds, so that each one means one thing.  
*Problem:* Chapters also use 'In this chapter', 'Skip ahead?', and 'Solution' callouts (for example 01-why:54, 84, 148), so readers see eight kinds.  
*Why it matters:* The convention page is a promise the reader checks.  
*Fix:* 'Besides the chapter card, the skip-ahead quiz, and folded solutions, the book uses five kinds of callout, each with one meaning.'


### `00-intro.qmd`

**R1-016** (minor) `analysis/report/00-intro.qmd:19`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* fix for Finding 11 incomplete. *Source:* A-open-29.  
*Quote:* A practicum is a supervised, hands-on course of study.  
*Problem:* The introduction opens with a definition, as Finding 11 recorded, and contains no motivating case. It also keeps a hedge the house rules remove: 'is, it appears, part of the learning' (213-215).  
*Why it matters:* The introduction is the second page of the opening the author wants to persuade with.  
*Fix:* Open with three sentences from the 'habits' section (230-235: the join, the package update, the stale file, all running without complaint), then 'A practicum is...'. At 213-215, 'The effort of producing the answer yourself is part of how it is learned' with a citation to the generation-effect or desirable-difficulties literature.

**R1-017** (minor) `analysis/report/00-intro.qmd:58`  
*Viewpoint:* student. *Evidence:* verified (`grep -c '@sec-functions'` on preface, 00-intro, J-cheat-sheets returns 0; 14b-functions.qmd:1 and :1218 define the chapter and its cheat sheet). *Prior:* new. *Source:* J-cross-04.  
*Quote:* @sec-acquisition, @sec-apis, @sec-wrangling, @sec-types, @sec-joins, @sec-databases (optional)  
*Problem:* The Phase K functions chapter (14b) is missing from the intro's parts table, from all three of the preface's core, outside-core, and optional lists (preface.qmd:227-253), and from the cheat-sheet index. The plan (13.7) fixed the same omission in part-3.qmd only; vol1-part-3.qmd:16 lists it.  
*Why it matters:* A reader planning a course or a self-study path cannot place the chapter that teaches functions and debugging, which testing (core) presumes.  
*Fix:* Add @sec-functions after @sec-types in 00-intro:58, to the preface 'outside the core' list (or the core; see J-cross-03), and a row '| | @sec-functions | @tbl-functions-cheat-sheet |' in J-cheat-sheets.qmd after line 31.

**R1-018** (minor) `analysis/report/00-intro.qmd:87`  
*Viewpoint:* student. *Evidence:* inspected (`_quarto.yml` lines 115-126 list nine lettered appendices plus credits and colophon). *Prior:* new. *Source:* A-open-16. Also reported as J-cross-14.  
*Quote:* Eight appendices follow.  
*Problem:* Nine appendices are built; the paragraph lists eight and omits 'Interactive Deliverables' (K-interactive-deliverables). This is the same defect, a stale appendix count in this paragraph, that the September review (docs/review-white-paper.md, Finding 1) recorded and fixed once; a later appendix made it stale again.  
*Why it matters:* A count that is wrong teaches the reader not to trust orientation text; it will recur at every appendix change.  
*Fix:* Remove the count: 'The appendices are listed below.' Add 'and a guide to interactive deliverables such as Shiny apps (@sec-interactive)' (use the actual anchor).

**R1-019** (major) `analysis/report/00-intro.qmd:186`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* fix for Finding 30 incomplete. *Source:* A-open-11.  
*Quote:* master's level (linear and generalized linear  
*Problem:* The introduction requires familiarity with statistical methods at the master's level, including generalized linear models and survival (185-187). Its prerequisites contradict the preface (182-187: 'An undergraduate statistics background' and 'Basic R familiarity') and the recorded reader (first-year MS, one R course, no terminal habit). 00-intro also requires 'R proficiency at the level of R for Data Science' (182-184) and 'Comfort with the command line' (188-189), while @sec-shell is optional and written for readers new to the terminal (preface:251-252). Finding 30 recorded the stats contradiction; it is still present.  
*Why it matters:* A first-year student reading the introduction concludes they are unqualified, or a self-study reader skips the shell chapter because the book assumed the command line.  
*Fix:* Replace 00-intro lines 180-189 with the preface's list, verbatim, and delete the preface's version (keep one source). State: 'You do not need master's-level methods; where a chapter uses a model you have not met, it says what the model estimates. You do not need the command line; @sec-shell teaches it.'

**R1-020** (major) `analysis/report/00-intro.qmd:188`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* J-cross-13.  
*Quote:* Comfort with the command line and basic file- system operations.  
*Problem:* The introduction assumes command-line comfort, while the preface (preface.qmd:250-251) and instructor guide (G-instructor-guide.qmd:23-25) make @sec-shell optional 'for readers new to the terminal', and the stated reader has 'no terminal habit'. Decision 16 had included the shell in the core; the core now omits it.  
*Why it matters:* A student who reads the assumption list concludes the book is not for them, or skips the shell chapter that the later chapters quietly lean on.  
*Fix:* Replace the bullet with: 'No command-line experience: @sec-shell teaches what the book uses, and later chapters give every command in full.' Move it to the 'We do not assume' list at 00-intro.qmd:193-198.

**R1-021** (major) `analysis/report/00-intro.qmd:344`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* A-open-08.  
*Quote:* Large language models, and the coding agents built on them, increase analyst productivity. They do not replace analyst judgment.  
*Problem:* An empirical claim stated as settled, with no citation; the evidence on productivity is mixed (for example, a 2025 randomized study of experienced open-source developers reported slower completion with AI tools; unverified, K-web to confirm). The preface's version (58-79) is also uncited and dated ('By 2026'). The strongest reply to objection (d) is absent from the opening: agents need the infrastructure this book teaches.  
*Why it matters:* Objection (d) is the newest and the one a student is most likely to hear. A reply that rests on an unsourced productivity claim is easy to dismiss.  
*Fix:* Replace the sentence with: 'Whether these tools make an analyst faster is still being measured, and the early studies disagree. What is not in dispute is that an agent can only be checked in a project that it can rebuild, test, and roll back. A pinned environment, tests, and version control are what turn an agent's edit from something you must trust into something you can verify; the agent does not remove the need for this book's tools, it raises it.' Point to the agent-audit prompt at 01-why:479-510 as the demonstration.


### `01-why.qmd`

**R1-022** (blocking) `analysis/report/01-why.qmd:12`  
*Viewpoint:* referee. *Evidence:* verified (https://pmc.ncbi.nlm.nih.gov/articles/PMC5019530, accessed 2026-11-26: Federal Register notice of 9 November 2015, ORI finding of research misconduct against Potti, including reversing responder status for 24 of 133 subjects, listing the Nature Medicine 2006 paper). *Prior:* new. *Source:* A-open-04. Also reported as K-web-05. Lead: Re-fetched by the lead on 2026-11-26: Federal Register notice 2015-28437 (https://www.federalregister.gov/documents/2015/11/09/2015-28437/findings-of-research-misconduct) records that ORI found misconduct 'by including false research data' and lists Nature Medicine 12:1294-1300 (2006); the respondent 'neither admits nor denies' the findings, which the fix must say.  
*Quote:* None of these errors stopped any code from running, and each produced a signature that looked like a finding.  
*Problem:* The opening case is told as a story of honest analytic errors. The Office of Research Integrity later found that the lead investigator engaged in research misconduct, including altering data sets to improve predictor accuracy, in the very paper this paragraph describes. The chapter then states at 377-378 that irreproducible failures are 'almost never fraud', directly after using a case that was found to involve falsification. Separately, the paragraph implies that forensic reconstruction stopped the trials ('Months of forensic reconstruction did', 15-17); my understanding is that an internal review allowed the trials to resume and that they were halted only after a falsified credential was reported in 2010 (unverified; check against iom2012omics).  
*Why it matters:* The Duke story is well known among senior biostatisticians. A PI who knows it will discount the opening paragraph, and with it the chapter. The omission also hides the case's strongest lesson for this book: published, reproducible evidence of error was not enough to stop the trials until something unrelated surfaced, which is an argument for making the code and data available from the start.  
*Fix:* Add two sentences after line 15: 'A federal investigation later found that some of the data had been altered, and the lead investigator was found to have committed research misconduct [cite the 2015 Federal Register notice]. The errors Baggerly and Coombes documented were visible from the published data years earlier, but without the original code and data they could be disputed rather than settled.' At 377-378, change 'almost never fraud' to 'rarely fraud, and a compendium protects you in either case: it makes honest errors findable and makes fabrication harder to hide.' Correct the halting sequence once checked against the IOM report.

**R1-023** (minor) `analysis/report/01-why.qmd:70`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* A-open-09.  
*Quote:* State the cost-benefit case for reproducibility to a skeptical  
*Problem:* The objective (70-72) asks for the case 'in terms of events from your own work', and exercise 5 (586-600) requires the student to cite 'events from the group's own recent history'. A first-year master's student has no such history and no standing to cite the group's failures to its PI. The book gives no ready language for the conversation the prompt identifies as decisive.  
*Why it matters:* The student's personal benefit and the means of persuading the supervisor are what the author asked the opening to deliver.  
*Fix:* Allow the cases of this chapter as the evidence ('events from your own work, or from the cases in this chapter'). Add a callout 'Talking to your supervisor' with four two-sentence replies, one per objection (a) to (d), drawn from A-open-05 to A-open-08, and a one-line request ('May I spend two days putting this analysis in a repository with a lockfile, so you can rerun it yourself?').

**R1-024** (major) `analysis/report/01-why.qmd:102`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* fix for Finding 30 incomplete. *Source:* A-open-03.  
*Quote:* Published analyses nonetheless fail this bar often, when someone outside the original team tries to rerun them from the materials provided.  
*Problem:* The central empirical claim of the opening ('often') carries no citation and no number. The whole opening contains only two documented cases (Duke 2006 to 2010; Reinhart and Rogoff 2010 to 2013), both more than a decade old, both outside clinical trials, and neither from data science, machine learning, or public health operations. No case is a success. Finding 30 added these two cases; the inventory remains thin for a reader who must be persuaded and narrow for the data science reader.  
*Why it matters:* A skeptical PI reads 'often' as rhetoric. A data science reader sees no failure from their own field. Two old cases invite the reply 'that was then, and that was fraud or economics'.  
*Fix:* Support line 102 with a rate, for example the large-scale rerun of R code deposited in Harvard Dataverse (Trisovic et al. 2022, Scientific Data, which reported that most R files failed to run cleanly; unverified, confirm the figure) and the Science code-policy audit (Stodden, Seiler, and Ma 2018, PNAS; unverified). Extend @tbl-why-cases to five or six rows that span fields and include one success, chosen from the K-web case bank. Candidates (all unverified here): Excel's automatic conversion of gene names in supplementary files (Ziemann, Eren, and El-Osta 2016, Genome Biology); the 2020 loss of about 16,000 COVID-19 case records in England when an Excel XLS template hit its row limit; the Surgisphere retractions of 2020 (Lancet and NEJM), a data-provenance failure; the platform-dependent file ordering in a published chemistry script (Bhandari Neupane et al. 2019, Organic Letters), an environment-leg failure; data leakage across hundreds of machine-learning papers (Kapoor and Narayanan 2023, Patterns); and, as a success, the FDA R Consortium submission pilots, in which a regulator rebuilt an R analysis from the submitted package.

**R1-025** (minor) `analysis/report/01-why.qmd:131`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* A-open-20.  
*Quote:* This book uses the NASEM words.  
*Problem:* Immediately after, the book says 'This book is about methods reproducibility' (133) and uses Goodman's 'methods', 'results', and 'inferential' throughout the chapter (149-153, 726-727, answers 786-792). The novice is told one vocabulary and shown another.  
*Why it matters:* Terminology is the chapter's first learning objective.  
*Fix:* 'This book uses Goodman's three kinds when the distinction matters, and otherwise the NASEM pair: reproducible (same data and code) and replicable (new data).'

**R1-026** (minor) `analysis/report/01-why.qmd:202`  
*Viewpoint:* referee. *Evidence:* unverified. *Prior:* new. *Source:* A-open-22. Also reported as K-web-04.  
*Quote:* Cases like these led Congress to direct the National Science Foundation to commission the NASEM report  
*Problem:* The report was mandated by statute (the American Innovation and Competitiveness Act of 2017, from memory, unverified); attributing the mandate to these cases is an inference the citation does not make.  
*Why it matters:* A causal claim about policy history needs its source.  
*Fix:* 'Concern about such failures led Congress, in 2017, to direct the National Science Foundation to commission the NASEM report' with the statute cited, or drop 'Cases like these led' and state only the mandate.

**R1-027** (major) `analysis/report/01-why.qmd:556`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* new. *Source:* A-open-07.  
*Quote:* Most arguments for reproducibility are framed in terms of scientific virtue.  
*Problem:* Objection (b), 'I have published for twenty years without Docker or Git', is not answered anywhere in the opening files. The self-interest argument here addresses the analyst, not the PI's record or the PI's interest in supervising the student.  
*Why it matters:* It is the most common form of the objection, and the student needs a respectful reply to it.  
*Fix:* Add a short subsection 'If your supervisor has never needed this' after line 572: 'Your supervisor's results were protected by their own care and memory. Those do not transfer to a student, and they leave with the person. Three things have also changed: funders now require data sharing plans (@sec-federal), several journals review code before publication [cite one current journal policy, verified], and coding agents now write code faster than anyone can read it. The tools in this book do not replace your supervisor's judgment; they let your supervisor check your work in minutes instead of trusting it.' End with the last sentence as the line the student can say.

**R1-028** (major) `analysis/report/01-why.qmd:571`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* new. *Source:* A-open-06.  
*Quote:* The cost is highest at the start of a project, and the savings recur at every event.  
*Problem:* The answer to objection (a) is stated without a cost. The book never says how much time the habits take to learn or to apply, and the durations in @tbl-why-cost (563-567: 'A week', 'Half an hour', 'A month') are unsourced. No row is about a thesis, which is the PI's actual concern for this reader.  
*Why it matters:* The PI's objection is quantitative ('time away from the thesis'). A reply without a number does not answer it.  
*Fix:* Add after line 572: 'For a thesis student, the minimum set (a Git repository, a lockfile, one script that runs with Rscript, and a Quarto report) takes about two working days to learn from Chapters 6, 7, 9, and 23, and adds minutes per week thereafter. [Label as the authors' estimate.]' Add two rows to @tbl-why-cost: 'A committee member asks for the analysis rerun without one outlier' and 'A thesis chapter becomes a paper eighteen months later', each with a without and with entry. Label every duration in the table as illustrative.

**R1-029** (minor) `analysis/report/01-why.qmd:630`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* A-open-19.  
*Quote:* The weighting was a question of correctness, and it only became visible once the analysis could be rebuilt.  
*Problem:* By the chapter's own taxonomy (@tbl-why-kinds, 112-116), a disputed weighting choice is inferential reproducibility (analyst choices), not correctness. Rogoff and Reinhart defended the weighting as a legitimate choice (their published response, seen in search results, unverified), and the chapter itself calls it 'analyst choices' at 191-192.  
*Why it matters:* The section's point is that reproducibility and correctness differ; mislabeling the example blurs the distinction it teaches.  
*Fix:* 'The weighting was a disputed choice, an inferential question, and it could be argued about only once the analysis could be rebuilt. The omitted countries were simply an error.'

**R1-030** (minor) `analysis/report/01-why.qmd:657`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* A-open-21.  
*Quote:* That is why the book puts @sec-ethics last rather than treating the infrastructure as the goal.  
*Problem:* The ethics chapter is chapter 32 of 35 in the single book, is in week 9 of the core, and is early in Volume 3; 00-intro:82-85 says a print volume may place it earlier. Recorded open in voice-pass-concerns.  
*Why it matters:* Contradictory claims about structure confuse a reader using the book map.  
*Fix:* 'That is why the book treats @sec-ethics as the culmination of the infrastructure rather than as part of it.'


### `03-team-science.qmd`

**R1-031** (minor) `analysis/report/03-team-science.qmd:22`  
*Viewpoint:* referee. *Evidence:* unverified (search results, not opened, attribute it to Tukey's 'Sunset Salvo', The American Statistician, 1986; one obituary paraphrases it). *Prior:* new. *Source:* A-open-27.  
*Quote:* The best thing about being a statistician is that you get to play in everyone's backyard.  
*Problem:* The attribution 'quoted in his New York Times obituary (2000)' is not confirmed; secondary sources point to a 1986 article, and wording varies.  
*Why it matters:* A misattributed epigraph in a chapter on professional standards invites a referee's correction.  
*Fix:* Confirm against Tukey (1986) 'Sunset salvo', The American Statistician 40(1), and cite that if the sentence appears there; otherwise attribute as 'widely attributed' with no source.

**R1-032** (minor) `analysis/report/03-team-science.qmd:263`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* A-open-24.  
*Quote:* That decision turned the project into HF-HOME, the randomized trial whose statistical analysis plan (SAP) is the worked example of  
*Problem:* The narrative jumps from an abstract due next month to a multi-site randomized trial in one sentence, and does not say what happened to the EHR cohort analysis whose deliverables the intake document has just scheduled (226-235). A novice may infer that confounding concerns routinely turn a retrospective request into a trial.  
*Why it matters:* The bridge to the running study should be credible to a PI.  
*Fix:* 'The cohort analysis went ahead as an association, labeled as such. Its second red flag also told Dr. X what the cohort could not deliver, and a year later the same question became HF-HOME, a randomized trial funded to answer it.'

**R1-033** (minor) `analysis/report/03-team-science.qmd:378`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* A-open-30.  
*Quote:* the call below is close to a verbatim  
*Problem:* The call is described as 'close to a verbatim transcript of real first calls' (378-379), an unsourced claim about real calls; if literally true it raises a confidentiality question, and if a composite it should say so.  
*Why it matters:* The book teaches calibrated claims (03:1162-1163).  
*Fix:* 'the call below is a composite of first calls of this kind.'

**R1-034** (minor) `analysis/report/03-team-science.qmd:579`  
*Viewpoint:* student. *Evidence:* inspected (_habits.md item 11: 'Lead with the answer, and match the verb to the design.'). *Prior:* new. *Source:* A-open-25.  
*Quote:* Match the verb to the evidence  
*Problem:* Habit 11 is quoted with 'evidence' here and 'design' at 1088 and in _habits.md. Recorded open in voice-pass-concerns.  
*Why it matters:* The habits are numbered so that wording is stable.  
*Fix:* '**Match the verb to the design** (Habit 11).'

**R1-035** (minor) `analysis/report/03-team-science.qmd:942`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* A-open-23.  
*Quote:* With documented justification  
*Problem:* The roles matrix lets the PI unlock a locked record with only 'documented justification', while the data manager needs 'PI or sponsor sign-off'. The chapter's own principle (950-958) is that people with a stake in the result must not be able to change the record; the PI has the largest stake.  
*Why it matters:* Students will reuse this matrix in real studies (exercise 9 asks them to).  
*Fix:* Change the PI cell to 'No; authorizes an unlock that the data manager performs, with the reason logged', and the data manager cell to 'With PI or sponsor authorization, logged'.

**R1-036** (minor) `analysis/report/03-team-science.qmd:1001`  
*Viewpoint:* referee. *Evidence:* unverified. *Prior:* new. *Source:* A-open-31.  
*Quote:* Most trials of HF-HOME's size run their data collection in REDCap  
*Problem:* Unsourced generalization; industry-sponsored trials of this size commonly use commercial electronic data capture systems, and REDCap's suitability for regulated trials depends on local configuration and validation.  
*Why it matters:* The pharma referee and students heading to industry will meet other systems first.  
*Fix:* 'Many academic trials of HF-HOME's size run their data collection in REDCap...; industry trials more often use commercial electronic data capture systems, which implement the same roles and locks.'

**R1-037** (minor) `analysis/report/03-team-science.qmd:1058`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* A-open-26.  
*Quote:* For a new two-site trial, draft a roles matrix like  
*Problem:* Exercise 9 precedes cumulative exercises 7 and 8 (1097, 1116). Recorded open in voice-pass-concerns.  
*Why it matters:* Instructors assign by number.  
*Fix:* Renumber the data-management exercise 7 and the cumulative exercises 8 and 9.


### `02b-deidentification.qmd`

**R1-038** (minor) `analysis/report/02b-deidentification.qmd:13`  
*Viewpoint:* PI. *Evidence:* unverified (the Barth-Jones critique of the Weld re-identification is from knowledge; not opened). *Prior:* new. *Source:* B-tool1-24.  
*Quote:* The same is true of every clinical dataset you will release.  
*Problem:* The Weld case is told without its standard caveat. Weld's hospitalization had been publicly reported, which made him unusually easy to single out, and later analyses (Barth-Jones 2012) argue that the case overstates the success rate of linkage attacks. The closing sentence generalizes from one case to 'every clinical dataset'. A skeptical PI who knows the critique will discount the chapter's opening.  
*Why it matters:* Persuasion depends on cases the skeptic cannot easily dismiss. The 87 and 63 percent estimates that follow are the stronger evidence and should carry the generalization.  
*Fix:* Replace the sentence with 'His case was unusually public, but the mechanism is general, and it applies to the clinical datasets you will release (see the census estimates below).' Add a footnote citing Barth-Jones (2012) for the caveat.

**R1-039** (major) `analysis/report/02b-deidentification.qmd:52`  
*Viewpoint:* student. *Evidence:* inspected (preface.qmd:233-251 lists 02b in core week 1 and @sec-team-science and @sec-deident-practice outside the core). *Prior:* new. *Source:* B-tool1-19.  
*Quote:* @sec-why for the case that an analysis must be rerunnable by someone else, and @sec-team-science for the intake conversation  
*Problem:* A week-1 core chapter names a non-core chapter as a prerequisite. The cumulative exercise (536) 'uses @sec-team-science', and its model answer relies on @sec-team-science-intake (555). The chapter also defers the residual-risk measurement and the worked release to non-core 02c (56, 325). A one-quarter student therefore meets 02b's prerequisite only in the second quarter, if at all, and never sees a quasi-identifier risk computed.  
*Why it matters:* The prompt asks whether any core chapter depends on a non-core one. This dependency is explicit in the chapter card.  
*Fix:* Change the card to 'You'll need: @sec-why. @sec-team-science, outside the one-quarter core, gives the intake conversation in more depth.' Make exercise 3 self-contained by quoting the two intake questions it needs. Add one sentence at line 325 so that the core reader knows what 02c adds (k-anonymity on the HF-HOME release).

**R1-040** (major) `analysis/report/02b-deidentification.qmd:100`  
*Viewpoint:* student. *Evidence:* inspected (chapter text); the GDPR point (pseudonymized data remain personal data, Recital 26) is from knowledge, unverified on the web. *Prior:* new. *Source:* B-tool1-21.  
*Quote:* The principles transfer to the European General Data Protection Regulation (GDPR) and other regimes, though the specific rules differ.  
*Problem:* The chapter never says when HIPAA applies: to covered entities and their business associates, not to every dataset about people. A data science reader working with app data, consumer records, or a non-covered research partner is outside the Privacy Rule, and the chapter does not say so. The transfer claim is also misleading. Under GDPR, data coded with a retained crosswalk, which this chapter recommends as a Safe Harbor linkage key, are pseudonymized and remain personal data. State laws (for example California's) add further definitions. This is the framing tension in prompt Section 2, at the chapter where it costs the most.  
*Why it matters:* The stated audience includes data science students and entry-level engineers. This chapter is the book's only treatment of privacy law in the one-quarter core, and for them it answers the wrong question.  
*Fix:* After line 99, add a three-sentence box, 'Does HIPAA apply to you?': covered entities and business associates only; data outside that scope still fall under DUAs, IRB conditions, and state privacy laws, and HIPAA's two methods remain a useful technical standard; under GDPR, coded data with a crosswalk remain personal data, so 'de-identified under Safe Harbor' does not mean 'anonymous' in the EU sense. Replace 'The principles transfer' with 'The reasoning about quasi-identifiers transfers; the legal thresholds do not.'

**R1-041** (minor) `analysis/report/02b-deidentification.qmd:100`  
*Viewpoint:* student. *Evidence:* verified (https://www.atg.wa.gov/protecting-washingtonians-personal-health-data-and-privacy, accessed 2026-11-26); 'not covered' by grep for CCPA, CPRA, state privacy, consumer health data, Washington (no hits book-wide). *Prior:* new. *Source:* K-web-11.  
*Quote:* The principles transfer to the European General Data Protection Regulation (GDPR) and other regimes, though the specific rules differ.  
*Problem:* The book treats health-data privacy as HIPAA plus a nod to GDPR. US state law now regulates health data outside HIPAA: Washington's My Health My Data Act, described by the state attorney general as 'the first privacy-focused law in the country to protect personal health data that falls outside the ambit of' HIPAA, applied to most regulated entities from 31 March 2024 and carries a private right of action. HIPAA de-identification does not exempt data held by an entity HIPAA does not cover.  
*Why it matters:* Data science engineers at consumer health, wearable, and app companies, part of the stated audience, work with health data HIPAA does not cover; the chapter's implied reassurance ('de-identified data fall outside the Rule's restrictions') does not apply to them.  
*Fix:* Add two sentences: 'HIPAA governs covered entities and their business associates. Health data held by others, such as app and wearable companies, can fall under state consumer-health privacy laws instead, for example Washington's My Health My Data Act (2023), which HIPAA de-identification does not satisfy. Ask counsel which regime applies before assuming HIPAA's pathways.'

**R1-042** (minor) `analysis/report/02b-deidentification.qmd:341`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* B-tool1-22.  
*Quote:* and the analysis files remain de-identified under Safe Harbor.  
*Problem:* The model DMP paragraph answers a prompt about linking 'a patient's visits'. It asserts Safe Harbor status for the analysis files on the strength of the linkage key alone. Visit-level files carry visit dates (the exercise 1 solution notes that other HF-HOME files 'hold full dates', 318-319), and Safe Harbor requires those reduced to the year. A student copying the paragraph makes a Safe Harbor claim the files do not meet.  
*Why it matters:* The chapter's closing argument (350-352) is that a vague paragraph 'makes a claim that is false under Safe Harbor'. The model answer should not make one.  
*Fix:* Change to: '...it is a re-identification code under 45 CFR 164.514(c), so the key itself does not prevent a Safe Harbor claim. Visit dates will be released as intervals from randomization, computed before release, and no other date element finer than the year will be included.'

**R1-043** (minor) `analysis/report/02b-deidentification.qmd:436`  
*Viewpoint:* referee. *Evidence:* unverified (I did not open the HHS 2012 guidance to confirm whether it addresses intervals). *Prior:* new. *Source:* B-tool1-23.  
*Quote:* The alternative that stays inside Safe Harbor is to compute the intervals before release and ship `days_to_visit` instead of any date  
*Problem:* The chapter states as settled that relative intervals are compatible with Safe Harbor. That position is widely held, but the chapter cites nothing for it, and it has edge cases. An interval anchored to an event whose year is also released can narrow the date. Long intervals for the very old can reveal an age over 89. The 'no actual knowledge' condition still applies. The same claim recurs at 527-529, 545-547, and the cheat sheet at 572.  
*Why it matters:* A student will quote this to a privacy office. A compliance claim without a source is the kind of statement house rule 14 sends to a second reader.  
*Fix:* Cite the HHS guidance section if it supports the claim. Otherwise, write 'which most privacy offices accept under Safe Harbor, provided no released year or interval pins down a date or an age over 89; confirm with yours'.


### `part-2.qmd`

**R1-044** (major) `analysis/report/part-2.qmd:12`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* B-tool1-20.  
*Quote:* It is optional. Later chapters give the few commands they need in full, and a reader who has used a terminal can skip it.  
*Problem:* The shell chapter is optional (here and at preface.qmd:250-251, 'optional for everyone'), yet the core chapters that follow need shell fluency beyond 'a few commands'. 05 asks for `printf` with escapes, appending with `>>`, and `mkdir` (237-245, 686). 05b exercise 2 defines a bash function with mixed single and double quoting (599-604) and 'Rscript' runs (588). 05b exercise 5 asks for a bare repository and two clones. 04 cumulative 5 is a shell script. The recorded reader has 'no terminal habit'. The preface's phrase 'for readers new to the terminal' describes exactly the readers who need it.  
*Why it matters:* A core-path student who skips 04b, as permitted, meets the 05b exercises without the concepts of redirection, quoting, and working directory, which 04b teaches.  
*Fix:* Put 04b in the core path for readers without terminal experience, for example by replacing 'optional for everyone' at preface.qmd:250 with 'required for readers new to the terminal; others may skip it', and fold it into week 2. Or keep it optional, list in part-2 the five shell ideas the later chapters assume (working directory, paths, redirection `>` and `>>`, quoting, running a script), and point each to its 04b section.


### `04b-shell.qmd`

**R1-045** (blocking) `analysis/report/04b-shell.qmd:74`  
*Viewpoint:* student. *Evidence:* inspected (grep of preface.qmd, 00-intro.qmd, conventions.qmd for 'clone', 'download', 'raw_data', 'HF-HOME': no instructions; the repository URL appears only in copyright.qmd:26, colophon.qmd:25, and 00-intro.qmd:281 as an issue tracker). *Prior:* new. *Source:* B-tool1-01. Lead: Confirmed by the lead: in every file before 04b in book order, the only GitHub link is the issue tracker at 00-intro.qmd:281; no page gives the repository URL or a clone or download step.  
*Quote:* The HF-HOME files in `analysis/data/raw_data/hfhome/` of the book's repository, whose `README.md` is the codebook.  
*Problem:* The shell chapter's commands and the 02b exercise 1 (02b:297) need the HF-HOME files and a working directory of `analysis/report/` inside a copy of the book's repository. No chapter before this point gives the URL or says how to get the copy. Cloning is taught two chapters later, in 05-git-solo. A student with no Git cannot start the chapter. A self-study reader with the PDF does not know the repository exists.  
*Why it matters:* This is the first hands-on chapter for the reader the book targets (no terminal habit). If the student cannot reproduce the opening, the chapter's lesson becomes text to read rather than something they do.  
*Fix:* Add a 'Get the book's files' box to 04-workstation, or to the 04b chapter card, with the repository URL and two routes: 'Code > Download ZIP' on GitHub (no Git needed), and `git clone https://github.com/rgt47/practicum.git` for readers who have Git. Say where to unzip it, and say that every 04b command runs from `practicum/analysis/report/`. Repeat the one-line pointer in 02b exercise 1.

**R1-046** (major) `analysis/report/04b-shell.qmd:131`  
*Viewpoint:* student. *Evidence:* inferred (zsh disables the INTERACTIVE_COMMENTS option by default in interactive shells, and parentheses and `?` are glob syntax; not run, per the no-execution rule). *Prior:* new. *Source:* B-tool1-08.  
*Quote:* macOS ships `zsh`, which differs only in details that do not matter here.  
*Problem:* The first commands the reader types (137-144) carry trailing comments such as `# print working directory (where am I?)`. Pasted into a default macOS Terminal (zsh), `#` is not a comment, and the parenthesized `?` triggers a glob or parse error. The same pattern recurs at 325-328 and in the Git chapters (05:143-154, 05b:146-149, 05b:466). The claim that the shells differ 'only in details that do not matter here' fails on the student's first command.  
*Why it matters:* macOS is a primary student platform. An error on `pwd` in the first minute teaches the novice that the shell is hostile, which defeats the purpose of an optional on-ramp chapter.  
*Fix:* Either put comments on their own lines above the commands throughout these chapters, or add one sentence after line 132: 'In zsh, run `setopt interactivecomments` once (or add it to `~/.zshrc`) so that the `# comments` in this book's commands are ignored when you paste them.' Also add the line to the minimal `~/.zshrc` at 04:734-759.

**R1-047** (minor) `analysis/report/04b-shell.qmd:300`  
*Viewpoint:* student. *Evidence:* inferred (Git for Windows' default PATH option exposes `Git\cmd`, not the `bash.exe` in `Git\bin`; if WSL is installed, `C:\Windows\System32\bash.exe` is found instead and runs Linux bash; not tested). *Prior:* new. *Source:* B-tool1-09.  
*Quote:* shell_rows <- system2("bash", c("-c", shQuote(  
*Problem:* The first Verification, which the chapter asks the reader to run 'on every count you take at the shell' (289-290), calls `bash` from R. In RStudio on native Windows, this fails with 'not found' or silently runs WSL's bash with different path semantics. The chapter's card offers Git Bash as a supported Windows route (72-73), so this R step should work there too.  
*Why it matters:* The student cannot complete the verification habit the chapter is built on, and the error does not point to the cause.  
*Fix:* Add a note under the chunk: 'On Windows, run the shell count in Git Bash and type the number into `shell_rows`, or set `Sys.setenv(PATH = paste("C:/Program Files/Git/bin", Sys.getenv("PATH"), sep = ";"))` first.' Alternatively, compute the line count in R (`length(readLines(crf_path)) - 1`) and keep the shell for the shell.

**R1-048** (minor) `analysis/report/04b-shell.qmd:832`  
*Viewpoint:* student. *Evidence:* unverified (whether current macOS ships `md5sum`; `md5 -r` output spacing from knowledge). *Prior:* new (open item in docs/voice-pass-concerns.md, about line 148). *Source:* B-tool1-10.  
*Quote:* macOS, `md5 -r` prints the same format), check it with  
*Problem:* `md5 -r` prints one space between hash and name, whereas `md5sum` prints two, so the format is not the same. A macOS system without `md5sum` also lacks `md5sum -c`, and the exercise gives no fallback for the check step.  
*Why it matters:* The exercise cannot be completed as written on some student Macs, and the claim of identical output is checkable and wrong.  
*Fix:* Use `shasum -a 256 *.csv > ../hfhome.sha256` and `shasum -a 256 -c ../hfhome.sha256`, which exist on macOS, Linux (with Perl), and Git Bash, and match the hash in R with `digest::digest(crf_path, algo = 'sha256', file = TRUE)`. SHA-256 is also the better habit for evidence.


### `04-workstation.qmd`

**R1-049** (major) `analysis/report/04-workstation.qmd:51`  
*Viewpoint:* student. *Evidence:* verified (cran.r-project.org/bin/windows/base/rw-FAQ.html, accessed 2026-11-26: without admin, R installs 'in your own file area'; positron.posit.co/download.html, accessed 2026-11-26: Windows 'user level install' offered); admin requirements of WSL, rig, Homebrew, Rtools, and RStudio are unverified. *Prior:* new. *Source:* B-tool1-03.  
*Quote:* A terminal, and permission to install software on your machine.  
*Problem:* The chapter assumes admin rights, and every route it gives needs them: `wsl --install` 'in an administrator PowerShell' (247), Homebrew and `rig` on macOS, and `xcode-select`. A university-managed laptop usually blocks all of these, and WSL 2 also needs hardware virtualization, which managed machines often disable. The book gives no fallback anywhere (grep of 04, 04b, H-tooling, and G-instructor-guide for 'admin', 'managed', 'Posit Cloud', 'Codespaces': nothing beyond line 247). Routes that work without admin do exist. R for Windows installs per user (verified). Positron ships a user-level Windows installer (verified). VS Code's default installer is per user, and Git for Windows can install per user (both unverified).  
*Why it matters:* The stated reader includes students on institution-owned machines, and the review prompt names this case. A student who stalls at installation in week 2 of the core path loses the toolkit quarter.  
*Fix:* Add a callout 'No admin rights?' after the tabset at line 285. Windows: R per user (the installer offers it automatically, or use `/CURRENTUSER`); Positron or VS Code user installers; Git for Windows installed to the user profile (or PortableGit); Quarto from its zip archive; no WSL. macOS: the CRAN `.pkg` needs admin, so ask IT for R, Git (Xcode command-line tools), and Quarto, or use the fallback. Fallback: a browser environment (Posit Cloud, GitHub Codespaces with the rocker devcontainer, or the department's RStudio Server). Add a sentence telling instructors to circulate an IT request a week before week 2. Mark every route with an 'As of' date, per house rule 9.

**R1-050** (minor) `analysis/report/04-workstation.qmd:142`  
*Viewpoint:* referee. *Evidence:* unverified. *Prior:* new. *Source:* B-tool1-25.  
*Quote:* RStudio remains the dominant choice in academic biostatistics, and VS Code the fastest-growing alternative.  
*Problem:* The sentence makes two comparative market claims with no source. 'Fastest-growing' arguably applies to Positron rather than VS Code, now that Positron has stable releases (141). This is the kind of claim that ages within a year.  
*Why it matters:* Unsourced currency claims in the IDE choice are what readers check first and date the book.  
*Fix:* Delete the second sentence of the footnote, or replace it with a sourced, dated statement (for example a survey or download statistics with 'As of 2026-11').

**R1-051** (minor) `analysis/report/04-workstation.qmd:199`  
*Viewpoint:* student. *Evidence:* verified (formulae.brew.sh/cask/r-app, accessed 2026-11-26: token `r-app`, 'Former tokens: r'). *Prior:* new. *Source:* B-tool1-06.  
*Quote:* brew install --cask r  
*Problem:* The Homebrew cask for the CRAN R build is now `r-app`; `r` is a former token. Homebrew may still resolve the old name through its rename table (unverified), but the cask's documentation page lists only `r-app`. In the same tab, `brew install r` (line 170, in the Check) installs the source-built formula, a different product. Students already confuse the two.  
*Why it matters:* A stale command in the first install step costs the reader's trust early, and the cask and formula distinction is exactly the two-routes problem the chapter warns about.  
*Fix:* Change to `brew install --cask r-app`, and add: '(not `brew install r`, which builds a different R from source)'.

**R1-052** (major) `analysis/report/04-workstation.qmd:226`  
*Viewpoint:* student. *Evidence:* inspected (find for .gitattributes in the repository returned none; git ls-files lists eight HF-HOME CSVs); the effect of core.autocrlf=true on LF files at checkout is inferred from Git's documented behavior, not tested on Windows. *Prior:* new. *Source:* B-tool1-02.  
*Quote:* The default (check out Windows-style, commit Unix-style) is right.  
*Problem:* Git for Windows' default sets `core.autocrlf=true`, which rewrites LF files to CRLF on checkout. The book's repository has no `.gitattributes`. A Windows student who clones it therefore gets CRLF in `visits.csv`, `labs.csv`, and the other CSVs. The chapter's claims then become false on that student's machine: 'Of the HF-HOME files, only the CRF export carries either' (04b:385-386), 'only the CRF export carries a BOM or carriage returns' (04b:736-737), and the checksum asked for in cumulative exercise 6 (04b:833-834). The same default would silently 'repair' a raw CRLF export in a student's own project, which contradicts Habit 2. The `.gitattributes` example in 05b:556-559 covers `*.rds` and `*.qmd` but not data files.  
*Why it matters:* The shell chapter teaches 'look at the bytes before you trust a count'. On the most common student platform, the bytes differ from what the book prints, and nothing explains why. A data manager would also object to a version-control tool that rewrites raw data.  
*Fix:* (1) Add to the book's repository a `.gitattributes` containing `analysis/data/raw_data/** -text` (or `binary`) and `* text=auto`. (2) In 05b, after line 559, add `data/raw/** -text` with one sentence: 'Raw data are evidence; Git must never rewrite their bytes.' (3) Change 04:226-228 to: 'The default (check out Windows-style, commit Unix-style) is acceptable for code, but it rewrites line endings. Every repository in this book declares its raw-data files `-text` in `.gitattributes`, so Git leaves their bytes alone (@sec-git-teams).'

**R1-053** (major) `analysis/report/04-workstation.qmd:231`  
*Viewpoint:* student. *Evidence:* verified (https://cran.r-project.org/bin/windows/Rtools/ and https://cran.r-project.org/bin/windows/Rtools/rtools45/rtools.html, accessed 2026-11-26; https://cran.r-project.org/src/base/R-4/, accessed 2026-11-26). *Prior:* new. *Source:* K-web-06. Also reported as B-tool1-05.  
*Quote:* Install **Rtools** as well. Its version must match R's minor version (Rtools44 for R 4.4)  
*Problem:* The current R release is 4.6.2 (29 October 2026). CRAN's Rtools index lists no Rtools46; the Rtools45 page states that 'Rtools45 is currently used for R 4.5 and later, including the development version of R, to become R 4.7.0.' The rule 'must match R's minor version' is false for the R a Windows student will install today, and the example (Rtools44 for R 4.4) is two minor versions old.  
*Why it matters:* A Windows novice following the rule will search for 'Rtools46', fail to find it, and stall at the first setup step.  
*Fix:* 'Install **Rtools** as well, choosing the version that CRAN's Rtools page lists for your R version (as of November 2026, Rtools45 serves R 4.5 and 4.6). It is needed whenever a package has to be compiled from source.'

**R1-054** (major) `analysis/report/04-workstation.qmd:298`  
*Viewpoint:* student. *Evidence:* inferred (Git errors with 'cannot run code' when the command is not on the PATH; not run). *Prior:* new. *Source:* B-tool1-11.  
*Quote:* git config --global core.editor "code --wait"  
*Problem:* The chapter recommends RStudio first (134), but the Git setup block configures VS Code as Git's editor. On a machine without VS Code, or a Mac where the `code` shell command was never installed from VS Code's command palette, every editor-opening Git command fails. That includes `git commit` without `-m` (05b:482, 05b:924) and `git merge` without `--no-edit`. The minimal `.zshrc` at line 751 then sets `EDITOR='code'` without `--wait`, which hands Git an empty message and aborts the commit.  
*Why it matters:* The conflict-resolution steps in 05b are where students first meet Git's editor. A failure there looks like a merge failure.  
*Fix:* Replace with `git config --global core.editor "nano"   # or "code --wait" if VS Code is installed`. Under Windows, note that the Git for Windows installer asks for the editor and that Notepad is acceptable. At line 751, use `export EDITOR='nano'` or `'code --wait'`.

**R1-055** (minor) `analysis/report/04-workstation.qmd:484`  
*Viewpoint:* referee. *Evidence:* verified (stat.ethz.ch/R-manual/R-devel/library/base/html/Startup.html, accessed 2026-11-26: '.Rprofile' is searched for in the current directory or in the user's home directory, in that order; only the first found is used). *Prior:* new. *Source:* B-tool1-12.  
*Quote:* Anything in a user-level `.Rprofile` runs at the start of every session and changes its behavior.  
*Problem:* R runs one user profile, not both. If the working directory has a `.Rprofile` (every `renv` project does), `~/.Rprofile` does not run unless the project file sources it. The chapter's claim, and the advice at 526-528, imply that both run. The `~/.Rprofile` example at 495-513 (repos, `require(devtools)`) therefore silently stops applying inside every `renv` project.  
*Why it matters:* A student debugging 'my options work outside the project but not inside' will be misled. This is exactly the 'different in the IDE than in the terminal' diagnosis the LLM prompt at 603-628 targets.  
*Fix:* Replace with: 'R runs one user-level startup file: `.Rprofile` in the working directory if there is one, otherwise `~/.Rprofile`. Whatever it contains changes every session it runs in. A project `.Rprofile` (which `renv` creates) therefore replaces your personal one inside that project.'

**R1-056** (minor) `analysis/report/04-workstation.qmd:599`  
*Viewpoint:* student. *Evidence:* inferred (WSL and headless Linux typically run no Secret Service daemon; keyring then errors or needs a file backend; not tested). *Prior:* new. *Source:* B-tool1-30.  
*Quote:* the Linux Secret Service  
*Problem:* The chapter recommends WSL as a first-class Windows route (242-263), then recommends `keyring`'s OS store as the better place for secrets, without noting that the store is usually absent under WSL and on servers.  
*Why it matters:* A WSL student following the recommended route gets an error on the security step and may fall back to a plain-text token in a script.  
*Fix:* Add: 'Under WSL or on a server without a desktop, the Secret Service is usually absent; use `~/.Renviron` with `chmod 600`, or `keyring`'s encrypted file backend.'

**R1-057** (major) `analysis/report/04-workstation.qmd:670`  
*Viewpoint:* student. *Evidence:* verified (cran.r-project.org/bin/windows/base/rw-FAQ.html, accessed 2026-11-26: 'The R installer does not put Rcmd.exe (nor any other R executable) on your PATH'). *Prior:* new. *Source:* B-tool1-04.  
*Quote:* Prints R 4.4 or later, the version you meant to install  
*Problem:* On Windows, the first route the chapter offers (the CRAN installer, line 229) leaves R off the `PATH`. `R --version` then fails in Git Bash with 'command not found', and so do `Rscript` in the check-machine script (930), 05b's `Rscript R/cohort.R` (588, 967), and the `git bisect run Rscript ...` solution (848). In PowerShell, the Windows default terminal, `R` resolves to the built-in alias `r` (Invoke-History) because PowerShell is case-insensitive (inferred). At line 698, `where R` is an alias for Where-Object in PowerShell. The chapter does not mention any of this.  
*Why it matters:* The readiness checklist is the gate the rest of the book points back to (line 666). It fails at its first row for most native-Windows students, and the student cannot tell whether R or the instructions are at fault.  
*Fix:* In the Windows tab, after step 2, add: 'The CRAN installer does not add R to the PATH. Add `C:\Program Files\R\R-x.y.z\bin` (or your user-area equivalent) to the user PATH, or install with `rig`, which manages this for you. In PowerShell, type `R.exe`, not `R`, because `r` is a built-in alias; this book's shell commands assume Git Bash.' At line 698, write `where.exe R`.

**R1-058** (major) `analysis/report/04-workstation.qmd:677`  
*Viewpoint:* student. *Evidence:* inferred (REFACTOR-PLAN.md lines 146 to 148 and 2522 to 2530 record that `renv.lock` has never been restored and that the build runs against the global library; grep of renv.lock finds `targets`, `gtsummary`, and `mmrm` now present, but restore success is unknown). *Prior:* new. *Source:* B-tool1-13.  
*Quote:* The book's own repository will do,  
*Problem:* The last readiness check is `renv::status()` reporting no issues. In a fresh copy of the book's repository, it reports every locked package as not installed until `renv::restore()` runs. That restore covers the whole book's dependency set, has never been verified to succeed, and needs compilers on Linux and possibly Rtools on Windows. The student also has no way to get the repository at this point (B-tool1-01). The alternative given, the practice repository of 05, comes a chapter later and contains no `renv`.  
*Why it matters:* A student following the checklist in week 2 either fails the gate or spends hours on a large restore unrelated to their readiness.  
*Fix:* Make the fourth check self-contained: 'In a new empty folder, run `Rscript -e "renv::init(bare = TRUE); renv::status()"`; it should report no issues.' Alternatively, ship a two-package `checklist/` project with its own lockfile. Delete 'The book's own repository will do'.

**R1-059** (minor) `analysis/report/04-workstation.qmd:853`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (the font mismatch is an open item in docs/voice-pass-concerns.md, about line 205; Part 6 recorded the cask name at 04:497). *Source:* B-tool1-26.  
*Quote:* brew install --cask font-jetbrains-mono rstudio quarto  
*Problem:* The fresh-laptop script contradicts the chapter in three ways. It installs `font-jetbrains-mono` where the Fonts section recommends the Nerd Font variant (788) that `starship` needs. It runs `brew install git` (852) after the Homebrew installer has already installed the Xcode command-line tools and their Git, giving two Gits, against the one-route rule (118-120). It has no `set -euo pipefail`, which 04b calls 'the most valuable line in any script' (701-702).  
*Why it matters:* The script is the chapter's capstone artifact, and students copy it verbatim.  
*Fix:* Use `font-jetbrains-mono-nerd-font`, drop `git` from the `brew install` line (or say why Homebrew's Git is preferred and remove the other), and add `set -euo pipefail` after the shebang.


### `05-git-solo.qmd`

**R1-060** (minor) `analysis/report/05-git-solo.qmd:205`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new (related to REFACTOR-PLAN Part 6, 18:113-120: 'Conditional HC1 is a pretest procedure; pre-specify HC3'). *Source:* B-tool1-15.  
*Quote:* Switch to HC1 sandwich standard errors: residual plots show heteroscedasticity  
*Problem:* The book's model of a good commit message records a data-driven change of the inferential method after looking at residuals. That is the pretest procedure the plan's expert review asked 18 to remove, and it contradicts Habit 5 (pre-specify, then tag).  
*Why it matters:* The table is meant to show 'why' messages. Its first example teaches a reason a pharma referee would reject.  
*Fix:* Use 'Use HC3 sandwich standard errors, as pre-specified in SAP section 9.1'. Or keep a data-driven example that is legitimate, such as 'Recode site E dates: export bug confirmed by data manager'.

**R1-061** (major) `analysis/report/05-git-solo.qmd:465`  
*Viewpoint:* student. *Evidence:* inspected (grep for `\bgh\b` and 'cli.github' in 04-workstation.qmd: no match; 05-git-solo.qmd uses `gh` at 458, 477, 482, 494, 502, 586, 733, 839). *Prior:* new. *Source:* B-tool1-07.  
*Quote:* The first line creates a private repository with the GitHub command-line tool `gh` and registers it as the remote `origin`.  
*Problem:* `gh` is never installed. 04-workstation's essentials table (106) lists 'Git, with a GitHub account', but no step installs `gh` or creates the account, and 05 never says to run `gh auth login` before `gh repo create`. 05b's card (75) assumes both.  
*Why it matters:* Exercise 3 fails with 'command not found' for every student who followed 04 exactly. The chapter's authentication table then reads as a list of alternatives with no starting point.  
*Fix:* Add to each tab of 04's install section: macOS `brew install gh`; Windows `winget install --id GitHub.cli` or the installer from cli.github.com; Ubuntu the apt repository from cli.github.com. Add step 0, 'create a GitHub account (students: apply for GitHub Education, which includes Pro)'. In 05, before line 457, add: 'Once per machine, run `gh auth login` and accept the defaults (HTTPS, authenticate Git with your GitHub credentials).'

**R1-062** (minor) `analysis/report/05-git-solo.qmd:477`  
*Viewpoint:* student. *Evidence:* inferred (gh's login flow issues an OAuth token, not a fine-grained personal access token; not checked against current gh documentation). *Prior:* new. *Source:* B-tool1-29.  
*Quote:* or let `gh auth login` create and store one  
*Problem:* The PAT row conflates two things. `gh auth login` stores an OAuth token for `gh` and can configure Git to use it; it does not create the fine-grained, expiring PAT described in the same cell. Neither row says where Git keeps a manually created PAT, which requires a credential helper (Git Credential Manager on Windows, the macOS keychain helper, or `gitcreds` from R). Without one, Git asks for the token at every push. The table also omits that some campus networks block port 22, for which GitHub offers SSH over port 443.  
*Why it matters:* Authentication is the step where students most often stall when working alone.  
*Fix:* Split the row: 'Easiest: `gh auth login` (stores a token and sets up Git for you).' 'Manual PAT: create a fine-grained token, then store it with `gitcreds::gitcreds_set()` or your OS credential manager.' Add one line under the table: 'If SSH times out on a campus network, use HTTPS or GitHub's SSH-over-443 host.'

**R1-063** (major) `analysis/report/05-git-solo.qmd:743`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* B-tool1-14.  
*Quote:* MNAR sensitivity by IPW  
*Problem:* Inverse probability weighting models the probability of being observed given observed variables, so it is valid under missing at random (MAR). It is not a missing-not-at-random sensitivity analysis. The prose repeats the pairing at 763-764 ('the sensitivity work, an inverse probability weighting (IPW) analysis') under a branch named `sensitivity-mnar`. 05b:282 gets it right ('delta-adjustment sensitivity under MNAR'), and 17-missing teaches delta adjustment and tipping points as the MNAR tools.  
*Why it matters:* A pharma referee reads this as the book not knowing its own missing-data chapter. A student copies the commit message and the misconception.  
*Fix:* Change the commit message to `"MNAR sensitivity by delta adjustment (tipping point)"`, and change 763-764 to 'the sensitivity work, a delta-adjusted multiple imputation under MNAR (@sec-missing)'. If an IPW example is wanted, label it as an MAR analysis on a separate branch.

**R1-064** (minor) `analysis/report/05-git-solo.qmd:749`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* B-tool1-27.  
*Quote:* Submitted to JBS 2026-06-15  
*Problem:* 'JBS' is never expanded. Line 529 names a 'Journal of Biostatistics'. To a biostatistician, JBS means the *Journal of Biopharmaceutical Statistics*, and the field's flagship is titled *Biostatistics*. The example invites confusion, and it breaks the house rule that every acronym is expanded at first use.  
*Why it matters:* The example is minor, but readers in this audience will notice it.  
*Fix:* Use *Biostatistics* at 529 and tags `v1.0-biostat-submission` with 'Submitted to Biostatistics 2026-06-15', or name a clearly generic 'the journal'.

**R1-065** (major) `analysis/report/05-git-solo.qmd:797`  
*Viewpoint:* PI. *Evidence:* inspected (grep for 'PHI', 'protected health', 'DUA', 'data use' in 05-git-solo.qmd: no match). *Prior:* new. *Source:* B-tool1-16.  
*Quote:* a push to a private remote at the end of each day.  
*Problem:* Habit 3 tells the analyst to push to a private GitHub remote daily. The worked example's `.gitignore` (730-731) excludes outputs and `.Renviron` but not data. The Pitfall at 164-167 mentions 'a data extract you are not licensed to redistribute' only in passing. A private repository on github.com is not an approved location for PHI or DUA-restricted data at most institutions. 02b establishes this (obligations survive, 442-454), but 05 never connects the two, and 'A private repository costs nothing' (469-470) reads as a security claim.  
*Why it matters:* For a biostatistics student, the most damaging Git mistake is not a lost commit. It is a clinical extract pushed to a third-party host. A skeptical PI will object to Git on exactly this ground, and the chapter gives the student no answer.  
*Fix:* Add a Pitfall after line 470: 'Private is not approved. Do not push data covered by HIPAA, a DUA, or an IRB protocol to github.com unless your institution has approved it for that data (many provide GitHub Enterprise or GitLab instances that are). Keep `data/raw/` in `.gitignore` and record where the data live in the README (@sec-deident-obligations).' Add `'data/raw/'` to the `.gitignore` at 730-731.


### `05b-git-teams.qmd`

**R1-066** (minor) `analysis/report/05b-git-teams.qmd:335`  
*Viewpoint:* student. *Evidence:* verified for plans (docs.github.com/en/get-started/learning-about-github/githubs-plans, accessed 2026-11-26: protected branches in private repositories are a Pro feature); the claim that a status check must have run before it can be required is unverified (the protected-branches page, accessed 2026-11-26, does not settle it). *Prior:* new. *Source:* B-tool1-17.  
*Quote:* protect `main`: require a pull request, require a status check, forbid force pushes, and apply the rule to administrators.  
*Problem:* The student has no CI workflow until @sec-ci (20-testing, core week 9). With no check ever reported in the repository, there is plausibly nothing to select as a required status check, so the exercise cannot be completed in week 3 as written. The plan caveat at 322-324 is correct, but the chapter does not say that students can get Pro free through GitHub Education, which removes the need for a public repository.  
*Why it matters:* An exercise that cannot be completed in sequence teaches the student that the instructions are unreliable. Pushing the student toward a public repository for an exercise conflicts with B-tool1-16.  
*Fix:* Split the exercise: now, require a pull request and forbid force pushes; in @sec-ci, return and add the required check (add a cross-reference there). Add to 322-324: 'Students can obtain GitHub Pro without charge through GitHub Education, which enforces rules on private repositories.'

**R1-067** (minor) `analysis/report/05b-git-teams.qmd:360`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (listed as open in docs/voice-pass-concerns.md, about line 208). *Source:* B-tool1-18.  
*Quote:* a CI run against the proposed state rather than the merged one  
*Problem:* Line 248 says CI 'runs against the proposed merge', which is correct for GitHub's `pull_request` event (it tests the merge commit). Line 360 says the opposite. The quiz answer at 1091-1092 was reworded to 'rather than after the fact', but the Check answer was not.  
*Why it matters:* What CI tests determines whether a green check covers the semantic-conflict case the chapter is built around.  
*Fix:* Replace with 'a CI run on the result of merging the proposal into `main`, before the merge happens'.

**R1-068** (minor) `analysis/report/05b-git-teams.qmd:497`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* fix for Finding 18 incomplete. *Source:* B-tool1-28.  
*Quote:* A conflict in `renv.lock` looks like a JSON (JavaScript Object Notation) merge failure, but it is a real dependency disagreement.  
*Problem:* Finding 18 recorded that 05b depends on later chapters, including `renv.lock` conflicts before `renv` is introduced. Part 5.2 planned 'renv conflicts deferred'. The current text still teaches `renv::restore()` and `renv::snapshot()` here (499-502, 'explains the three verbs' points forward), plus `git checkout origin/main -- renv.lock` (515) and the `_freeze/` tradeoff (544-551, Quarto comes in core week 8). It also requires the @sec-ci workflow (302-303, 317).  
*Why it matters:* For a week-3 core reader, these paragraphs are unexplained jargon in a chapter that is otherwise self-contained.  
*Fix:* Cut 497-502 to one sentence ('Lockfiles and caches conflict too; @sec-renv and @sec-quarto show how to resolve them by regenerating'), and move the `renv.lock` procedure to 08-renv, where the reader knows the verbs. Keep the `--theirs` Pitfall with a neutral example file.


### `08-renv.qmd`

**R1-069** (minor) `analysis/report/08-renv.qmd:131`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-27.  
*Quote:* #> [1] "/path/to/project/renv/library/macos/R-4.4/x86_64"  
*Problem:* The macOS example shows an Intel path, and 04-workstation (about line 434) shows `aarch64-apple-darwin20`; current renv paths include the full platform triplet. Logged open in docs/voice-pass-concerns.md:202 to 204.  
*Why it matters:* Minor, but a student comparing their output will see a different path and wonder whether something is wrong.  
*Fix:* Use `renv/library/macos/R-4.6/aarch64-apple-darwin20` (or a placeholder `<platform>`) consistently in 04 and 08.

**R1-070** (minor) `analysis/report/08-renv.qmd:563`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-26.  
*Quote:* saveRDS(results, "before-upgrade.rds")  
*Problem:* The week-8 upgrade sequence installs a new `dplyr` into a session in which the old one is loaded, then compares with `results` without showing that R was restarted and the analysis re-run to recreate `results`. As written, `all.equal()` compares the old object with itself, or uses a mix of package versions.  
*Why it matters:* This is the chapter's demonstration of the habit 'compare before you snapshot'; done as shown it always reports equality.  
*Fix:* Insert after `install.packages('dplyr')`: '# restart R, then re-run the analysis to recreate results', and rename to `results_new` before `all.equal(readRDS('before-upgrade.rds'), results_new)`.

**R1-071** (minor) `analysis/report/08-renv.qmd:579`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-25.  
*Quote:* -m "Submitted to journal; renv.lock pins R 4.4.0, dplyr 1.1.4"  
*Problem:* The chapter repeatedly and correctly says the lockfile records R but does not pin or install it (lines 281, 375 to 377, 671 to 672). The tag message model says the lockfile 'pins R 4.4.0'.  
*Why it matters:* Students copy commit and tag messages verbatim; this one teaches the misconception the chapter works to remove.  
*Fix:* `-m 'Submitted to journal; renv.lock records R 4.4.0 and dplyr 1.1.4'`.


### `09-docker.qmd`

**R1-072** (minor) `analysis/report/09-docker.qmd:10`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-13.  
*Quote:* `renv` could not have caught it, because no package changed.  
*Problem:* `renv.lock` records the R version, and `renv::restore()` reports a mismatch with the running R (the chapter says so at line 391, and 08-renv.qmd:375 to 377 too). A lockfile would have flagged R 3.5 versus 3.6; what renv could not do is install the matching R. The story is also presented as fact without a source or an 'illustrative' label.  
*Why it matters:* The overstatement understates what the previous chapter's tool does and blurs the precise division of labor the book wants students to learn.  
*Fix:* '`renv` would have recorded the difference, since the lockfile notes the R version, but it could not have fixed it, because no package changed.' Label the anecdote as a composite or cite it.

**R1-073** (major) `analysis/report/09-docker.qmd:50`  
*Viewpoint:* student. *Evidence:* verified (https://docs.docker.com/subscription/desktop-license/, accessed 2026-11-26: free for small businesses under 250 employees and $10 million revenue, personal use, education, and non-commercial open source; paid for larger organizations and government entities). *Prior:* new. *Source:* C-tool2-09. Also reported as K-web-10.  
*Quote:* **You'll need.** @sec-renv for the lockfile, and Docker Desktop (or Docker Engine on Linux) installed.  
*Problem:* Docker is a core-path week 4 chapter, but neither this chapter nor 04-workstation (grep finds three passing mentions) tells the reader how to install it. Missing: the Windows requirements (WSL 2 backend, virtualization enabled in firmware), the fact that installation needs administrator rights a university-managed laptop may not grant, and the license terms that make Docker Desktop a paid product for an entry-level engineer at a large company or a government employee (for example at a federal health agency). No fallback is offered (Docker Engine in WSL, Podman, a departmental server or a cloud workspace, or the Apptainer path that 06-cloud teaches but is not in the core).  
*Why it matters:* A student who cannot install Docker in week 4 cannot do Exercises 3 to 5 here, Exercise 9 in 10-zzcollab, or the fresh-clone check that 10 calls 'the test'. The data science engineer reader is the one most likely to hit the license constraint.  
*Fix:* Add an 'Installing Docker' subsection with a three-row table (macOS, Windows with WSL 2, Linux), a sentence on admin rights ('If you cannot install software, ask IT for Docker or use <course server/cloud workspace>'), a dated note on Docker Desktop licensing pointing to the vendor page, and a one-line pointer to Podman as a drop-in CLI and to Apptainer in @sec-cloud-hpc.

**R1-074** (major) `analysis/report/09-docker.qmd:178`  
*Viewpoint:* student. *Evidence:* verified (https://rocker-project.org/images/versioned/r-ver.html, accessed 2026-11-26: 'The only platforms available are linux/amd64 and linux/arm64'; arm64 'experimental and only available for rocker/r-ver 4.1.0 or later'). *Prior:* new. *Source:* C-tool2-10.  
*Quote:* Every command in this chapter carries the flag, which costs nothing on an Intel machine.  
*Problem:* The chapter tells every Apple Silicon user to add `--platform linux/amd64` to every pull, run, and build, and justifies it by 'Many R images ... target x86_64 only'. `rocker/r-ver`, the chapter's recommended base, publishes arm64 images, and the canonical Dockerfile already handles arm64 through `dpkg --print-architecture`. The flag is free on Intel but forces QEMU or Rosetta emulation on Apple Silicon, which makes package compilation in the restore layer several times slower and makes RStudio Server under emulation slow. The trade-off is not stated.  
*Why it matters:* Apple Silicon is the most common laptop among the stated readers. The first `docker build` they run will be slow under emulation, and they will not know why or that a choice exists.  
*Fix:* Replace lines 174 to 179 with: 'On an Apple Silicon Mac, Docker builds arm64 images by default. That is fine for local work on `rocker/r-ver`. Add `--platform linux/amd64` when the image must run on an x86_64 server or when the base image is amd64-only; expect builds under emulation to be several times slower. For an image you will share, build both with `docker buildx` (@sec-docker-failures).' Drop the flag from commands that are only local.

**R1-075** (major) `analysis/report/09-docker.qmd:331`  
*Viewpoint:* student. *Evidence:* inspected (renv.lock line 3 records R 4.6.1; 09-docker.qmd:341 and 10-zzcollab.qmd:796 hard-code `FROM rocker/r-ver:4.4.0`; 09-docker.qmd:391 to 392 quotes the resulting mismatch message). *Prior:* new. *Source:* C-tool2-11.  
*Quote:* This is the book's one canonical Dockerfile, and @sec-renv and @sec-rrtools use it unchanged.  
*Problem:* The canonical Dockerfile hard-codes R 4.4.0 (April 2024) and Quarto 1.6.40, and the chapter instructs readers to copy it. The book's own lockfile records R 4.6.1, so the canonical file applied to the book itself produces exactly the mismatch that the Pitfall at line 387 warns about (the Pitfall even quotes 'lockfile was generated with R 4.6.1'). A student installing R in late 2026 will also have R 4.5 or later. Nothing in the file marks the version as a value to replace. Separately (inferred), a lockfile whose repository is `cloud.r-project.org`, as the book's is, makes `renv::restore()` on Linux compile every package from source, because CRAN serves no Linux binaries; the P3M advice in 08-renv.qmd:406 to 418 is not carried into the canonical file.  
*Why it matters:* The book's one Dockerfile models the error it teaches against, and a novice copying it verbatim will not read the Pitfall as applying to their file. Source compilation also turns a first build into a long wait with system-library failures (09's own failure table).  
*Fix:* Rewrite the first lines as `ARG R_VERSION=4.6.1` and `FROM rocker/r-ver:${R_VERSION}`, with a comment 'set to renv::lockfile_read('renv.lock')$R$Version', and move the Quarto version into the 'As of' box (house rule 9). Add one line before the restore that points renv at a dated P3M snapshot with Linux binaries, or tell the reader to snapshot against P3M as 08 describes.

**R1-076** (major) `analysis/report/09-docker.qmd:836`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-12.  
*Quote:* by the hash of its own inputs. Two builds from the same Nix expression on two machines produce bit-identical results.  
*Problem:* Nix guarantees that the same declared inputs are used; it does not guarantee bit-identical outputs. Bit-for-bit reproducibility depends on the build itself being deterministic, which the reproducible-builds effort shows is not universal in nixpkgs. The paragraph also calls the store 'content-addressed' (line 835) while describing input addressing ('keyed by the hash of its own inputs'); default Nix store paths are input-addressed. The Check answer (line 910) repeats 'content-addressed pin'.  
*Why it matters:* The aside's honest comparison rests on an overstated guarantee, and a referee who knows Nix will discount the rest of the comparison.  
*Fix:* 'Its store paths are derived from a hash of every declared input, so two machines building the same Nix expression use exactly the same inputs; most, though not all, packages then build to identical bytes.' Replace 'content-addressed' with 'input-addressed' at lines 835, 881, and 910.

**R1-077** (minor) `analysis/report/09-docker.qmd:884`  
*Viewpoint:* student. *Evidence:* inspected (grep: Apptainer appears in 06-cloud.qmd, F-glossary.qmd, 01-why.qmd, and in the 10-zzcollab pillar table, never in 09-docker.qmd). *Prior:* new. *Source:* C-tool2-14.  
*Quote:* The clusters of @sec-cloud-hpc are exactly such a system, though they typically lack Nix as well.  
*Problem:* The core Docker chapter acknowledges that clusters lack Docker but does not say that Apptainer runs the same image there (`apptainer pull ... docker://`), which 06-cloud teaches. 06-cloud is not in the one-quarter core, so a core-path student who must run on a university cluster has no pointer.  
*Why it matters:* For data science and genomics readers the cluster is often the main compute; without the bridge they may conclude Docker skills do not transfer.  
*Fix:* Add to the cheat sheet or to the archiving section: 'On a shared cluster without Docker, Apptainer runs the same image: `apptainer pull analysis.sif docker://ghcr.io/<user>/<image>:<tag>` (@sec-cloud-hpc).'


### `10-zzcollab.qmd`

**R1-078** (minor) `analysis/report/10-zzcollab.qmd:396`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-18.  
*Quote:* They are tool-neutral roles.  
*Problem:* The Five Pillars are introduced with the authority of the Marwick et al. criteria but carry no citation; they originate as the authors' own framing (they are zzcollab's documented 'Five Pillars'). Decision 5 keeps them as the durable idea, which this finding does not reopen; the issue is attribution. The list is also R- and renv-specific in one row (`.Rprofile` as a pillar is an activation mechanism, not a layer), which the 'tool-neutral' label obscures for a data science reader using Python.  
*Why it matters:* A referee reads an uncited named framework as an established standard; a data science reader will not recognize it from other literature.  
*Fix:* Add: 'The Five Pillars are this book's own checklist, developed with the author's `zzcollab` framework; they operationalize the Marwick et al. criteria above.' In the table, call pillar 3 'Activation (`.Rprofile` in R)'.

**R1-079** (minor) `analysis/report/10-zzcollab.qmd:417`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-17.  
*Quote:* `zzcollab` (@sec-zzcollab-optional) is one, and it scaffolds and audits all five.  
*Problem:* The chapter contradicts this later. Line 1304 to 1305 says `make check-renv` 'does not build the Dockerfile or inspect `.Rprofile` or the data', and the table at line 1176 lists 'dependency checks' only. Data verification is a separate target (`make verify-data`), and nothing in the described tool compares the Dockerfile tag with the lockfile's R version, which is the audit's first row.  
*Why it matters:* An unqualified capability claim for the author's tool, made before the disclosure, is the pattern decision 5 was meant to remove.  
*Fix:* 'Some frameworks automate parts of the pillars; `zzcollab` (@sec-zzcollab-optional), the author's own, scaffolds all five and checks dependencies and data, but does not audit the Dockerfile against the lockfile.'

**R1-080** (minor) `analysis/report/10-zzcollab.qmd:436`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-21.  
*Quote:* Remove the Dockerfile and the R  
*Problem:* The caption of @fig-five-pillars says removing the Dockerfile leaves packages 'no operating system to install onto' and removing the lockfile leaves source code 'no packages'. Both are false and contradict the table directly above (line 404 to 405), which correctly says the packages install onto a different R and a collaborator's newer packages are used. The stack metaphor teaches 'absence means failure to run' where the chapter's whole argument is 'absence means silently different results'.  
*Why it matters:* The silent-failure idea is the book's spine (REFACTOR-PLAN.md executive summary); this caption teaches the loud-failure version.  
*Fix:* 'Remove the Dockerfile and the packages install onto whatever R and system libraries the machine has; remove the lockfile and the code runs on whatever package versions are installed. Either way the analysis runs, and the numbers may differ.'

**R1-081** (minor) `analysis/report/10-zzcollab.qmd:658`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-19.  
*Quote:* We analyzed `{{r}} nrow(d)` patients from the institutional  
*Problem:* The 'all a compendium needs' paper example (line 642) uses an object `d` that is never created; the step a novice most needs (reading derived data from `../data/derived_data/` with a path that works from `analysis/paper/`, the exact `.Rprofile` and working-directory trap described at line 757) is missing. The example is also an observational EHR cohort on readmission titled 'Effect of post-discharge home health visits' (line 646), while the running study HF-HOME, used in every executed chunk of the chapter, is a randomized trial of the same intervention. The causal title on an adjusted observational estimate conflicts with the book's habit 11 (match the verb to the evidence).  
*Why it matters:* Cumulative Exercise 9 asks the student to write exactly this file; the model they copy will not run, and the switch between an RCT and an observational cohort on the same question invites confusion.  
*Fix:* Rewrite the example on HF-HOME: a setup chunk reading `here::here('analysis', 'data', 'raw_data', 'hfhome', 'outcomes.csv')` (or the derived file), then the 30-day risk by arm computed inline, with the title 'Post-discharge home health visits and 30-day readmission or death: the HF-HOME trial'.

**R1-082** (minor) `analysis/report/10-zzcollab.qmd:757`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-20.  
*Quote:* R reads `.Rprofile` from the directory it starts in, then from your home directory.  
*Problem:* R reads the first user profile it finds: the one in the current directory if present, otherwise the one in the home directory. It does not read both. The sentence implies both run, which would also mean a home `.Rprofile` always runs.  
*Why it matters:* Students who debug startup behavior with this model will look for interactions between two files that never both execute.  
*Fix:* 'R reads one user profile at startup: `.Rprofile` in the directory it starts in if there is one, otherwise the one in your home directory (see `?Startup`).'

**R1-083** (major) `analysis/report/10-zzcollab.qmd:1237`  
*Viewpoint:* PI. *Evidence:* inspected (REFACTOR-PLAN.md line 3167: zzcollab 0.2.0, tests 'mostly argument and git handling'; line 3161: 'None of the packages is on CRAN; all are GitHub-only with a single maintainer'). *Prior:* fix for Finding 29 incomplete. *Source:* C-tool2-16.  
*Quote:* `zzcollab` is the author's in-house framework (@sec-lab-software).  
*Problem:* Decision 5 requires each `zz*` tool to be presented 'with its validation status', and the review prompt requires disclosure at the point of use. The disclosure appears only at line 1237, after `zzcollab` has been named or recommended at lines 94, 125, 417 to 419, 596, and 1176 (the comparison table that recommends it for 'A group producing many projects') and in the Exercise 6 solution (line 1225). The disclosure states authorship but no validation status: no mention that it is GitHub-only, single-maintainer, not on CRAN, that its tests are mostly argument and Git handling, and that the shell scaffold is untested by the plan's review. The chapter's anchor and file name (`sec-zzcollab`, `10-zzcollab.html`) also brand a tool-neutral chapter with the author's tool, which a reader sees in every HTML URL and cross-reference link.  
*Why it matters:* The skeptical PI's first question about a textbook that recommends its authors' own software is 'who wrote it and how well is it tested'. The answer arrives after the recommendation and is half given.  
*Fix:* At the first mention (line 94 or 417), add 'the author's own framework, optional (@sec-zzcollab-optional)'. In the 1235 section, add one sentence: 'Its status as of October 2026: GitHub only, one maintainer, not on CRAN; its test suite covers argument and Git handling, not the generated Docker builds.' Consider renaming the anchor to `sec-compendium` and the file to `10-compendium.qmd` (with a redirect), matching the chapter title.

**R1-084** (minor) `analysis/report/10-zzcollab.qmd:1344`  
*Viewpoint:* PI. *Evidence:* inspected (~/prj/sfw/07-zzcollab/zzcollab/templates/Makefile lines 283 to 287: `-p 8787:8787`, echoes 'Password: rstudio'). *Prior:* new. *Source:* C-tool2-22.  
*Quote:* The target publishes port 8787 on all of your machine's network interfaces.  
*Problem:* The book accurately discloses that the author's tool runs RStudio Server on all interfaces with a fixed password, which is the configuration 09-docker.qmd:586 to 590 teaches against. The same section notes that `make check-renv` installs `zzrenvcheck` unpinned from GitHub HEAD (line 1292 to 1293), contradicting the pinning habit of 08. Disclosure is honest, but the book is recommending (for groups, line 1176) a tool whose defaults violate two of its own rules.  
*Why it matters:* A PI reading the security and pinning chapters will notice that the authors' tool does not follow them.  
*Fix:* Fix both in zzcollab (bind `127.0.0.1:8787`, read `PASSWORD` from the environment; install `zzrenvcheck` at a pinned tag), as rgtlab correction 4 anticipated, then shorten the caveats. Until then, add 'Do not use `make rstudio` on a shared or public network' to the cheat sheet.

**R1-085** (minor) `analysis/report/10-zzcollab.qmd:1358`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-24.  
*Quote:* `rocker/tidyverse` | 1.2 GB  
*Problem:* Image sizes disagree between chapters: 09-docker.qmd:238 and 240 give `rocker/r-ver` about 0.8 GB and `rocker/tidyverse` about 3 GB; here they are 650 MB and 1.2 GB. Line 1276 to 1277 gives a `rocker/r-ver` digest example for the `tidyverse` profile, which uses `rocker/tidyverse`. Logged open in docs/voice-pass-concerns.md:169 to 174 and 230 to 231.  
*Why it matters:* Small, but it is the kind of cross-chapter inconsistency that erodes trust in perishable numbers.  
*Fix:* Give sizes once, in 09's table, marked 'as of' with the date, and refer to it from 10; change the digest example to `rocker/tidyverse:4.6.0@sha256:...`.

**R1-086** (minor) `analysis/report/10-zzcollab.qmd:1394`  
*Viewpoint:* student. *Evidence:* inferred. *Prior:* new. *Source:* C-tool2-23.  
*Quote:* Neither package needs an extra system library.  
*Problem:* `lme4` depends on `nloptr`, whose source build needs CMake (or a system NLopt) when no Linux binary is available. Whether a binary is available depends on the repository renv restores from (see C-tool2-11). The claim is true only under P3M binaries.  
*Why it matters:* A student following the check answer in a container restoring from CRAN source may meet a build failure the chapter told them would not happen.  
*Fix:* 'Neither needs an extra system library when packages come as binaries (P3M); built from source, `lme4`'s dependency `nloptr` needs `cmake`.'

**R1-087** (major) `analysis/report/10-zzcollab.qmd:1575`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-15.  
*Quote:* The warning above is deliberately left in to show what the check is for.  
*Problem:* The `devtools::check()` output at lines 1563 to 1573 is hand-typed and cannot be what the code above produces. The roxygen block at 1513 to 1534 documents `@param outcomes`, so 'Argument items with no description ... outcomes' would not appear. The text then says the warning catches a mistyped `@param`, which produces a different message ('Documented arguments not in \usage'). The function uses bare `ascertained` and `event_30d` inside `dplyr::mutate()`, which `R CMD check` reports as a 'no visible binding for global variable' NOTE, yet the output shows 0 notes. `License: MIT + file LICENSE` with no LICENSE file would also be reported. Lines 1580 to 1581 claim the check verifies that `NAMESPACE` matches roxygen2, which it does not. Logged as an unchecked lead in docs/voice-pass-concerns.md:175 to 180; confirmed here by reading.  
*Why it matters:* House rule 5 forbids hand-typed output that claims to be real, and this is the book's only treatment of `R CMD check` (Gap 3). A student who runs the example sees different output and learns to distrust the book.  
*Fix:* Run the check once on a real toy package (in a temporary directory, as the chapter does elsewhere) and paste the actual output, labeled with the date and versions; or delete the output block and describe the NOTE that will appear, with its standard remedy (`.data$ascertained` or `utils::globalVariables()`), and add a LICENSE file to the example. Delete the `NAMESPACE` claim.


### `21-ai-coding.qmd`

**R1-088** (minor) `analysis/report/21-ai-coding.qmd:188`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-06.  
*Quote:* re-derived in a fresh session or by a second model, the AI analogue of double programming.  
*Problem:* Double programming derives its value from independence of the two programmers. A second session or a second model trained on overlapping data shares the same plausible errors (the chapter itself says models 'repeat the same invented names across sessions', line 656). Calling it 'the AI analogue of double programming' overstates its evidential value to a pharmaceutical reader.  
*Why it matters:* Readers headed for regulated work (19, 22) will carry this equivalence into validation practice, where it would not be accepted.  
*Fix:* Replace with: 're-derived in a fresh session or by a second model. This is weaker than double programming, because two models can share an error; for anything reported, the independent reference should be your own derivation.'

**R1-089** (minor) `analysis/report/21-ai-coding.qmd:197`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-08.  
*Quote:* By 2026 the field has a name for the distinction that loop marks.  
*Problem:* The sentence dates the chapter to a year and presents a recently coined term as settled vocabulary. Similar aging phrases: line 10 ('now write working R for most exercises'), line 302 ('Current models rarely invent functions').  
*Why it matters:* Prompt goal 3 asks the prose to resist aging; this chapter ages fastest of the four.  
*Fix:* 'Practitioners distinguish two ways of working with an agent.' Keep the definitions, drop the year; move any claim about current model capability to the dated appendix.

**R1-090** (major) `analysis/report/21-ai-coding.qmd:603`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-04.  
*Quote:* Column names, a data dictionary or codebook, a schema, code, error messages, `renv.lock`  
*Problem:* The 'may go to' column relies on 'Any tool your institution allows', but the chapter never distinguishes an institution-licensed deployment (contractual no-training and retention terms) from a personal consumer account on the same product, which is what most students actually use. Retention and training-on-inputs settings, the decisive variables, are mentioned only for PHI (line 605). Institutional AI-use policies (university IT guidance, IRB conditions) are not named as the thing to read first.  
*Why it matters:* A first-year student's realistic question is 'may I use my free personal account for this homework or my RA work?' The table does not answer it, and the answer differs between public coursework, unpublished lab code, and a PI's grant aims (which are confidential even without PHI).  
*Fix:* Add a short paragraph before the table: 'Which tool counts as allowed depends on the account, not the product name. An institution-licensed deployment usually contracts out training on your inputs and limits retention; a personal account may not. Find your institution's AI-use guidance and your IRB protocol's terms before using any model on research work.' Add a row: 'Unpublished methods, grant text, a PI's unreleased code | Only an institution-licensed deployment, with the PI's agreement.'

**R1-091** (major) `analysis/report/21-ai-coding.qmd:620`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-05.  
*Quote:* keep the agent inside the project directory, and never give it production credentials, cloud keys, or a database password.  
*Problem:* 'Inside the project directory' is the place where the book itself puts `.Renviron` with API tokens (09-docker.qmd:419 to 421 warns about exactly that file) and, often, `analysis/data/raw_data/`. The agent-safety rules give no mechanism to keep an agent from reading those files, and do not mention running the agent in a sandbox, although the reader has just learned Docker in the previous core week. The prompt-injection example (line 627) names `.Renviron` but the defence offered is only 'review any action it proposes'.  
*Why it matters:* Agent safety is a special duty for this chapter in the review brief, and the least-permission rule as written is not operational for a novice: it names a goal, not a configuration.  
*Fix:* Add two rules. 'Keep secrets and restricted data outside the directory the agent can read, or deny reads of `.Renviron`, `.env`, and raw-data paths in the agent's permission settings (@sec-ai-tooling has the syntax as of the dated appendix).' 'For unattended or long agent sessions, run the agent inside a container built from the project's Dockerfile (@sec-docker), with only the project mounted and no credentials passed in.'

**R1-092** (major) `analysis/report/21-ai-coding.qmd:776`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-03.  
*Quote:* Some tools give the model the documentation of the packages actually installed, and access to the running R session.  
*Problem:* The chapter recommends `btw` over MCP, which can give an agent access to the running R session, without connecting this to its own governance rule. A session that has loaded a real clinical extract exposes those rows to the model provider as readily as pasting them. Table @tbl-ai-data-classes (lines 601 to 607) and the instruction file rule 'Run code only against the synthetic files' do not mention this route.  
*Why it matters:* For this reader the most likely PHI leak is not deliberate pasting but a tool that reads the environment, the console, or printed data frames on the agent's behalf. The chapter is the book's single governance statement (decision 11), so the gap propagates to every LLM callout.  
*Fix:* Add after line 784: 'A tool that reads the running session can read whatever that session has loaded. Connect it only to a session that holds synthetic or public data, never to one in which a restricted extract is loaded, and restrict which of its tools the agent may call.' Add a row or footnote to @tbl-ai-data-classes for 'R session contents, console output, printed data frames'.

**R1-093** (major) `analysis/report/21-ai-coding.qmd:819`  
*Viewpoint:* referee. *Evidence:* inspected (REFACTOR-PLAN.md lines 2522 to 2530 and 2539 to 2540 list SAS syntax as unverified, second readers for statistical and compliance chapters as outstanding, and student pilots as not done). *Prior:* new. *Source:* C-tool2-02.  
*Quote:* The book is correct, to the extent it is, because every claim was verified by hand.  
*Problem:* The book's own AI disclosure claims that every claim was verified by hand. The project's own record says otherwise: SAS syntax in 22 remains unverified, house rule 14 second readers have not been done, and docs/voice-pass-concerns.md lists dozens of open factual items. Finding C-tool2-01 is a concrete counterexample in this chapter.  
*Why it matters:* The disclosure is the place where a referee or PI judges the book's honesty about its AI use. An overclaim here undermines the provenance norm the chapter teaches (record how output was checked).  
*Fix:* Replace with: 'Every claim was checked by the author, and code that claims an output was executed when the book was built. Some material remains unverified at this printing, notably the SAS syntax in @sec-sas; errata are tracked at <URL>.'

**R1-094** (blocking) `analysis/report/21-ai-coding.qmd:971`  
*Viewpoint:* student. *Evidence:* verified (grep -n extract_data /opt/homebrew/lib/R/4.6/site-library/ellmer/NEWS.md, output line 34: '`Chat$extract_data()` -> `chat$chat_structured()` (0.2.0)' listed under ellmer 0.4.0 'deprecated ... methods have now been removed'). *Prior:* new. *Source:* C-tool2-01. Also reported as J-cross-10. Lead: Confirmed by the lead on the CRAN NEWS page (https://cran.r-project.org/web/packages/ellmer/news/news.html, 2026-11-26): ellmer 0.4.0 removed Chat$extract_data() in favor of chat$chat_structured(); the current release is 0.5.2. The lead could not find ellmer in either local R library, so the agent's local-NEWS evidence is replaced by this URL. The same fix applies at H-tooling.qmd:189 (merged J-cross-10).  
*Quote:* chat$extract_data(  
*Problem:* The worked LLM-evaluation example calls `chat$extract_data()`, which ellmer deprecated in 0.2.0 and removed in 0.4.0. Against current ellmer the call fails. The same call appears at H-tooling.qmd:189. This was logged as an unchecked lead in docs/voice-pass-concerns.md:98 and is now confirmed. It is precisely the 'Outdated API' failure the chapter's own catalog (line 312) warns about.  
*Why it matters:* A student who copies the chapter's only model-calling example gets an error on the first run, in the chapter whose thesis is that generated code must be checked against current documentation. The irony will not be lost on a skeptical PI.  
*Fix:* Replace with `chat$chat_structured(paste('Dosing instruction:', med_text), type = type_enum(c(...)))` in both 21 and H-tooling, confirm the return type of an enum (character or factor) for the `vapply(..., character(1))` call, and add a sentence: 'This method was renamed in ellmer 0.2.0; the old name now errors, which is the Outdated API row of @tbl-ai-failures in practice.'

**R1-095** (minor) `analysis/report/21-ai-coding.qmd:980`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* C-tool2-07.  
*Quote:* model_id = "claude-opus-5-5")  
*Problem:* A specific model identifier is hard-coded in the chapter body, although decision 11 moved dated tooling to Appendix H and the chapter itself says identifiers are 'retired on a schedule of months' (line 1012). Part 6 of the plan flagged a hard-coded model ID in this chapter (21:525); the pattern persists here.  
*Why it matters:* The example ages in months and contradicts the chapter's own advice; a reader copying it later gets a retired-model error.  
*Fix:* Use a placeholder and point to the appendix: `model_id = '<a current model id; see @sec-ai-tooling>'`, or read it from an environment variable set once in `.Renviron`.


### `part-3.qmd`

**R1-096** (major) `analysis/report/part-3.qmd:15`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* new. *Source:* D-data1-01. Also reported as I-close-26.  
*Quote:* @sec-functions turns a repeated cleaning step into a tested function, and shows how to find the cause when one misbehaves.  
*Problem:* Part 3 lists @sec-functions as a first-quarter chapter. The preface's course plan (preface.qmd:233 to 254) omits it from both the twenty-chapter core table and the 'Outside the core' list, which names @sec-apis and @sec-types but not @sec-functions. An instructor planning from the preface therefore has no placement for this chapter. The chapter was added in Phase K after decision 16 fixed the core, and the preface was never updated. The part-3 bullet also says the chapter turns 'a repeated cleaning step' into a function, but the chapter's running example is a per-site event rate (an analysis step) and a stratum validator.  
*Why it matters:* Self-study readers and instructors use the preface table as the syllabus, so a 45-minute chapter that is absent from it will be skipped or assigned inconsistently. Debugging is the skill that the agentic-coding chapters assume.  
*Fix:* Add @sec-functions to the 'Outside the core' sentence in preface.qmd, or swap it into the core in place of a less essential chapter, with the instructor guide updated to match. Reword the part-3 bullet: '@sec-functions turns a repeated computation into a tested function, and shows how to find the cause when one misbehaves.'


### `12b-acquisition.qmd`

**R1-097** (minor) `analysis/report/12b-acquisition.qmd:397`  
*Viewpoint:* student. *Evidence:* verified (https://raw.githubusercontent.com/rocker-org/rocker-versioned2/master/dockerfiles/r-ver_devel.Dockerfile, accessed 2026-11-26: 'ENV LANG=en_US.UTF-8'; the 4.4.0 tag file was not retrieved). *Prior:* new. *Source:* D-data1-15.  
*Quote:* R falls back to the C (POSIX) locale in a container or on a server where no locale has been set.  
*Problem:* The rocker/r-ver images, which the book's canonical Dockerfile uses (09-docker.qmd:262), set LANG to en_US.UTF-8. In the book's own container, read.csv() therefore removes the BOM. The quiz (101 to 103), the following sentence ('The same script works on your laptop and fails in the container', 401 to 402), and prerequisite answer 3 (665 to 669) present a container as the typical C-locale case.  
*Why it matters:* A student who tests the claim in the book's container will not reproduce it. The real hazards are minimal images such as debian, ubuntu, or r-base without LANG; cron or Slurm jobs with an empty environment; and CI runners.  
*Fix:* 'R falls back to the C (POSIX) locale wherever LANG is unset: a minimal base image (rocker images set it; plain debian does not), a cron or batch-scheduler job, some CI runners.' Keep the assertion, which is the right defense in every case.


### `12c-apis.qmd`

**R1-098** (major) `analysis/report/12c-apis.qmd:85`  
*Viewpoint:* student. *Evidence:* verified (line-joined grep for the expansion in each file using the acronym; script in scratchpad acr2.sh). *Prior:* new. *Source:* J-cross-07.  
*Quote:* API on the day you begin the analysis.  
*Problem:* House rule 3 and decision 1 require expansion at first use in each chapter. The APIs chapter never expands API (11 uses). Others never expanded in a chapter that uses them: NIH in 25c-federal (13) and 18-analysis-plan (11); DOI in 25c-federal (18); ICH in 19-cdisc (11); CDISC in 18, 25c, preface, 00-intro; CRAN in 09, 10b, 18, 20, 21, 25c; SQL in 15-joins and 22-sas; 'LLM' in 33 chapter files, where only conventions.qmd:93 says 'language model'.  
*Why it matters:* The stated reader has one R course; an unexpanded acronym in the chapter title topic (API) or the governing regulator (NIH) is exactly the silent jump goal 2 excludes.  
*Fix:* Expand at first use: 12c 'an application programming interface (API)'; 25c 'the National Institutes of Health (NIH)', 'digital object identifier (DOI)'; 19 'International Council for Harmonisation (ICH)'. Make the LLM callout title 'LLM (large language model) prompt' in conventions.qmd:92 and add a glossary entry. Add a CI check that greps each chapter for the 30 most frequent acronyms without an expansion.

**R1-099** (minor) `analysis/report/12c-apis.qmd:104`  
*Viewpoint:* PI. *Evidence:* unverified. *Prior:* new. *Source:* D-data1-18.  
*Quote:* Most clinical data now reach the statistician through an interface rather than a file.  
*Problem:* The statement is an unsourced empirical claim with an aging 'now'. It sits awkwardly beside 12b, whose whole chapter (and the running study) treats a CRF *export file* as the normal arrival. In student and consulting practice, many REDCap and EHR extracts still arrive as exported files.  
*Why it matters:* A skeptical PI will read it as overstatement. The argument for freezing does not need it, since an interface's results change between calls whatever its market share.  
*Fix:* 'Clinical data increasingly reach the statistician through an interface: REDCap, ...' Alternatively, cut the sentence and begin with 'REDCap exposes an interface; so do ...'.

**R1-100** (minor) `analysis/report/12c-apis.qmd:148`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* D-data1-20.  
*Quote:* ships a `.Renviron.example` that names the variable without its value:  
*Problem:* The sentence introduces a block that is the opposite file: it is headed '# .Renviron (never committed)' and contains a value. The example file is described but never shown.  
*Why it matters:* A student may commit the block as .Renviron.example with a real token pasted in.  
*Fix:* Show two blocks: '# .Renviron.example (committed)' with 'REDCAP_TOKEN=' and '# .Renviron (gitignored)' with the placeholder value. Add the command 'usethis::edit_r_environ("project")'.

**R1-101** (major) `analysis/report/12c-apis.qmd:231`  
*Viewpoint:* student. *Evidence:* verified (https://ouhscbbmc.github.io/REDCapR/reference/redcap_read.html, accessed 2026-11-26: REDCapR splits record IDs into batches itself to limit server memory and load) and inferred (that the REDCap export-records endpoint has no page parameter). *Prior:* new. *Source:* D-data1-17.  
*Quote:* An interface will not hand you a million rows at once. It hands you the first thousand and a pointer to the next page.  
*Problem:* The chapter's worked interface is REDCap (123 to 133, 498 to 512). The pagination lesson that follows describes a page or next_page protocol that REDCap's record export does not use: it returns everything requested in one response, and large projects are read in record-ID batches. REDCapR, the established community client that does this batching, is never mentioned anywhere in the book (grep for REDCapR returned nothing), and the chapter's fetch_redcap() (502) is an undefined helper. This is also a compliance gap with the settled rule to teach the community tool first.  
*Why it matters:* A student will write page = loops against REDCap, find no pagination, and conclude the chapter is wrong, or will hand-roll what REDCapR already does and tests.  
*Fix:* Open the interface section with REDCapR::redcap_read(redcap_uri, token, batch_size = 500) as the REDCap route, and say that it batches by record ID. Move the pagination lesson to a named API that pages, for example openFDA's skip and limit or ClinicalTrials.gov v2's pageToken (confirm both against current documentation), and reword: 'Many interfaces do not hand you everything at once.'

**R1-102** (minor) `analysis/report/12c-apis.qmd:411`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* D-data1-16.  
*Quote:* janitor::clean_names()  
*Problem:* Executed chunks use packages that the chapter cards do not list. 12c uses janitor (411), and its httr2 code is display-only and absent from the card's library() block; httr2 is also absent from renv.lock (grep found no entry). 12b uses withr (389), and its prose recommends skimr (509).  
*Why it matters:* A self-study reader who installs only what the card lists hits 'there is no package called janitor'. A reader who wants to run the httr2 example has no package for it in the locked environment.  
*Fix:* Add janitor and httr2 to 12c's card, and withr to 12b's card, with 'called with ::'. Add httr2 to renv.lock or state on the card that the httr2 code is display-only and needs install.packages('httr2').

**R1-103** (minor) `analysis/report/12c-apis.qmd:506`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* D-data1-19.  
*Quote:* write_rds(raw, glue::glue("data/raw/redcap_{stamp}.rds"))  
*Problem:* Three directory conventions appear across adjacent chapters. 12c's acquisition script writes to data/raw/ (506, 510, 521). Its cumulative exercise (607) and 13-wrangling (706, 758) use the compendium's analysis/data/raw_data/. The chapters' own code reads ../data/raw_data/hfhome. The raw-data rule depends on everyone agreeing where raw data live.  
*Why it matters:* Novices copy paths literally, and a mismatch defeats the 'one dated file' pattern.  
*Fix:* Use analysis/data/raw_data/ throughout 12c (506, 510, 521), matching @sec-rrtools-layout.

**R1-104** (minor) `analysis/report/12c-apis.qmd:559`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* D-data1-21.  
*Quote:* Protected health information cannot go in a repository  
*Problem:* The statement is overbroad. PHI may be held in institution-approved, access-controlled version control (for example an internal GitLab inside a secure enclave) under an IRB and data-use agreement. What is prohibited is a public repository or any service the institution has not approved for PHI. Prerequisite answer 1 (643) repeats the absolute form.  
*Why it matters:* Pharma and academic readers work in exactly such enclaves, and an absolute rule they know to be false weakens the rules that are true.  
*Fix:* 'Protected health information cannot go in a public repository, or in any repository your institution has not approved for PHI (@sec-deident, @sec-federal).'


### `13-wrangling.qmd`

**R1-105** (minor) `analysis/report/13-wrangling.qmd:330`  
*Viewpoint:* student. *Evidence:* verified (command: grep -rn -iE 'anonymous function|lambda|...' over analysis/report/*.qmd returned no explanation of the syntax, only unrelated statistical uses of lambda). *Prior:* new. *Source:* D-data1-24.  
*Quote:* \(x) parse_site_date(x, site)  
*Problem:* The R 4.1 anonymous-function shorthand `\(x)` first appears here, in a core chapter, and recurs in 13 (359, 662), 12b (557), and 14 (1009). It is never explained anywhere in the book. The same chapter also uses across(), .by =, and tidy evaluation, and says the verbs 'take an afternoon to learn' (112). A student with one R course, possibly taught with base R or %>%, meets several new syntaxes at once.  
*Why it matters:* The book's stated reader can lose the thread at the first unexplained syntax, especially in core chapter 6 of the one-quarter path.  
*Fix:* Add a footnote at first use: '`\(x) f(x, site)` is R's shorthand, since 4.1, for `function(x) f(x, site)`: a small unnamed function applied to each column by across().' Add `\(x)` to the glossary.

**R1-106** (minor) `analysis/report/13-wrangling.qmd:350`  
*Viewpoint:* student. *Evidence:* inspected (the frozen output shows the example printed as 03-FEB-2024 becoming 2024-03-20). *Prior:* new. *Source:* D-data1-23.  
*Quote:* @sec-types takes up why ambiguous formats misparse and how to detect it.  
*Problem:* The misread value shown is Site D's 03-FEB-2024, which is not ambiguous because its month is text. 14-types:743 correctly says that Site D's failure 'comes from a format the orders did not describe well', and keeps 'ambiguous' for Site C. The pointer in 13 mislabels the mechanism. In addition, the inline R at 348 to 350 indexes lazy_wrong[1] without a guard: if the lazy parse ever produced no errors, the sentence would render 'NA becomes NA' (flagged in voice-pass concerns; still open).  
*Why it matters:* Students conflate 'ambiguous' (03/04) with 'misparsed' (03-FEB-2024). The two have different defenses.  
*Fix:* '@sec-types shows why a multi-order parse misreads even an unambiguous value like this one, and how to count the values at risk.' Add stopifnot(length(lazy_wrong) > 0) to the hidden chunk wrangling-dates-lazy.

**R1-107** (major) `analysis/report/13-wrangling.qmd:796`  
*Viewpoint:* referee. *Evidence:* inspected (HF-HOME codebook README.md:77, 'Randomization date; equal to the index discharge date'; README.md:88 to 89 define sbp_discharge and weight_kg at discharge). *Prior:* new (related to the Part 6 item on baseline-covariate imputation in 17). *Source:* D-data1-22.  
*Quote:* Excluding patients by a post-randomization measurement would break the comparison that randomization created.  
*Problem:* The worked example says that the subset with complete discharge vital signs is what 'a covariate-adjusted sensitivity analysis would use' (714 to 715), which treats discharge SBP and weight as baseline covariates. The Check answer then calls them a 'post-randomization measurement' whose use as an exclusion would break randomization. Both cannot hold. If the vitals are baseline (day 0, the randomization date), excluding patients with a missing value does not break the randomized comparison, because missingness of a pre-randomization variable cannot depend on arm. The costs are precision and generalizability, and standard practice is simple imputation of baseline covariates (White and Thompson 2005). If the vitals are post-randomization, adjusting for them is itself improper.  
*Why it matters:* The reviewer-response answer is exactly the kind of sentence a student will reuse, and as written it teaches a wrong reason for a right decision. A pharma referee will catch it.  
*Fix:* Rewrite the answer: 'The trial is analyzed as randomized, so every randomized patient is in the primary analysis. Discharge vitals are measured at randomization; dropping patients who lack one would not bias the arm comparison, but it would discard about N patients and change the population the estimate describes. A covariate-adjusted analysis should impute a missing baseline covariate (for example, the overall mean) rather than drop the patient; see @sec-missing.' Align 714 to 715 with this.


### `14-types.qmd`

**R1-108** (minor) `analysis/report/14-types.qmd:827`  
*Viewpoint:* referee. *Evidence:* inspected (the frozen output prints 2094-04-25). *Prior:* new. *Source:* D-data1-26.  
*Quote:* `as.Date(45405)` is a valid date seventy years from now  
*Problem:* 'Seventy years from now' is anchored to an unstated present (it is 68 years from 2026), and it will drift. The answer at 962 repeats 'seventy years out'. The cheat sheet's 'Dates seventy years off' (1158) is correct and durable, because the two origins differ by 70 years.  
*Why it matters:* It is a small aging phrase in a book that is meant to resist aging.  
*Fix:* '`as.Date(45405)` is 25 April 2094, a valid date seventy years after the intended one.' Apply the same change at 962.

**R1-109** (minor) `analysis/report/14-types.qmd:895`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* D-data1-25.  
*Quote:* #| label: soln-14-5  
*Problem:* The solution to exercise 7 is labeled soln-14-5, and the solution to exercise 5 is labeled soln-14-5a (895). The labels drive the PDF answers filter and any cross-reference. The point was flagged in voice-pass concerns and is still open.  
*Why it matters:* Answer keys can be misnumbered in the PDF, and an instructor matching labels will be confused.  
*Fix:* Relabel soln-14-5a to soln-14-5 and the current soln-14-5 to soln-14-7.


### `14b-functions.qmd`

**R1-110** (minor) `analysis/report/14b-functions.qmd:60`  
*Viewpoint:* referee. *Evidence:* verified (https://en.wikiquote.org/wiki/Brian_Kernighan, accessed 2026-11-26: the source is The Elements of Programming Style, 2nd edition, chapter 2, and the original begins 'Everyone knows that debugging is twice as hard as writing a program in the first place'). *Prior:* new. *Source:* D-data1-12.  
*Quote:* [Brian W. Kernighan and Rob Pike]{.smallcaps}, *The Practice of Programming* (1999)  
*Problem:* The epigraph is a popular paraphrase of a line from Kernighan and Plauger, *The Elements of Programming Style* (2nd ed., 1978). It is attributed here to a different book with a different coauthor, and the paraphrase is presented in italics as a quotation.  
*Why it matters:* A misattributed epigraph opens a chapter that teaches verification. The book's other epigraphs are accurate (Doyle 1891, Jowett's Cratylus, Wickham 2014).  
*Fix:* Quote the original: 'Everyone knows that debugging is twice as hard as writing a program in the first place. So if you're as clever as you can be when you write it, how will you ever debug it?' Attribute it to Brian W. Kernighan and P. J. Plauger, *The Elements of Programming Style*, 2nd ed. (1978), confirming the second sentence against the book.

**R1-111** (major) `analysis/report/14b-functions.qmd:90`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* D-data1-02.  
*Quote:* @sec-testing-unit for the `tinytest` assertions the last section connects to.  
*Problem:* The chapter card lists as a prerequisite a section of 20-testing, which is in Part 5, two parts later. The chapter also points forward to @sec-testing-why (212), @sec-testing-smells (970), @sec-testing-correctness (1112), @sec-testing-ci and @sec-ci-anatomy (1183 to 1186). Cumulative exercise 9 'uses @sec-testing-ci' and asks for a GitHub Actions workflow. House rule 7 defines a cumulative exercise as one that reuses an *earlier* chapter.  
*Why it matters:* A Part 3 reader who follows the card is sent to a chapter they have not read. Exercise 9 cannot be done at this point in the sequence, and in the one-quarter core testing is week 9.  
*Fix:* Remove @sec-testing-unit from 'You'll need'. Add a five-line primer before functions-testing-unit: 'tinytest's expect_equal(), expect_error(), and expect_silent() each check one claim and print a pass or fail; @sec-testing builds on them.' Move exercise 9 to 20-testing as a cumulative exercise that uses @sec-functions. Keep the other forward pointers but phrase them as 'later, @sec-testing-smells'.

**R1-112** (minor) `analysis/report/14b-functions.qmd:99`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* D-data1-11.  
*Quote:* and calls `tinytest` with its namespace. All three packages are  
*Problem:* The card lists dplyr, purrr, and rlang, and then says tinytest is called with its namespace. The code attaches it with library(tinytest) at 1088, and also uses readr through `readr::` without listing it. 'All three' is ambiguous because four packages are in play. The point was flagged in voice-pass concerns and is unchanged.  
*Why it matters:* Chapter cards are how a self-study reader prepares an environment.  
*Fix:* List library(dplyr), library(purrr), library(rlang), and library(tinytest), and add 'readr is called with its namespace. All four are in the book's renv.lock.'

**R1-113** (major) `analysis/report/14b-functions.qmd:180`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* D-data1-14.  
*Quote:* site_data <- filter(data, site == site_name)  
*Problem:* The chapter teaches writing functions around dplyr verbs but never mentions data masking. Inside filter(), `site_name` is looked up first among the columns of `data`, so any table that has a column called site_name silently filters on that column. The same idiom recurs at 239, 267, 361, 398, 562, and 747. The tools for this (`{{ }}` and `.data[[ ]]`) are taught in 13-wrangling:564 to 606, before functions themselves are taught, while the chapter on functions omits them, as well as `.env$`.  
*Why it matters:* This is the most common bug in student-written dplyr wrappers, and it fits the chapter's own category of a plausible wrong number with no error. The current split teaches tidy evaluation out of order.  
*Fix:* Move 13-wrangling's 'Writing your own verbs' section into 14b, after 'Scoping and closures', and add three lines: 'Inside filter(), a bare name is looked up in the data first. Write filter(data, site == .env$site_name) when you mean the argument.' Leave a one-sentence pointer in 13.

**R1-114** (minor) `analysis/report/14b-functions.qmd:318`  
*Viewpoint:* referee. *Evidence:* inferred. *Prior:* new. *Source:* D-data1-13.  
*Quote:* A function that reaches the end of its body with nothing left to evaluate also returns `NULL`, invisibly.  
*Problem:* A function with an empty body, function() {}, returns NULL *visibly*, since {} evaluates to a visible NULL. Invisibility comes from a final if() with a false condition (correctly stated at 341) or a final assignment, which returns the assigned value, not NULL.  
*Why it matters:* It is a minor overstatement in a section about precisely what a function returns.  
*Fix:* 'A function whose last expression is an if with no else returns an invisible NULL when the condition is false; one whose last line is an assignment returns the assigned value invisibly.'

**R1-115** (major) `analysis/report/14b-functions.qmd:370`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* D-data1-04.  
*Quote:* The promise is never forced on the first call, because `site_name` matches and `return(default)` is never reached.  
*Problem:* Both calls in the solution (365 to 366) use 'nonexistent site', so on the first call the site does not match: return(default) is reached, and the promise is forced and succeeds because default = NA_real_ was supplied. The explanation describes a call that the code does not make. The exercise prompt (350) is also self-referential: 'returns event_rate_or()'s usual computation'. Both were raised in docs/voice-pass-concerns.md and remain.  
*Why it matters:* Lazy evaluation is the concept being taught, and a novice who checks the explanation against the code will either find the contradiction and lose trust or absorb a wrong model of when promises are forced.  
*Fix:* Replace with: 'On the first call the site has no rows, so return(default) is reached; default was supplied, so the promise evaluates to NA. On the second call the same line is reached with no value and no default expression, and R raises the error. An unsupplied argument is an error only when it is needed; call event_rate_or(hf_events, "Site A") without default and it succeeds.' In the prompt, write 'returns the site's mean event rate'.

**R1-116** (major) `analysis/report/14b-functions.qmd:548`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* D-data1-03.  
*Quote:* Can shrink the same way inside its own loop  
*Problem:* sapply() is a wrapper around lapply(), which always returns a list of length(x). A NULL result is kept as a NULL element, and it then blocks simplification. sapply() never shrinks its result. The chapter's own prose (536 to 542) describes this correctly, and the table row contradicts it. The error recurs in rule of thumb 3 (1164 to 1168, 'map() over for or sapply() when the length ... matters') and in the cheat sheet (1206, 'A for loop or sapply() silently shrinking'). This was raised in docs/voice-pass-concerns.md and remains in the current source.  
*Why it matters:* The table is the chapter's summary artifact, and a student will memorize a false rule about base R. A referee will read it as a sign that the chapter's comparisons were not run.  
*Fix:* Change the cell to 'Always equals length(x) (it calls lapply())'. Make the sapply() contrast with map() solely about return type. In rule 3 and the cheat sheet, write 'a for loop silently shrinking, or sapply() changing type'.

**R1-117** (major) `analysis/report/14b-functions.qmd:725`  
*Viewpoint:* student. *Evidence:* inspected (renv.lock pins purrr 1.2.2; the transcript is display-only) and inferred (error format). *Prior:* new. *Source:* D-data1-06.  
*Quote:* Error in site_event_rate_strict(data = hf_events, dots[[1L]][[2L]]) :  
*Problem:* The traceback() and recover transcripts (723 to 732, 803 to 819) show purrr's error format from before 1.0, with `.f(.x[[i]], ...)` frames. Since purrr 1.0, an error inside map() is rethrown as 'Error in `map()`: In index: 2. Caused by error in `.f()`:', and the stack differs. The lockfile pins purrr 1.2.2. The chapter also claims (617 to 619) that a for loop 'would have told you only that something ... failed', yet the strict function's message names 'site b', and current map() names the index. Voice-pass concerns flagged the stale format.  
*Why it matters:* The section exists so that students can read real tracebacks, and the first one they produce will not match the book. The 'Read each transcript as what you would see' promise (699 to 701) is then false.  
*Fix:* Regenerate both transcripts in an interactive session against the locked versions, label them 'Transcript captured with R 4.6.1 and purrr 1.2.2 on <date>', and add one sentence: 'purrr reports the failing index (In index: 2); read it first.' Revise 617 to 619 so that the advantage of possibly() is continuing past failures, not locating them.

**R1-118** (minor) `analysis/report/14b-functions.qmd:825`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* D-data1-07.  
*Quote:* it stays armed for the rest of the session and surprises the next person who sees your `.Rprofile`.  
*Problem:* options(error = recover) set at the console affects only the session. It is never written to .Rprofile, so the sentence implies a mechanism that does not exist. The point was flagged in voice-pass concerns and is unchanged.  
*Why it matters:* It plants a wrong model of where options persist, and options persistence is exactly what the renv and Docker chapters rely on.  
*Fix:* 'Otherwise it stays armed for the rest of the session. If you put it in .Rprofile, it is armed for every session, including your collaborators' sessions, so do not.'

**R1-119** (minor) `analysis/report/14b-functions.qmd:875`  
*Viewpoint:* student. *Evidence:* inferred. *Prior:* new. *Source:* D-data1-05.  
*Quote:* find why `clean_sbp()` below returns `-99` for one value instead of `NA`.  
*Problem:* clean_sbp(c("120", "-99 ", "-99")) leaves x unchanged because no trimmed value equals "-99 ". as.numeric() then converts both "-99 " and "-99" to -99, since as.numeric() ignores surrounding whitespace. The function returns -99 for two values, not one. The point was flagged in voice-pass concerns and is unchanged. The setup chunk is eval: false, so the render never shows the output.  
*Why it matters:* A student who runs the code sees two -99 values and cannot reconcile them with the exercise.  
*Fix:* Write 'returns -99 instead of NA for both missing codes'. Make the setup chunk executable with error: false so that the output is shown.

**R1-120** (minor) `analysis/report/14b-functions.qmd:1066`  
*Viewpoint:* referee. *Evidence:* inferred. *Prior:* new. *Source:* D-data1-09.  
*Quote:* leaving `"condition"` out of the class vector breaks `tryCatch()` entirely, and silently, until someone tries to catch it.  
*Problem:* If the object passed to stop() does not inherit from 'condition', stop() treats it as message text and raises an ordinary simpleError. The handler for hf_bad_stratum then does not match, and the error propagates loudly with a garbled message. The failure is a misclassified error, not a silent one.  
*Why it matters:* The chapter's thesis is the distinction between silent and loud failures, so mislabeling this case undercuts it.  
*Fix:* 'leaving "condition" out of the class vector makes stop() treat the object as text: you get a generic error with a garbled message, and no handler for hf_bad_stratum fires.'

**R1-121** (minor) `analysis/report/14b-functions.qmd:1077`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* D-data1-10.  
*Quote:* vector of mismatched labels, and, below, with a four-row fixture  
*Problem:* The fixture at 1090 to 1093 has three rows.  
*Why it matters:* A small inconsistency, but in a passage that teaches precision about fixtures.  
*Fix:* 'three-row fixture'.

**R1-122** (minor) `analysis/report/14b-functions.qmd:1214`  
*Viewpoint:* student. *Evidence:* inspected (the chapter's own call at 933 to 938 passes bad_values = bad through dots). *Prior:* new. *Source:* D-data1-08.  
*Quote:* `rlang::abort(msg, class = "...", data = ...)`  
*Problem:* abort() has no `data` argument. Named fields go through `...`, as the chapter's own check_stratum() does with bad_values. The cheat sheet suggests a parameter name, and a student will then look for e$data rather than e$bad_values. The objective at 114 to 115 ('a data payload') reinforces the same reading. The point was flagged in voice-pass concerns and is unchanged.  
*Why it matters:* The cheat sheet is the part a student copies.  
*Fix:* `rlang::abort(msg, class = "...", field = value)`, with the note 'any named argument becomes a field of the condition'.


### `15-joins.qmd`

**R1-123** (minor) `analysis/report/15-joins.qmd:10`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* E-data2-28.  
*Quote:* failure shrinks the denominator, and the second corrupts the  
*Problem:* Duplicated rows do more than corrupt standard errors: they reweight the duplicated patients, so point estimates are biased too. The opening's summary understates the second failure.  
*Why it matters:* A student may think duplication is only a precision problem.  
*Fix:* '... and the second gives some patients extra weight, biasing the estimate and understating its standard error.'

**R1-124** (major) `analysis/report/15-joins.qmd:49`  
*Viewpoint:* student. *Evidence:* inspected (preface.qmd:233-252). *Prior:* new. *Source:* E-data2-10.  
*Quote:* and @sec-types for column types.  
*Problem:* 15-joins is a core chapter (week 6), and its 'You'll need' names @sec-types, which the preface lists outside the core (line 247). 16-graphics (core, week 7) asks the student to write a function and use `imap()` and `walk2()` (lines 558 to 615), taught in the functions chapter, which the preface lists in neither the core nor the non-core list. 17-missing (core, week 7) sends the student forward to @sec-analysis-plan-estimands (line 953) and builds cumulative exercise 6 on @sec-analysis-plan, which the core schedules in week 8.  
*Why it matters:* The prompt asks whether any core chapter depends on a non-core one. Here three do, and a one-quarter student meets estimands, purrr, and leading-zero types without the chapters that teach them.  
*Fix:* In 15, change the prerequisite to 'the leading-zero Pitfall below' and add one sentence on reading IDs as character (already at 457 to 458), dropping the dependency. In 16, add a two-line aside defining `imap()` and `walk2()` at line 560, or mark exercise 4 'needs the functions chapter'. In 17, add a three-sentence definition of 'estimand' and 'intercurrent event' at line 945 so the forward reference is optional, and mark exercise 6 'after @sec-analysis-plan'.

**R1-125** (major) `analysis/report/15-joins.qmd:319`  
*Viewpoint:* student. *Evidence:* inspected (dplyr installed vignette doc/two-table.html lines 544 to 548: the warning fires when 'Row 1 of `x` matches multiple rows in `y`' and 'Row 1 of `y` matches multiple rows in `x`'). *Prior:* new. *Source:* E-data2-05.  
*Quote:* Suppose each visit key is unique, and a patient appears twice in `demographics`  
*Problem:* The Pitfall says `left_join(visits, demographics)` with a duplicated demographics patient multiplies rows 'without a warning'. The join key is `patient_id`, not `visit_id`, and in the chapter's own `visits` fixture `patient_id` repeats (P001 and P002 have two visits each, line 291). A duplicated P001 in `demographics` makes the key repeat on both sides, so dplyr does warn about a many-to-many relationship. The silent case is a patient with a single visit, as in the Exercise 2 solution (lines 342 to 353), which is correct.  
*Why it matters:* The student is taught a wrong rule about when dplyr warns, in a chapter whose point is knowing exactly what each check catches. On their own data the student will see a warning the book said would not appear, or will trust silence where the rule does not apply.  
*Fix:* Rewrite the Pitfall: 'dplyr warns only when some key repeats on both sides. If `patient_id` is unique in `visits` (one row per patient) and duplicated in `demographics`, the join quietly returns an extra row for that patient. With several visits per patient, the same duplicate triggers the many-to-many warning instead. Either way, only `relationship = "many-to-one"` turns it into an error.'

**R1-126** (minor) `analysis/report/15-joins.qmd:437`  
*Viewpoint:* student. *Evidence:* inspected (15:286, 426-439). *Prior:* new. *Source:* E-data2-27.  
*Quote:* mutate(age_group = "50-70") |>  
*Problem:* The composite-key example assigns every patient to '50-70', including P002 aged 71 (line 286), so the join attaches the wrong reference range, and nothing in the text says the value is a placeholder. The worked example later derives `age_group` with `cut()` (line 678) in labels that do not match the reference table.  
*Why it matters:* A student copies a hard-coded join key in the chapter about keys that silently mismatch.  
*Fix:* Derive the band: `mutate(age_group = if_else(between(age, 50, 70), "50-70", NA_character_))`, and add a sentence noting that P002 then gets no reference range, which a right-hand `NA` count (checklist row 7) reveals.

**R1-127** (minor) `analysis/report/15-joins.qmd:835`  
*Viewpoint:* student. *Evidence:* verified (https://r4ds.hadley.nz/, accessed 2026-11-26: chapter 19 Joins, chapter 20 Spreadsheets). *Prior:* new. *Source:* E-data2-13.  
*Quote:* [@wickham2023r4ds] Chapters 19 and 20, the `dplyr` two-table  
*Problem:* R4DS 2e chapter 20 is 'Spreadsheets', not joins. Line 101 correctly cites chapter 19 alone. (The other R4DS chapter citations in my files are correct: 15b ch. 21 Databases; 16 chs. 1, 9, 11.)  
*Why it matters:* A pointer that sends the reader to the wrong chapter costs trust in the 'see R4DS for the generic tour' arrangement that decision 13 relies on.  
*Fix:* 'Chapter 19, the `dplyr` two-table verbs.'


### `15b-databases.qmd`

**R1-128** (minor) `analysis/report/15b-databases.qmd:112`  
*Viewpoint:* student. *Evidence:* inspected (15b:222-242, 338, 573-615). *Prior:* new. *Source:* E-data2-30.  
*Quote:* teach the subset of SQL (Structured Query Language) and of the R  
*Problem:* The first SQL the novice sees (224 to 234) combines table aliases, an inner join, `GROUP BY`, four aggregates, and `NULL` semantics in one statement; the clause order is explained only afterwards. Window functions appear as a single table row (338) and are then required in exercise 4. The prompt's reader has no SQL.  
*Why it matters:* The chapter is optional, but the readers who most need it (whose data live in a warehouse) are the ones who have not written SQL.  
*Fix:* Precede the first query with two one-clause queries (`SELECT arm, COUNT(*) FROM randomization GROUP BY arm`; then add the join with aliases explained), and give exercise 4 a worked `ROW_NUMBER() OVER (PARTITION BY ... ORDER BY ...)` example first.

**R1-129** (major) `analysis/report/15b-databases.qmd:483`  
*Viewpoint:* student. *Evidence:* inspected (lines 455-456, 467-479, 517-526). *Prior:* new. *Source:* E-data2-06.  
*Quote:* One row lost and one row gained leave a count that is off by one.  
*Problem:* The section 'Two errors that nearly cancel' (heading line 458) and the Pitfall at 495 to 503 claim the orphan patient 2433 is a lost row that partly offsets the duplicated row. But the expected count is the number of randomized patients, and 2433 'was never randomized' (line 455 to 456), so dropping it removes nothing from the comparison. The count is high by one because of the duplicate alone; the verification at 517 to 526 confirms this, since removing only the duplicate makes the count exact. One lost and one gained would cancel, not leave the count off by one (also flagged as open in docs/voice-pass-concerns.md, section 4). The reason given for dropping 2433 ('whose visit is not in `visits`', line 482) also differs from the reason at line 455.  
*Why it matters:* This is the chapter's main demonstration of why counts alone mislead. As written the arithmetic is wrong, and an attentive student will conclude the argument is wrong rather than the example.  
*Fix:* Rebuild the example so the two errors really interact: plant a randomized patient with no discharge NT-proBNP (a genuine lost row) beside the duplicate, so that the counts cancel exactly and `nrow()` passes; then show that the uniqueness audit and the anti-join from `randomization` to the result catch both. If the data are kept, retitle the section 'A duplicate the count catches and an orphan it cannot see' and rewrite line 482 to 484: 'The inner join kept the duplicated row for patient `0373`, so the count is one too high. The orphan `2433` never enters the count at all, since it was never randomized; only the anti-join finds it.'

**R1-130** (minor) `analysis/report/15b-databases.qmd:835`  
*Viewpoint:* student. *Evidence:* inspected (15b:51, 835, 908). *Prior:* new (open in docs/voice-pass-concerns.md, section 4). *Source:* E-data2-31.  
*Quote:* (@sec-apis). Run the query once, deliberately, and write the result  
*Problem:* The raw-data rule is attributed to @sec-apis here and at 908 but to @sec-acquisition in the chapter card (line 51). @sec-apis is outside the core. Hard-coded counts also remain: '163 unascertained outcomes' (246), '2,432' in the 16 figure caption (16:172), and 'Site A enrolled 701 patients' (02c:733), all open in the same concerns file.  
*Why it matters:* Inconsistent pointers and typed numbers are what Habit 10 forbids.  
*Fix:* Cite @sec-acquisition throughout; compute 163, 2,432, and 701 inline.


### `16-graphics.qmd`

**R1-131** (minor) `analysis/report/16-graphics.qmd:380`  
*Viewpoint:* student. *Evidence:* verified (grep -n -i 'coord_trans' /Library/Frameworks/R.framework/Versions/4.6/Resources/library/ggplot2/NEWS.md, line 129 under '# ggplot2 4.0.0': '`coord_trans()` was renamed to `coord_transform()`'). *Prior:* new (open in docs/voice-pass-concerns.md, section 2). *Source:* E-data2-11.  
*Quote:* `coord_trans(y = "log10")` they see raw values  
*Problem:* ggplot2 4.0.0 renamed `coord_trans()` to `coord_transform()`. The Pitfall (380) and the LLM prompt (1042) use the old name. The same release renamed `theme_set()` to `set_theme()` and `layer_data()` to `get_layer_data()` (old names kept for compatibility); the chapter teaches the old names in the setup, Exercise 2, and the cheat sheet (lines 1150, 1151).  
*Why it matters:* A student on current ggplot2 will meet the new names in the documentation and a deprecation path for the old one.  
*Fix:* Use `coord_transform(y = "log10")` at 380 and 1042, with a footnote: 'called `coord_trans()` before ggplot2 4.0'. Add one footnote noting `set_theme()` and `get_layer_data()` as the 4.0 names.

**R1-132** (minor) `analysis/report/16-graphics.qmd:802`  
*Viewpoint:* referee. *Evidence:* verified (https://www.w3.org/TR/WCAG22/, accessed 2026-11-26: W3C Recommendation, dated 12 December 2024, includes 1.4.3 at 4.5:1 and 1.4.11 at 3:1). *Prior:* new. *Source:* E-data2-12.  
*Quote:* minimums for level AA conformance [@w3c2018wcag21]  
*Problem:* The chapter cites WCAG 2.1 (2018). WCAG 2.2 is the current W3C Recommendation; the two success criteria cited are unchanged, so the advice holds but the citation is a version behind (also at 1165).  
*Why it matters:* Institutional accessibility policies now reference 2.2; a reader checking the citation finds a superseded version.  
*Fix:* Cite WCAG 2.2 and add 'unchanged from 2.1' after the criteria numbers.

**R1-133** (blocking) `analysis/report/16-graphics.qmd:823`  
*Viewpoint:* referee. *Evidence:* verified (grep -o -E 'Usual care +Home health[^"]{0,40}' analysis/report/_freeze/16-graphics/execute-results/html.json, output: Usual care Home health \n#>        2.25        5.19). *Prior:* new. *Source:* E-data2-01. Lead: Confirmed by the lead: the tracked freeze output for 16-graphics prints 2.25 and 5.19 (and 2.43 for the solution), while the prose at 823 reads 'Both arm colors clear 3:1'.  
*Quote:* Both arm colors clear 3:1 against the white panel background  
*Problem:* The chunk directly above (graphics-contrast, line 820) prints a contrast ratio of 2.25 for the Okabe-Ito orange `#E69F00` against white and 5.19 for the blue. The prose then says both clear the 3:1 graphical-object minimum of WCAG 1.4.11. The usual-care color fails. The figure checklist (line 973) and the accessibility section build on this claim, so the house palette is certified as accessible on a false premise.  
*Why it matters:* A student reads a number and a sentence that contradict each other, in the section whose whole message is 'check by computation, not by eye'. A referee or accessibility reviewer will catch it immediately.  
*Fix:* Replace lines 823 to 825 with: 'The blue clears 3:1 against the white panel background; the Okabe-Ito orange does not (about 2.3:1). Orange points and lines therefore need a second cue: the dodge position already separates the arms, and a darker outline or a shape per arm makes the marks themselves meet the minimum.' Add `stopifnot()` assertions on the computed ratios so the prose cannot drift from the output again, and add a `shape = arm` mapping (or `#D55E00`, vermillion, about 4:1) to the worked example. Update the Theme row of @tbl-figure-checklist accordingly.

**R1-134** (minor) `analysis/report/16-graphics.qmd:847`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (open in docs/voice-pass-concerns.md, section 5). *Source:* E-data2-29.  
*Quote:* Compute the contrast ratio of `"grey65"`, the fill used for  
*Problem:* Two exercises are numbered 6 (847 and cumulative 1085); exercise 6's solution chunk is labeled `soln-16-7` (855) and the cumulative one `soln-16-6`. In 15, exercise 3's solution is `soln-15-4` (499) and exercise 4's is `soln-15-3` (585). In 17, exercise 5's solution is `fig-soln-17-4` (1221). In 16, `@fig-bar-vs-points` and `@fig-trajectory` sit inside backticks at 736, 740, and 848, so they print as literal code, not links.  
*Why it matters:* The PDF answers filter and instructors key on these numbers; a student cannot follow a printed cross-reference.  
*Fix:* Renumber the 16 graphics-section exercise to 6 and the cumulative ones to 7 and 8; swap the 15 labels; relabel 17's to `fig-soln-17-5`; remove the backticks around the cross-references at 736, 740, and 848 (or write 'the bar-versus-points figure').

**R1-135** (major) `analysis/report/16-graphics.qmd:859`  
*Viewpoint:* student. *Evidence:* verified (grep -o -E 'grey65.{0,160}' analysis/report/_freeze/16-graphics/execute-results/html.json, output: [1] 2.434354 followed by this sentence). *Prior:* new. *Source:* E-data2-02.  
*Quote:* The ratio is a little above 3:1, so the bars themselves are legible  
*Problem:* The solution's own printed output is 2.43, below 3:1, and the prose says 'a little above 3:1'. The Check at lines 837 to 838 also says `contrast_ratio("grey80", "white")` 'is about 1.3'; applying the chapter's own formula by hand gives about 1.6 (grey80 is 204/255; relative luminance about 0.60; (1.05)/(0.65) = 1.6). That second value is inferred by hand computation, not executed.  
*Why it matters:* The exercise's intended lesson (a legible bar can still mislead) is inverted: the bar is not legible by the chapter's own standard, which actually strengthens the chapter's case against panel A. A student checking their answer against the key is told the wrong thing.  
*Fix:* Rewrite the solution: 'The ratio is about 2.4, below 3:1, so the gray bars fail the graphical-object minimum as well as misrepresenting the data. Passing the check would not have rescued them.' Change 'about 1.3' at line 838 to 'about 1.6', or better, execute that chunk so the number is computed.


### `17-missing.qmd`

**R1-136** (minor) `analysis/report/17-missing.qmd:89`  
*Viewpoint:* student. *Evidence:* verified (wc -w analysis/report/17-missing.qmd: 8703 words; 16-graphics 7382; 02c 6314). *Prior:* new. *Source:* E-data2-26.  
*Quote:* **Reading time.** About 30 minutes.  
*Problem:* At 8,700 words including code, with Rubin's rules, MMRM, reference-based imputation, and a two-dimensional tipping point, 17 cannot be read with understanding in 30 minutes; 16 (7,400 words) and 02c (6,300) claim 30 and 25 minutes. Chapter 17 shares week 7 of the core with 16, about 16,000 words together.  
*Why it matters:* Self-study readers and instructors plan time from these numbers; a week-7 student is set up to fall behind.  
*Fix:* State reading time as about 60 minutes for 17 and 45 for 16, and mark 'Reference-based multiple imputation' and 'Going further' as optional on a first reading.

**R1-137** (major) `analysis/report/17-missing.qmd:432`  
*Viewpoint:* referee. *Evidence:* inspected (17:1110-1121, 1149-1150, 1196-1201; 18-analysis-plan.qmd:1192-1208; R/hfhome.R:135, 150-160, 173-175). *Prior:* new. *Source:* E-data2-04. Lead: The same defect was found independently in 18-analysis-plan.qmd:1217 (F-repro-01); fix both together.  
*Quote:* That rules out MCAR in the strict sense and is consistent with MAR given area.  
*Problem:* The chapter argues that missingness is driven by residence (area) and is plausibly MAR given area, and at lines 669 to 672 states the rule 'Include in the imputation model every variable that predicts missingness'. The worked tipping-point analysis then imputes from each arm's overall risk (lines 1110 to 1121), so its delta = 1 cell is MAR given arm only, and the caption calls it 'MAR' (1149 to 1150). The verification at 1196 to 1201 confirms this cell reproduces the unadjusted complete-case contrast. SAP section 11 in 18 likewise labels the arm-only cell 'missing at random'. The analysis is unbiased in this draw only because the generator makes out-of-state status independent of risk (hfhome.R line 135 against the linear predictor at 151 to 156), a fact the student cannot see.  
*Why it matters:* The chapter teaches the student to condition on what predicts missingness and then does not, in the analysis that is the payoff of the chapter. The LLM prompt at 1072 to 1073 demands that a SAP 'Name the primary assumption and the variables it conditions on'; the worked example would fail its own criterion.  
*Fix:* Impute within arm by area strata (draw each arm-by-area cell's risk from its own beta posterior, multiply by delta, and aggregate over all randomized patients), and caption the (1, 1) cell 'MAR given arm and area'. Alternatively keep arm-only imputation and state the stronger assumption explicitly: 'The (1, 1) cell assumes missingness independent of the outcome given arm; that holds if area does not predict the outcome, which the observed patients can be checked for' and add that check (event risk by area among the ascertained). Make the same change in 18 section 11 so the two chapters agree.

**R1-138** (minor) `analysis/report/17-missing.qmd:666`  
*Viewpoint:* referee. *Evidence:* inspected (17:649-650). *Prior:* new. *Source:* E-data2-21.  
*Quote:* Imputation without `w` is close to unbiased here only because `y`, which is nearly `w`, is in the imputation model.  
*Problem:* Exercise 2 is meant to demonstrate the fourth row of @tbl-missing-mechanisms ('Unbiased, auxiliary in imputation model', implying biased without it). Because `w = y + noise`, missingness is MAR given `y`, so MI without `w` is unbiased, as the solution admits; the exercise never shows the case the table row warns about.  
*Why it matters:* The row that motivates the rule 'include every variable that predicts missingness' is the one row the chapter does not demonstrate.  
*Fix:* Make the auxiliary carry information about `x` that `y` and `z` do not, for example `w <- x + y + rnorm(n, sd = 0.5)`, so that MI without `w` is biased and MI with `w` recovers, and update the solution text and the predictions.

**R1-139** (minor) `analysis/report/17-missing.qmd:852`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (open in docs/voice-pass-concerns.md, section 3). *Source:* E-data2-20.  
*Quote:* `lambda` gives the proportion of total variance attributable to it.  
*Problem:* The definitions of `fmi` and `lambda` are nearly identical, so the student cannot tell them apart, and 'Values above 0.5' does not say which. Strictly, lambda is (1 + 1/M)B/T, and fmi adds a degrees-of-freedom adjustment. Line 839 also calls the (1 + 1/M) factor 'a finite-sample correction'; it corrects for a finite number of imputations M, not a finite sample.  
*Why it matters:* These are the two diagnostics the chapter asks the student to read, and the Check at 936 to 938 builds on fmi.  
*Fix:* '`lambda` is the share of the total variance T that comes from between-imputation variation, (1 + 1/M)B/T. `fmi` adjusts lambda for the degrees of freedom; with large M the two nearly agree. Values of either above 0.5 ...' and at 839: 'corrects for using a finite number of imputations'.

**R1-140** (major) `analysis/report/17-missing.qmd:948`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* E-data2-03.  
*Quote:* The same unrecorded value is not missing at all for a *hypothetical* estimand  
*Problem:* Under a hypothetical strategy (ICH E9(R1)) the value of interest for a patient who stopped treatment is the outcome had they continued. That value is never observed for this patient and must be estimated, typically under MAR given pre-event data (which is what the MMRM paragraph at 971 to 974 then says). The post-discontinuation value is irrelevant, but the target value is missing. Saying it is 'not missing at all' tells the student that the hypothetical strategy removes the missing-data problem, when it changes which data are missing and what assumption fills them.  
*Why it matters:* This is the sentence that connects the estimand framework to missing data for the student, and it is the one a pharmaceutical referee will mark first. It also contradicts the chapter's own MMRM paragraph.  
*Fix:* Replace lines 948 to 950 with: 'For a *hypothetical* estimand, which asks what would have happened had everyone stayed on treatment, the recorded value after stopping is not the one wanted; the wanted value is never observed for this patient, and the analysis must predict it from the data before the intercurrent event, usually under MAR.'

**R1-141** (minor) `analysis/report/17-missing.qmd:1026`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* E-data2-25.  
*Quote:* imputed <- impute(draws_obj,  
*Problem:* The display-only `rbmi` sketch stops at `impute()`; the `analyse()` and `pool()` steps that produce an estimate are missing, and `dat` and `dat_ice` are never constructed from `fev_data`. A reader cannot get from the sketch to a reference-based estimate.  
*Why it matters:* Reference-based imputation is the method the chapter says regulators often expect for treatment-policy estimands; a half pipeline is hard to finish from documentation alone.  
*Fix:* Add `ana_obj <- analyse(imputed, ancova, vars = ...)` and `pool(ana_obj)`, and two lines building `dat_ice` (one row per patient with `USUBJID`, `AVISIT` of the first missing visit, and `strategy = "JR"`).

**R1-142** (minor) `analysis/report/17-missing.qmd:1175`  
*Viewpoint:* PI. *Evidence:* inspected (17:1194-1201; 17:746-747; 16:413-414; 16:664-666). *Prior:* new. *Source:* E-data2-22.  
*Quote:* Under MAR (the cell at 1, 1) the result is inconclusive, as it is in  
*Problem:* Several prose claims about simulated or computed output are typed rather than asserted: the MAR cell being inconclusive (1175; the verification checks only the estimate and the benefit cells), mean imputation having 'the *widest*' standard errors (746 to 747 and the prerequisites answer at 1410 to 1412), patients who missed day 30 starting 'only slightly higher' (16:413 to 414), and the colour-distance conclusions (16:664 to 666). E-data2-01 and -02 show this pattern already producing false statements.  
*Why it matters:* Habit 10 ('Every number in the prose is computed') is the book's own rule, and these are the places it is not applied.  
*Fix:* Add one `stopifnot()` per claim to the existing Verification chunks, for example `grid$conclusion[grid$delta_usual == 1 & grid$delta_home == 1] == "Inconclusive"` and a check that the mean-imputation SE is the largest in each mechanism.

**R1-143** (minor) `analysis/report/17-missing.qmd:1215`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (open in docs/voice-pass-concerns.md, section 5). *Source:* E-data2-24.  
*Quote:* Vary $\delta$ over $(-1, 1)$ in steps of 0.25  
*Problem:* The open interval contradicts `seq(-1, 1, by = 0.25)` in the solution. More substantively, the exercise applies delta to a covariate that was deleted completely at random (line 1237), immediately after a section that teaches delta adjustment for missing outcomes in trials; nothing tells the student that a covariate delta is an MNAR-covariate sensitivity analysis, a different question. The figure alt text (1227 to 1229) also describes a curve shape that is not computed or asserted.  
*Why it matters:* The student practices the technique on a case unlike the one just taught and cannot tell why.  
*Fix:* Use '[-1, 1]'. Either move the exercise to a missing trial outcome with an active-arm shift, or add one sentence: 'Here delta asks how far the imputed covariate values would have to differ from MAR predictions before the coefficient changes sign.' Make the alt text generic or compute it.

**R1-144** (minor) `analysis/report/17-missing.qmd:1295`  
*Viewpoint:* PI. *Evidence:* inspected (REFACTOR-PLAN.md Part 13.6 row zzmesoimpute: 'MENTION (methods)', beside 'survreg, NADA2'). *Prior:* new. *Source:* E-data2-23.  
*Quote:* [^lod]: The in-house `zzmesoimpute` package provides a common  
*Problem:* The limit-of-detection paragraph names three methods but no community implementation; the only package named is the in-house one. Decision 5 and Part 13.6 require the community tool first (`survival::survreg` for censored maximum likelihood, `NADA2` for regression on order statistics), with the lab tool beside it and its validation status.  
*Why it matters:* Settled author-tool compliance: a reader without the `zz*` tools must be able to follow, and the footnote gives them nothing to install.  
*Fix:* 'Censored maximum likelihood is available in `survival::survreg()` with a left-censored `Surv()` outcome, and regression on order statistics in `NADA2`. The in-house `zzmesoimpute` package (@sec-lab-software; GitHub only, one maintainer) wraps these for multiplexed immunoassay data; its censored MLE agreed with `survreg` within 0.002 over 500 simulated datasets.'

**R1-145** (major) `analysis/report/17-missing.qmd:1309`  
*Viewpoint:* referee. *Evidence:* verified (https://resources.equator-network.org/reporting-guidelines/consort/consort-checklist.html, accessed 2026-11-26: CONSORT 2025 item 21c 'How missing data were handled in the analysis'; 22b losses and exclusions; 22a and 26 numbers analysed). *Prior:* new (Part 13 Gap 1 updated CONSORT in 25b, 18, 21, and 19 but not in 17). *Source:* E-data2-09.  
*Quote:* CONSORT 2010 [@schulz2010consort]  
*Problem:* The reporting table, dated 'as of 2026-10', still gives CONSORT 2010 items 13b and 16 and only footnotes that CONSORT 2025 renumbers. CONSORT 2025 (published 2025) is the current version and adds a dedicated missing-data item, 21c, which is exactly what this table exists to point to. Cumulative exercise 6 (line 1348) also asks for 'CONSORT 13b counts'.  
*Why it matters:* A student copying the table into a 2026 manuscript cites the wrong item numbers and misses the one item specifically about missing data.  
*Fix:* Replace the CONSORT rows with CONSORT 2025: 21c (how missing data were handled in the analysis), 22b (losses and exclusions after randomisation, by group, with reasons), and 26 (number included in each analysis and number with available data at the outcome time point), citing the 2025 statement as 25b does. Keep the STROBE rows. Change 'CONSORT 13b counts' in exercise 6 to '22b'.


### `02c-deident-practice.qmd`

**R1-146** (major) `analysis/report/02c-deident-practice.qmd:179`  
*Viewpoint:* referee. *Evidence:* inspected (02c:179-181, 272-275, 206-207, 996; R/hfhome.R:101, 106-107). *Prior:* new. *Source:* E-data2-08.  
*Quote:* set.seed(20260423)  
*Problem:* The Safe Harbor crosswalk is a permutation drawn with a fixed seed that is printed in the book, and the Cumulative exercise (line 996) requires a committed script whose output is byte-for-byte reproducible, which forces the seed into the script. Anyone with the published seed and the row order of the raw file can regenerate the mapping from `subject_id` to raw row position. In HF-HOME, `patient_id` is sequential in discharge-date order (hfhome.R lines 101, 106 to 107), so `subject_id` then reveals each patient's approximate discharge date, the very enrollment-order leak the chapter warns of at 206 to 207, and a date element Safe Harbor removes. 45 CFR 164.514(c)(2) also requires that the mechanism for re-identification not be disclosed. The per-patient date offsets (seed 20260424, line 272) are similarly regenerable from public code.  
*Why it matters:* The chapter teaches the student to keep the salt out of the repository (line 258 to 260) and then puts an equivalent secret, the seed, in it. A student following the cumulative exercise would commit a re-identification key.  
*Fix:* Treat the crosswalk and offsets like the salt: draw them once from an unseeded or secret-seeded source (for example `set.seed(as.integer(Sys.getenv("HFHOME_RELEASE_SEED")))`), save them outside the project as protected inputs, and have the release script read them. Reproducibility then comes from the stored crosswalk, not from a public seed. Add a Pitfall: 'A seed in a public script is not random to anyone who reads the script.' Revise the cumulative exercise's solution (998 to 1010) to match.

**R1-147** (minor) `analysis/report/02c-deident-practice.qmd:244`  
*Viewpoint:* referee. *Evidence:* inspected (quotation compared from memory with 45 CFR 164.514(b)(2)(i)(C); wording not re-fetched). *Prior:* new. *Source:* E-data2-19.  
*Quote:* Harbor removes 'any date element, including the year' that would  
*Problem:* The single-quoted phrase is presented as the regulation's words but is a paraphrase; the regulation reads 'all elements of dates (including year) indicative of such age'. The same quotation recurs in the prerequisites answer (line 1052 to 1053). The prerequisites answer 2 (line 1057) is also logically garbled: 'shared by at least one record, which is to say that at least one patient is alone' is a non sequitur, since every value is shared by at least one record.  
*Why it matters:* Students copy quotations into compliance documents.  
*Fix:* Quote the regulation exactly or drop the quotation marks. Rewrite answer 2: '1-anonymous means the smallest cell holds one record: at least one patient is alone on age, sex, and ZIP prefix.'

**R1-148** (minor) `analysis/report/02c-deident-practice.qmd:270`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* E-data2-18.  
*Quote:* salt <- Sys.getenv("HFHOME_SALT", "demo-salt-not-for-real-data")  
*Problem:* A student who copies the chunk into a real release script and forgets to set `HFHOME_SALT` gets a published salt with no error, which makes every link key regenerable from a list of MRNs. The LLM prompt's Check (line 376) tells the reader to search for a string literal assigned to the salt, and the book's own chunk would fail that check.  
*Why it matters:* A silent fallback is the 'plausible number' failure the book names as Habit 8.  
*Fix:* Show the production form and keep the fallback only for the book: `salt <- Sys.getenv("HFHOME_SALT"); if (!nzchar(salt)) stop("HFHOME_SALT is not set")`, with a note that the rendered book sets the variable in its build.

**R1-149** (minor) `analysis/report/02c-deident-practice.qmd:608`  
*Viewpoint:* referee. *Evidence:* inspected (internal contradiction with 02c:622-629 and 748-750); origin claim unverified. *Prior:* new. *Source:* E-data2-14.  
*Quote:* Each 'safe' is a separate control, and a breach of any one undoes the protection the other four provide.  
*Problem:* The sentence contradicts the chapter's own argument. Lines 622 to 629 say the other four safes allow data too sensitive for open release to be analyzed, and the Check answer (748 to 750) calls safe data 'the one safe that protects the data even when one of the other four fails'. In the framework the safes are jointly balanced: weakness in one is compensated by strength in others. Line 607 also says the framework was 'first set out by' Desai, Ritchie, and Welpton (2016); Ritchie's own accounts date it to work at the UK Office for National Statistics in the early 2000s (unverified; not checked on the web).  
*Why it matters:* The reader is given two incompatible models of how TRE controls combine, and the wrong one is stated first.  
*Fix:* 'Each safe is a separate control. They are set together: a less de-identified dataset can be made usable by stronger settings, people, and output checks, and no single safe is sufficient on its own.' Change 'first set out by' to 'set out in a widely cited form by', pending a check of the origin.

**R1-150** (minor) `analysis/report/02c-deident-practice.qmd:670`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* E-data2-16.  
*Quote:* A federated analysis cannot as easily do anything that needs a joint distribution across sites, such as an interaction between site and a patient-level covariate.  
*Problem:* A site-by-covariate interaction is the easiest federated quantity: each site fits its own slope locally and returns it. What is harder is a pooled patient-level model, and even that is routinely fitted by exchanging gradients or score and information summaries iteratively (distributed regression, DataSHIELD-style systems), never row-level data. The paragraph understates what federated analysis does and gives the wrong example.  
*Why it matters:* Data science readers in particular will know federated model fitting; the claim undercuts the section's credibility with them.  
*Fix:* 'A single pass of counts handles rates and fixed-effect pooling. A pooled regression needs several rounds, in which each site returns its score and information for the current coefficients; established systems do this without moving rows. Anything that needs rows from two sites together, such as matching patients across sites, does not federate.'

**R1-151** (major) `analysis/report/02c-deident-practice.qmd:860`  
*Viewpoint:* referee. *Evidence:* inspected (REFACTOR-PLAN.md decision 18; 17-missing.qmd:1175; 02c:845-846). *Prior:* new. *Source:* E-data2-07.  
*Quote:* home-health visits, consistent with the protective effect the trial was built to find.  
*Problem:* Two errors in one sentence. First, `arm` is randomized assignment, not 'home-health visits' received; the plan's Tier 1 register already flagged as-treated language for HF-HOME (Part 6, row 18). Second, decision 18 records that the canonical HF-HOME result is inconclusive (risk difference 2.6 points, 95% CI -1.0 to 6.0), and 17:1175 says so. Fixed prose interprets a computed odds ratio, with no interval, as 'consistent with the protective effect'. The same wording recurs in Exercise 5 (line 948). Also open in docs/voice-pass-concerns.md, section 6.  
*Why it matters:* The book teaches 'match the verb to the design' (Habit 11) and computed numbers (Habit 10); here a de-identification chapter quietly reports a positive trial result that the book's own SAP and capstone call inconclusive.  
*Fix:* Replace with: 'The real data give an odds ratio of [inline R: round(or_real, 2)] for assignment to home health (95% CI ...), computed inline with `confint()`. The naive synthesis gives ...'. Change 'for home-health visits' to 'for assignment to home health' at 859 and 948, and drop the interpretive clause.

**R1-152** (minor) `analysis/report/02c-deident-practice.qmd:907`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new (open in docs/voice-pass-concerns.md, section 3). *Source:* E-data2-15.  
*Quote:* It is a mathematically provable bound on how much that result could possibly have changed  
*Problem:* Differential privacy bounds the change in the probability distribution of the mechanism's output (the probability of any output changes by at most a factor of e to the epsilon), not the change in 'that result'. A noisy result can change a great deal between neighboring datasets; what is bounded is how much more likely one output is than another.  
*Why it matters:* The misstatement invites the student to read epsilon as an accuracy bound, the most common misunderstanding of the concept.  
*Fix:* 'It bounds how much the probability of any particular output can change when one record is added or removed: no output becomes more than e to the epsilon times more or less likely.'

**R1-153** (minor) `analysis/report/02c-deident-practice.qmd:1029`  
*Viewpoint:* referee. *Evidence:* inspected (02c:223, 1029). *Prior:* new. *Source:* E-data2-17.  
*Quote:* Assert no dates remain  
*Problem:* The Safe Harbor assertion `!any(vapply(d, inherits, logical(1), "Date"))` passes a `POSIXct` date-time column and any date stored as character (for example an unparsed `"2025-03-04"`), which are the common forms in raw extracts. It is presented in the cheat sheet as the guard against 'A date surviving Safe Harbor'.  
*Why it matters:* It is a structural check that can pass on a wrong release, the failure the chapter itself warns about at 504 to 513.  
*Fix:* Check `inherits(x, c("Date", "POSIXt"))` and add a pattern check over character columns, for example `!any(purrr::map_lgl(d, \(x) is.character(x) && any(grepl("^\\d{4}-\\d{2}-\\d{2}", x))))`.


### `part-4.qmd`

**R1-154** (minor) `analysis/report/part-4.qmd:16`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* F-repro-22.  
*Quote:* The last two chapters depend on the first but not on each other.  
*Problem:* 06-cloud does not depend on 11-quarto. Its prerequisites (06-cloud.qmd lines 53 to 55) are the shell and Docker chapters. It does depend forward on Part V: its simulation is defined by the HF-HOME SAP (06-cloud.qmd line 356, `@sec-analysis-plan-worked`), and cumulative exercise 7 (line 1437) uses `@sec-analysis-plan`. Chapter 18 in turn points back to 06's simulation section (18-analysis-plan.qmd line 667).  
*Why it matters:* A self-study reader planning a path, or an instructor dropping 06, gets the dependency wrong in both directions.  
*Fix:* 'The targets chapter builds on the Quarto chapter. The cloud chapter stands on its own (it needs the shell and Docker) and uses the HF-HOME design from @sec-analysis-plan, which a reader can take on trust or read first.'


### `11-quarto.qmd`

**R1-155** (major) `analysis/report/11-quarto.qmd:520`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* F-repro-06.  
*Quote:* The interim extract holds the patients randomized by the end of March 2025.  
*Problem:* The worked example has the analyst render 'HF-HOME: 30-day outcomes by arm' (line 482) from an interim extract through March 2025, reporting the event risk in each arm (lines 493 to 496). The debugging example (lines 1022 to 1039) repeats this with 'Observed 30-day risk by arm'. In the running study's own timeline (18-analysis-plan.qmd lines 807 and 1099), the SAP is locked on 2026-04-23, a year after this interim, in an open-label trial. The book's investigator-side analyst is therefore looking at comparative outcome data before the plan is fixed, which is the situation chapter 18 says turns every later choice into a researcher degree of freedom.  
*Why it matters:* A PI or referee who reads both chapters will see the running study break its own pre-specification rule. A student will learn that by-arm interim tables are routine.  
*Fix:* Either make the interim report pooled (overall event risk and ascertainment, no arm split) and say why in one sentence ('by-arm interim results go only to the data monitoring committee, @sec-analysis-plan'), or move the interim date after the database lock fixed in F-repro-05. The freeze lesson works the same with a pooled number.

**R1-156** (minor) `analysis/report/11-quarto.qmd:820`  
*Viewpoint:* referee. *Evidence:* verified (https://opensource.posit.co/blog/2026-03-05_pdf-accessibility-and-standards/, accessed 2026-11-26: 'This feature is new in the upcoming Quarto 1.9 release'; 'Currently LaTeX supports the newer UA-2 standard, and Typst supports the older UA-1 standard'). Whether Quarto 1.9 has since been released was not checked.. *Prior:* new. *Source:* F-repro-17.  
*Quote:* LaTeX-based PDF (the engine `quarto render --to pdf` uses by default) does not do that without extra configuration.  
*Problem:* The accessibility section treats tagged PDF as out of reach in Quarto's LaTeX pipeline and never names the option that produces it. As of March 2026, Quarto 1.9 adds `pdf-standard` (for example `ua-2` under LaTeX, `ua-1` under Typst), with veraPDF validation. The chapter also never mentions Typst as a PDF format (grep of 11-quarto.qmd for 'typst' returns nothing).  
*Why it matters:* The accessibility advice ('prefer HTML') stays sound, but a student who must deliver an accessible PDF to a journal or regulator is not told the one line that does it. The section will read as dated.  
*Fix:* After line 822, add: 'Since Quarto 1.9, `pdf-standard: ua-2` under `format: pdf` asks LaTeX for a tagged PDF/UA-2 file and validates it with veraPDF; under `format: typst`, `ua-1` is available. Check the current Quarto PDF documentation for support status.' Put the version in the dated tooling appendix (house rule 9).

**R1-157** (minor) `analysis/report/11-quarto.qmd:1295`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* F-repro-18.  
*Quote:* Commit `_freeze/` to Git so collaborators benefit from it.  
*Problem:* Prior context: new (listed open in docs/voice-pass-concerns.md section 4; still present). The quiz answer gives an unqualified instruction. The body (line 376, 'Commonly'; lines 386 to 393 on merge conflicts and unseeded chunks) and the worked example show that committed freeze output can be stale.  
*Why it matters:* A student who reads only the answer commits `_freeze/` and inherits the very staleness the chapter teaches against.  
*Fix:* 'Committing `_freeze/` lets collaborators and CI reuse results, at the cost of merge conflicts and of serving stale results after a data change; render the affected document after any data update.'


### `10b-targets.qmd`

**R1-158** (minor) `analysis/report/10b-targets.qmd:128`  
*Viewpoint:* referee. *Evidence:* unverified (reviewer knowledge that the targets manual describes the package as a Make-like pipeline tool and the successor to drake; the manual was not reopened). *Prior:* new. *Source:* F-repro-20.  
*Quote:* It is the R successor to GNU Make, designed around R objects rather than files.  
*Problem:* 'Successor' implies lineage. `targets` is Make-like and is the successor to the `drake` package, not to Make.  
*Why it matters:* It is a small inaccuracy, but the chapter later compares Make and targets in detail (lines 934 to 948), and the genealogy should be right.  
*Fix:* 'It is a Make-like pipeline tool for R, the successor to the `drake` package, designed around R objects rather than files.'

**R1-159** (minor) `analysis/report/10b-targets.qmd:955`  
*Viewpoint:* student. *Evidence:* unverified (existence and current API of `crew` and `crew.cluster` for SLURM dispatch from `targets` not checked on the web). *Prior:* new. *Source:* F-repro-21.  
*Quote:* It needs far less hand-written batch-script boilerplate than @sec-cloud shows for a bare job array.  
*Problem:* The chapter credits Snakemake with scheduler integration but never says that `targets` itself can run targets in parallel on local workers or SLURM through `crew` (`tar_option_set(controller = ...)`). The next chapter, 06-cloud, builds a hand-written job array and never mentions `targets`. The two adjacent Part IV chapters therefore teach two disconnected ways to run a simulation, and the part page (part-4.qmd line 10) presents them as a sequence.  
*Why it matters:* A student who has just learned `targets` will rewrite the job array by hand, losing the staleness tracking the previous chapter argued for.  
*Fix:* Add a short paragraph to 10b after line 960: 'Within `targets`, `tar_option_set(controller = crew::crew_controller_local(workers = 4))` runs independent targets in parallel; the `crew.cluster` package dispatches them to SLURM.' Add one sentence to 06 at line 482: 'If the simulation already lives in a `targets` pipeline, a `crew` controller replaces the hand-written array (@sec-targets).' Verify the current API before printing.

**R1-160** (minor) `analysis/report/10b-targets.qmd:1094`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* F-repro-19.  
*Quote:* and it guarantees that nothing stale survives.  
*Problem:* The quiz answer, and the body at lines 130 to 132 ('When `targets` reports that a target is up to date, the target reflects the current code and data'), make an unconditional guarantee. The chapter's own Pitfall (lines 518 to 528) and executed exercise 3 show the opposite for files read inside functions, globals, and options. Line 539 adds the environment. Answer 3 (lines 1108 to 1111) states the qualification, so the chapter contradicts itself within the same answer key.  
*Why it matters:* 'Guarantee' is the word a student will repeat to a PI, and the Pitfall shows it is false under a common coding habit.  
*Fix:* Line 1094: 'and, for every dependency it can see, nothing stale survives.' Lines 130 to 132: '... the target reflects the current code and data that `targets` tracks: functions, other targets, and files declared with `format = "file"`.'


### `06-cloud.qmd`

**R1-161** (minor) `analysis/report/06-cloud.qmd:3`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* new. *Source:* F-repro-16.  
*Quote:* A doctoral student submitted a simulation study to the university  
*Problem:* The opening is written as a reported incident ('A doctoral student ... By morning ... 169 files'), with specific counts but no source. The 10b and 11 openings are clearly hypothetical scenarios ('Suppose', 'You re-ran'). This one reads as fact.  
*Why it matters:* A skeptical PI who asks 'whose student?' finds nothing. Unsourced specifics weaken the book's otherwise careful evidence discipline.  
*Fix:* Mark it as a composite in one clause ('A composite of cases the authors have seen: a doctoral student ...'), or recast it in the second person, as 10b does.

**R1-162** (minor) `analysis/report/06-cloud.qmd:574`  
*Viewpoint:* referee. *Evidence:* unverified (from the reviewer's knowledge of Morris, White, and Crowther 2019; the paper was not reopened). *Prior:* new. *Source:* F-repro-12.  
*Quote:* estimand is the test's rejection probability  
*Problem:* The ADEMP sketch makes the rejection probability the estimand and the empirical rejection rate the performance measure, which conflates E and P. Morris et al. name the E element 'estimands and other targets'. For a study of a test, the target is the null hypothesis, or the risk difference the test concerns, and power is the performance measure. The definition at line 558 gives only 'Estimands'.  
*Why it matters:* ADEMP's value is keeping estimand and performance measure distinct, and this is the book's only worked ADEMP sketch.  
*Fix:* Line 558: '**E**stimands and other targets'. Lines 573 to 576: 'The target is the null hypothesis of no difference in 30-day risk (the estimand behind it is the risk difference, 0.05 under the alternative); the method is `prop.test()`; the performance measure is power, estimated by the empirical rejection rate with its MCSE.'

**R1-163** (minor) `analysis/report/06-cloud.qmd:585`  
*Viewpoint:* student. *Evidence:* verified (pdftotext of analysis/report/_book/Biostatistics-Practicum.pdf, line 33555 of the extracted text: 'erage, from a finite number of replicates, r‘nsim’‘. Like any estimate from'). *Prior:* new. *Source:* F-repro-13.  
*Quote:* coverage, from a finite number of replicates,  
*Problem:* Prior context: new (listed open in docs/voice-pass-concerns.md, section 2; still present). The inline markup that follows this phrase is malformed, and the published PDF prints a stray 'r', 'nsim' in curly quotes, and a stray backtick at the point where the symbol n_sim is first defined.  
*Why it matters:* The symbol is used in every MCSE formula that follows. A novice cannot tell what was meant.  
*Fix:* Replace the malformed span with '$n_{\text{sim}}$'.

**R1-164** (minor) `analysis/report/06-cloud.qmd:625`  
*Viewpoint:* PI. *Evidence:* verified (grep -rl -i zzrctsim over the repository, --include='*.qmd' '*.md' '*.R' '*.yml' '*.py': only REFACTOR-PLAN.md and docs/review-1/raw/BRIEF.md; git log -S zzrctsim: only e584ec8 and e77336d, both plan commits). *Prior:* new. *Source:* F-repro-11.  
*Quote:* The loop below is deliberately plain. It uses base R and no package beyond what every R installation ships.  
*Problem:* Prior context: new (decision 22 recorded but not implemented). Special duty. Decision 22 (REFACTOR-PLAN.md line 2768) and 13.6 (lines 3166, 3223 to 3228) call for the Gap 14 section to present a hand-written ADEMP loop first, report MCSE with a helper, cross-check against `rsimsum`, and then show zzrctsim as a tested alternative. The section exists (lines 539 to 746) with the hand loop and MCSE formulas, but zzrctsim appears nowhere in the book source. `rsimsum`, the community tool the plan names as the comparator, is also never mentioned, so the section has no community tool for the 'community tool first' rule to apply to. The plan's own precondition, the rsimsum cross-check of zzrctsim's MCSE formulas, is not recorded as done. The plan still lists the feature as decided.  
*Why it matters:* The book has not breached decision 5. Rather, the plan and the book disagree on a recorded decision, and a self-study reader is not pointed to the standard package for simulation-study summaries.  
*Fix:* Add two sentences after line 692: 'For more than a few measures, `rsimsum` [cite] computes these performance measures and their MCSEs from a long-format results table, and `simhelpers` is an alternative.' Then either implement the zzrctsim paragraph (150 to 300 words, after rsimsum, with authorship disclosed and the agreement shown as computed output) once the cross-check is done, or record in REFACTOR-PLAN.md that decision 22's zzrctsim half is withdrawn or deferred.

**R1-165** (blocking) `analysis/report/06-cloud.qmd:671`  
*Viewpoint:* referee. *Evidence:* verified (pdftotext of the tracked analysis/report/_book/Biostatistics-Practicum.pdf, extracted lines 33663 to 33664: 'the estimated bias is 0.0066 (Monte Carlo standard error 0.0024), consistent with an unbiased estimator at this precision'; the same values in analysis/report/_freeze/06-cloud/execute-results/html.json, whose last commit, 9fee260, is also the last commit of 06-cloud.qmd). *Prior:* new. *Source:* F-repro-09. Lead: Confirmed by the lead in the text of the PDF rendered at HEAD on 2026-11-26: 'estimated bias is 0.0066 (Monte Carlo standard error 0.0024), consistent with an unbiased estimator'. The numbers are inline R; the verdict is typed prose, which is how it drifted.  
*Quote:* consistent with an unbiased estimator at this precision.  
*Problem:* The stored output reports an estimated bias of 0.0066 with an MCSE of 0.0024, which is about 2.75 MCSEs from zero. The fixed prose says this is 'consistent with an unbiased estimator'. Six lines later (lines 676 to 678) the chapter states the rule 'A value several MCSEs away from 0.95 would be evidence of a real problem with the method, not simulation noise'. Applied to bias, that rule would flag the difference of two sample proportions, which is exactly unbiased. The chapter's interpretation contradicts its own output, and the rule it teaches would misfire on this very example. The verdict is typed prose over computed numbers (Habit 10 in spirit).  
*Why it matters:* This is the only worked MCSE interpretation in the book. A student will learn to read a 2.75-MCSE deviation as noise in one place and as a defect in another, with no principle to reconcile them.  
*Fix:* Compute the ratio inline (`bias_hat / mcse_bias`) and write the interpretation conditionally. Better, use the result: 'The estimate is 2.7 MCSEs from zero, yet this estimator is exactly unbiased (E[p1_hat - p2_hat] = p1 - p2). With several performance measures per scenario, and several scenarios, deviations of this size arise by chance. Judge a method against MCSEs with that multiplicity in mind, and confirm a suspected bias with a fresh seed and more replicates before calling it real.' Revise the 'several MCSEs' rule at 676 to match.

**R1-166** (minor) `analysis/report/06-cloud.qmd:722`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* F-repro-15.  
*Quote:* Using `sim_one_trial()` above, increase `n_sim` to 10,000  
*Problem:* Prior context: new for 06; for 11 and 10b, listed open in docs/voice-pass-concerns.md section 5 and still present. Exercise numbering is broken in three of my files. In 06 the simulation-study exercise is numbered 1 (line 722), after exercises 1 to 3 (lines 208, 487, 492), so there are two exercise 1s. In 11-quarto.qmd exercise 10 (line 856) precedes exercise 6 (line 954). In 10b-targets.qmd the cumulative exercises 7 and 8 (lines 1053, 1059) reuse the numbers of exercises 7 (line 909) and 8 (line 1021).  
*Why it matters:* Instructors assign by number, and the PDF answers filter and the Instructor Guide refer to exercise numbers.  
*Fix:* Renumber sequentially: 06 line 722 becomes 4 and later exercises shift; 11 line 856 becomes 6 and later ones shift; 10b lines 1053 and 1059 become 9 and 10. Add a pre-render check that exercise numbers in each chapter increase strictly.

**R1-167** (minor) `analysis/report/06-cloud.qmd:1026`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* F-repro-14.  
*Quote:* my-analysis-image:v1.0  
*Problem:* The launch walkthrough installs Docker, clones the repository, and runs `my-analysis-image:v1.0`, but never builds or pulls that image. A fresh instance does not have it, so `docker run` fails with an image-not-found or pull-access error. The worked example (lines 1361 to 1364) hides the same step inside an unshown `bootstrap.sh`, which is the script most likely to fail.  
*Why it matters:* A student following the steps exactly hits an error at the last command, and the chapter gives no recovery path.  
*Fix:* Insert `docker build -t my-analysis-image:v1.0 .` after `cd project`, or `docker pull ghcr.io/you/analysis:v1.0` to match the cluster example at line 298. Show `bootstrap.sh` in full (about 15 lines, with `set -euo pipefail` and the `trap`), since it is the part of the worked example that carries the chapter's lessons.

**R1-168** (major) `analysis/report/06-cloud.qmd:1087`  
*Viewpoint:* referee. *Evidence:* verified for the premise (https://www.law.cornell.edu/cfr/text/45/164.514, accessed 2026-11-26, paragraph (a): information that meets the standard 'is not individually identifiable health information', so it is not PHI). That the BAA requirement attaches only to PHI is the reviewer's reading of the business-associate definition in 45 CFR 160.103, which was not opened (unverified). The HHS cloud-computing guidance page returned HTTP 403.. *Prior:* new. *Source:* F-repro-10. Lead: Downgraded from blocking by the lead: the answer over-requires a safeguard, so acting on it costs effort but does not cause harm.  
*Quote:* re-identification risk is why the DUA and the BAA exist at all.  
*Problem:* The Check asks about data 'de-identified under Safe Harbor' (line 1065). Its second reason (lines 1078 to 1083) says HIPAA requires a Business Associate Agreement for a cloud provider handling PHI. That is true, but Safe Harbor de-identified data are not PHI, so the BAA requirement does not apply to the scenario posed. The third reason then attributes the BAA to residual re-identification risk. A BAA governs a covered entity's or business associate's disclosure of PHI to a vendor. It has nothing to do with de-identified data. The correct answer is that the DUA, the IRB protocol, and institutional policy may still forbid the cloud, and that HIPAA applies only if the data are in fact still PHI (for example, if dates or a re-identification code remain).  
*Why it matters:* A student, or a compliance officer reading over the student's shoulder, will take away a wrong account of when a BAA is needed. That account would either block legitimate work or, inverted, suggest that a BAA covers de-identified data handling.  
*Fix:* Replace the second and third paragraphs with: 'The second is regulatory, and it turns on whether the data are still PHI. Data de-identified under Safe Harbor are not PHI, and HIPAA's Business Associate Agreement requirement does not apply to them. If any identifier remains (a full date, a ZIP code, a code derived from the MRN), the data are PHI, and a cloud provider can hold them only under a BAA that covers your institution's account. The third is residual risk: de-identified is not anonymous, which is one reason DUAs restrict where data go even after de-identification.' Have the compliance second reader (house rule 14) confirm.


### `part-5.qmd`

**R1-169** (minor) `analysis/report/part-5.qmd:12`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* F-repro-23.  
*Quote:* a Git tag to show that the plan preceded the data.  
*Problem:* The part page promises what chapter 18's own Check denies. 18-analysis-plan.qmd lines 856 to 860 say a local tag proves 'what, not when', and that timing comes from a pushed tag and an external, dated record.  
*Why it matters:* A referee reads the part page first, and the overclaim undercuts the chapter's careful position.  
*Fix:* '... and pushes a Git tag, with an external dated record, so that a reader can check that the plan preceded the data.'


### `18-analysis-plan.qmd`

**R1-170** (major) `analysis/report/18-analysis-plan.qmd:54`  
*Viewpoint:* student. *Evidence:* inspected (preface.qmd lines 233 to 249 list 02c, `@sec-deident-practice`, as outside the core). *Prior:* new. *Source:* F-repro-07.  
*Quote:* @sec-deident-practice for the de-identified release a data-sharing  
*Problem:* Chapter 18 is a core chapter (week 8 of the preface's one-quarter path), but its prerequisites name the non-core 02c chapter. Its DMSP Verification (lines 1431 to 1432 and 1461 to 1462) depends on `@sec-deident-worked`, the 02c worked example. The Pitfall at line 332 also sends the reader to the non-core `@sec-team-science` for the immortal-time trap. A one-quarter student meets the DMSP release logic without the chapter that builds the release.  
*Why it matters:* The prompt asks whether any core chapter depends on a non-core chapter. This one does, and on a compliance topic where a missing prerequisite causes real errors.  
*Fix:* Either add 02c to the core (and drop or demote another chapter), or change line 54 to cite only `@sec-deident` (02b, core). Rewrite the Verification so that it needs only the Safe Harbor identifier list from 02b, with 02c named as optional further reading. Define immortal time in one sentence at line 332 instead of relying on the 03 reference.

**R1-171** (minor) `analysis/report/18-analysis-plan.qmd:124`  
*Viewpoint:* student. *Evidence:* verified (grep of stored output in analysis/report/_freeze/18-analysis-plan/execute-results/html.json: false_positive 0.042 at 0 choices, 0.241 at 4 choices; freeze directory and .qmd last changed together in 9fee260). *Prior:* new. *Source:* F-repro-24.  
*Quote:* together inflate the false-positive rate from 5% to about 60%.  
*Problem:* The chapter cites Simmons et al.'s 60% for four degrees of freedom and then runs its own four-choice simulation, which gives 4% rising to 24%. The text never reconciles the two. Simmons et al. included optional stopping and different forks, which this simulation does not.  
*Why it matters:* A careful student sees 60% and 24% for 'four choices' and concludes that one figure is wrong.  
*Fix:* After the inline result at lines 201 to 204, add: 'Simmons et al. reach about 60% because their four choices include optional stopping (adding participants after peeking) and dropping a condition, which inflate the rate more than the milder forks simulated here. The size of the inflation depends on the forks; its direction does not.'

**R1-172** (minor) `analysis/report/18-analysis-plan.qmd:207`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* F-repro-27.  
*Quote:* It is the only instrument that distinguishes the two situations  
*Problem:* Prior context: new (listed open in docs/voice-pass-concerns.md section 4; still present). The 'two situations' have no antecedent in the paragraph or the simulation above it.  
*Why it matters:* The sentence states the chapter's thesis, and a novice cannot parse it.  
*Fix:* 'It is the only instrument that distinguishes, after the fact, an analysis chosen before the data were seen from one chosen because of them.'

**R1-173** (minor) `analysis/report/18-analysis-plan.qmd:391`  
*Viewpoint:* student. *Evidence:* inspected (G-instructor-guide.qmd line 929: 'SAP skeleton is planned'). *Prior:* new. *Source:* F-repro-25.  
*Quote:* downloadable SAP skeleton with these sections will accompany the book.  
*Problem:* The chapter promises a resource that does not exist, in future tense, in reader-facing prose.  
*Why it matters:* Self-study readers look for it, and the promise ages badly.  
*Fix:* Delete the sentence, or publish the skeleton (a .qmd with the 13 section headings of tbl-sap-sections and the Gamble item numbers as comments) in the companion repository and link it.

**R1-174** (major) `analysis/report/18-analysis-plan.qmd:443`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* fix for Finding 25 incomplete. *Source:* F-repro-03.  
*Quote:* One that says 'multivariable logistic regression of 30-day readmission or death on randomized arm  
*Problem:* Prior context: Part 6 Tier 1 '18:520-530' recorded 'conditional OR called marginal'. The fix was made in the worked SAP (lines 1167 to 1177) but not in the teaching examples. The chapter's model of an adequately specific SAP sentence ('Aim for the second', line 448) names a multivariable logistic regression and stops there. It never names the population-level summary or how the arm coefficient becomes it. The model methods paragraph at lines 686 to 690 ('The primary analysis was a multivariable logistic regression ... pre-specified') and the Check at line 744 ('You pre-specified a primary logistic regression') do the same. The chapter's own estimand table (line 240) and worked SAP (lines 1134 to 1136, 1167 to 1177) say the estimand is a marginal risk difference and that the logistic coefficient 'is not the estimand'. Its LLM prompt criterion (line 1286) requires that 'the population-level summary matches the estimator'. The exemplars fail that criterion.  
*Why it matters:* Students copy the short exemplar, not the long SAP. They will learn that naming a model is a full specification, which is the conditional-versus-marginal error the plan recorded as Tier 1.  
*Fix:* Rewrite the exemplar at 443 to 447 to end '... with the marginal risk difference (usual care minus home health) obtained by standardization over all randomized patients, 95% bootstrap CI, two-sided alpha 0.05'. Change the methods sentence at 686 to 'The primary estimate was a covariate-adjusted marginal risk difference, obtained by standardization from a logistic regression on randomized arm ...'. Change line 744 to 'a primary covariate-adjusted analysis'.

**R1-175** (minor) `analysis/report/18-analysis-plan.qmd:516`  
*Viewpoint:* PI. *Evidence:* inspected (REFACTOR-PLAN.md 13.6: zzpower verdict 'MENTION', and the rule that a tool failing the tested-and-trusted bar 'gets at most a sentence'; renv.lock records zzpower from GitHub). *Prior:* new. *Source:* F-repro-08.  
*Quote:* The in-house `zzpower` package is one further option.  
*Problem:* The community tool is taught first and the GitHub and review status is disclosed, so decision 5 is met in form. However, zzpower appears in two executed chunks (lines 522 to 532, 593 to 608) and a paragraph describing its return structure (lines 585 to 591), which goes beyond the 13.6 verdict for a package whose tests 'exercise pwr, not zzpower'. 'In-house' does not tell the reader that the book's authors wrote it. Disclosure at the point of use is the settled requirement. A reader without zzpower gets an error in the exercise 2 solution chunk.  
*Why it matters:* The skeptical PI reads two executed calls to the author's own package in the core SAP chapter as promotion. A self-study reader who copies the solution hits a missing-package error.  
*Fix:* Cut the `sap-power-calc` chunk and the `soln-18-1-zzpower` chunk and paragraph. Keep one sentence: 'zzpower, a GitHub-only package written by this book's authors, offers a Shiny interface to the same calculations; it has not been externally reviewed, and its answers should be cross-checked against `stats` (Appendix E).' Alternatively, wrap both chunks in `eval: !expr requireNamespace('zzpower', quietly = TRUE)`, as 10b does for `targets`, and add the authorship clause.

**R1-176** (major) `analysis/report/18-analysis-plan.qmd:525`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* fix for Finding 29 incomplete. *Source:* J-cross-05.  
*Quote:* library(zzpower)  
*Problem:* Two executed chunks (`sap-power-calc` at 521-531 and `soln-18-1-zzpower` at 591-605) attach `zzpower`, a GitHub-only in-house package, in a core chapter. The chapter's library list (52-61) omits it, so a reader running the code fails at line 525 with no warning. Plan 13.6 rated zzpower MENTION ('at most a sentence'), not a featured alternative. 08-renv.qmd:324 also displays the book's lockfile entry for zzpower without saying it is in-house.  
*Why it matters:* The prompt requires that a reader without zz tools can follow every chapter; this is the one place where following the chapter breaks, and a pharma referee will read executed in-house code in a SAP chapter as an endorsement.  
*Fix:* Make both chunks display-only (`eval: false`) with a one-line note 'requires the in-house `zzpower`, @sec-lab-software', or cut them to a sentence per plan 13.6. In 08-renv:324 add 'the in-house `zzpower` (@sec-lab-software)'.

**R1-177** (major) `analysis/report/18-analysis-plan.qmd:632`  
*Viewpoint:* referee. *Evidence:* verified (grep of stored chunk output in analysis/report/_freeze/18-analysis-plan/execute-results/html.json: clusters 55, 9, and 4 for small, medium, and large effects; the freeze directory and the .qmd were last changed in the same commit, 9fee260, per git log -1 on each). *Prior:* new. *Source:* F-repro-04.  
*Quote:* ceiling(ceiling(total * deff) / m)  
*Problem:* Part 6 item '18:711 undefined n_cluster_adj' was fixed. This is a different defect in the rewritten solution. The exercise 2 solution computes the cluster count for both arms together, so its answers are 55 and 9 clusters. Neither can be split 1:1. For the large effect it reports 4 clusters, which is 2 practices per arm. With so few clusters, the design-effect formula, which rests on a normal approximation with many clusters, does not hold. A cluster trial with 2 clusters per arm cannot be analyzed at the nominal level. The prose (lines 644 to 649) warns that recruitment is by cluster but says nothing about the minimum number of clusters or the small-sample correction.  
*Why it matters:* The worked key for a sample-size exercise gives numbers a referee would reject outright. The cumulative exercise 6 (line 1547) then tells the student to reuse this table in a SAP.  
*Fix:* Compute clusters per arm, `clusters_per_arm = ceiling(per_arm * deff / m)`, and report twice that. Add one paragraph: 'With fewer than about 10 to 15 clusters per arm the normal approximation behind the design effect is unreliable. Add a cluster per arm, as Hayes and Moulton recommend, or plan a t-based analysis with cluster-level degrees of freedom. The large-effect row (2 per arm) is not a feasible cluster trial.' Cite the source for the rule of thumb (the citation was not checked by this reviewer).

**R1-178** (major) `analysis/report/18-analysis-plan.qmd:807`  
*Viewpoint:* referee. *Evidence:* inspected (randomization.csv first row dated 2024-02-01; SAP version line 1099 'locked 2026-04-23'). *Prior:* new. *Source:* F-repro-05.  
*Quote:* SAP locked at data access 2026-04-23  
*Problem:* The chapter uses one tag for two events. Line 804 says 'Tag the moment of data lock'. Figure 'fig-sap-timeline' (lines 765 to 789) places the tag before 'Data lock and unblinding'. Rules of thumb item 1 (line 1529) says to tag 'before data access'. The tag message records 'locked at data access'. The worked SAP is dated 2026-04-23, more than two years after the running study's first randomization (2024-02-01). SAP section 3 (line 1140) calls HF-HOME open-label, so 'unblinding' (lines 784, 817 to 819) has no clear meaning, and by-arm outcome data accrue during the trial. The tag name also varies: `sap-v1.0` in the figure and the Check (lines 783, 851), `sap-v1.0-locked` in the code, the LLM prompt, and the cheat sheet (lines 718, 807, 1567).  
*Why it matters:* The chapter's thesis is that a dated plan precedes the data. The running study shows a plan finalized long after enrollment, in an open-label trial, and the student cannot tell which event the tag is supposed to date.  
*Fix:* Separate the two events. Tag `sap-v1.0` when the SAP is finalized, before first randomization, or at the latest before any comparative outcome data are seen, and date the worked SAP accordingly (for example 2024-01). Tag `data-lock` at database lock (2026-04-23). Add two sentences on open-label trials: the SAP must be final before anyone involved in the analysis sees outcome data by arm, and interim by-arm summaries go only to an independent data monitoring committee. Use one tag name throughout.

**R1-179** (major) `analysis/report/18-analysis-plan.qmd:819`  
*Viewpoint:* referee. *Evidence:* verified (https://www.law.cornell.edu/cfr/text/42/11.48, accessed 2026-11-26: paragraph (a)(5), within 'clinical trial results information', requires 'A copy of the protocol and the statistical analysis plan (if not included in the protocol), including all amendments'; NLM Results Database training slides, https://www.nlm.nih.gov/oet/ed/ct/prs_ttt/5_document/Document_Upload_Introduction.pdf, accessed 2026-11-26: 'Full Protocol and Statistical Analysis Plan (SAP) required with results information'). Whether the registration system accepts a voluntary SAP upload before results was not checked.. *Prior:* new. *Source:* F-repro-02.  
*Quote:* deposit the locked SAP at the trial registry (ClinicalTrials.gov, ANZCTR, ISRCTN) at the time of registration.  
*Problem:* Under 42 CFR 11.48(a)(5), the protocol and SAP are required on ClinicalTrials.gov as part of results information, after the trial. The registration data elements are the outcome measures, not the SAP. The chapter's own prerequisites answer (lines 1596 to 1599) says this correctly ('submit the SAP to ClinicalTrials.gov with their results'), so the chapter contradicts itself. The argument at lines 864 to 866 ('The registry deposit is stronger still, since ClinicalTrials.gov records a submission date you cannot edit') and the repository comment at line 797 ('rendered version submitted to ClinicalTrials.gov') assume a SAP deposit at registration that the regulation does not require and that is not standard practice. A SAP uploaded with results timestamps nothing about pre-specification. The ANZCTR and ISRCTN mechanics were not checked.  
*Why it matters:* The chapter's central mechanism for making pre-specification credible rests on a registration step that is not part of the required record. A pharma referee will mark the sentence as wrong as written.  
*Fix:* Replace lines 819 to 822 with: 'For trials, the registry entry fixes the primary and secondary outcome measures at registration. On ClinicalTrials.gov the protocol and SAP themselves are uploaded with the results (42 CFR 11.48(a)(5)), so the upload does not date the SAP. To date the SAP before unblinding, deposit it with a time-stamped archive (OSF registration or a Zenodo DOI), or publish it as a SAP article in a journal such as Trials, and cite that record in the registry entry.' Adjust lines 864 to 869 so that the dated archive, not the ClinicalTrials.gov upload, is the external timestamp for the SAP.

**R1-180** (major) `analysis/report/18-analysis-plan.qmd:1217`  
*Viewpoint:* referee. *Evidence:* verified (ICH E9(R1) Step 4 text, https://database.ich.org/sites/default/files/E9-R1_Step4_Guideline_2019_1203.pdf, accessed 2026-11-26, A.5.2.1: sensitivity analyses 'focused on the same estimand' investigate 'the assumptions that underpin the main estimator'; A.5.2.2: 'altering multiple aspects of the main analysis simultaneously can make it challenging to identify which assumptions ... are responsible'); the SAP text itself inspected. *Prior:* fix for Finding 25 incomplete. *Source:* F-repro-01. Lead: The same defect was found independently in 17-missing.qmd:432 (E-data2-04); fix both together.  
*Quote:* risk difference is computed over all randomized  
*Problem:* Prior context: Part 6 Tier 1 row '18:520-530, 288-292' and decision 20 rewrote the tipping-point rule as two-dimensional, but did not align it with the primary estimator. The primary analysis (SAP section 8, lines 1162 to 1177; section 11, lines 1194 to 1199) is a covariate-adjusted logistic model standardized by g-computation, with a percentile bootstrap CI, and is valid under MAR given arm and the adjustment covariates. The tipping-point sensitivity analysis (lines 1201 to 1228) instead imputes from each arm's beta posterior with no covariates, computes the unadjusted risk difference, and pools by Rubin's rules. Line 1207 then labels the anchor cell 'delta_U = delta_H = 1 is missing at random, MAR'. That cell is MAR given arm only, which is a different and stronger assumption than the primary analysis makes. Because estimator, assumption, and interval method all differ, the anchor cell need not reproduce the primary result. Lines 1223 to 1226 then promise to 'name every combination whose classification differs from that of the primary analysis'. A difference at delta = (1, 1) would then reflect the change of estimator, not any departure from MAR.  
*Why it matters:* E9(R1) A.5.2 asks that a sensitivity analysis vary the assumptions of the main estimator while targeting the same estimand, and warns against changing several aspects at once. This grid changes the covariate model, the interval method, and the missing-data assumption together. A student copying this SAP will produce a tipping-point grid that does not pass through the primary estimate, and a regulatory reviewer will ask why.  
*Fix:* In section 11, impute the unascertained outcomes from the section 8 outcome model (predicted risk given arm and covariates), multiply by delta on the odds or risk scale, then apply the same standardization to each completed dataset. State: 'At delta_U = delta_H = 1 the procedure reproduces the primary estimate (MAR given arm and covariates), up to Monte Carlo error.' Change the label at line 1207 accordingly. If the unadjusted version is kept for simplicity, say so explicitly and compare classifications with an unadjusted primary, not the adjusted one.

**R1-181** (minor) `analysis/report/18-analysis-plan.qmd:1303`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* new. *Source:* F-repro-26.  
*Quote:* application, two years before the first dataset exists  
*Problem:* Prior context: new (listed open in docs/voice-pass-concerns.md section 4; still present). The sentence reads as a general NIH rule, but it fits only one project timeline. Some awards generate data within months.  
*Why it matters:* A PI will spot the overgeneralization in a section about precise, checkable statements.  
*Fix:* '... is due with the grant application, often long before the first dataset exists (for HF-HOME, two years) ...'.


### `20-testing.qmd`

**R1-182** (minor) `analysis/report/20-testing.qmd:54`  
*Viewpoint:* student. *Evidence:* inspected (preface.qmd:233-250 lists 20-testing in core week 9 and 14-types outside the core). *Prior:* new. *Source:* G-practice-27.  
*Quote:* @sec-types for dates and coded values  
*Problem:* A core chapter (testing, week 9) lists a non-core chapter (@sec-types) as a prerequisite. The one-quarter core is therefore not self-contained. 19-cdisc also requires @sec-types (19:55), so the pharmaceutical track ('add @sec-cdisc and @sec-sas to the core', preface.qmd:253) also silently needs 14-types.  
*Why it matters:* Prompt 5.3 asks whether any core chapter depends on a non-core chapter; this one does.  
*Fix:* Either move the date and coded-value material 20 actually uses into a two-sentence aside in 20 and drop @sec-types from its 'You'll need', or add 14-types to the core. In the preface, say that the pharmaceutical track adds 14-types with 19 and 22.

**R1-183** (minor) `analysis/report/20-testing.qmd:586`  
*Viewpoint:* student. *Evidence:* unverified (pointblank documentation not opened). *Prior:* new (voice-pass-concerns.md section 2; still present). *Source:* G-practice-22.  
*Quote:* it can warn at any failure but stop the pipeline only once failures exceed a fraction of the rows  
*Problem:* In pointblank's agent workflow, action levels set warn and stop states recorded in the report; to my knowledge they do not halt the R session as they do when validation functions are applied directly to a table. The prose and the display-only code (593-598) imply the pipeline stops. 638-641 does correctly add stopifnot(all_passed()).  
*Why it matters:* A student will believe the pipeline is guarded when it is not, the exact failure the section warns against at 623-626.  
*Fix:* Verify against the pointblank documentation; if confirmed, write 'In an agent, these thresholds set the step's state in the report; to stop the script, test the result, for example `stopifnot(all_passed(agent))`, as below.'

**R1-184** (minor) `analysis/report/20-testing.qmd:662`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (voice-pass-concerns.md section 2; still present). *Source:* G-practice-23.  
*Quote:* out <- confront(hf_rand, rules)  
*Problem:* The rule set includes `visit_day >= 0` (659), a column of the visits table, but it is confronted with the randomization table `hf_rand`, whose rules at 539-542 involve only `arm` and `patient_id`. `hf_rand`, `hf_visits`, and `hf_outcomes` are never defined in the chapter.  
*Why it matters:* A student who runs the display-only code gets an error or a rule evaluated as missing, in a section about trustworthy checks.  
*Fix:* Split into two validators (one on `hf_rand`, one on `hf_visits`), and add one line defining the three tables from the HF-HOME CSVs where the section begins.

**R1-185** (minor) `analysis/report/20-testing.qmd:696`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (voice-pass-concerns.md section 2; still present). *Source:* G-practice-24.  
*Quote:* `ascertained` is logical with no missing values  
*Problem:* The exercise asks for a type check, but neither solution (705-722) checks that `ascertained` is logical; both check only for missing values. The solution's comparison of concision (725-731) therefore compares rules that do not match the exercise.  
*Why it matters:* Exercise and key disagree; a student who writes the type check will think they over-did it.  
*Fix:* Add `col_is_logical(columns = ascertained)` to the agent and `is.logical(hf_outcomes$ascertained)` to the stopifnot() version.

**R1-186** (minor) `analysis/report/20-testing.qmd:956`  
*Viewpoint:* student. *Evidence:* unverified (pre-commit documentation not opened; behavior from expert knowledge). *Prior:* new (voice-pass-concerns.md section 3; still present). *Source:* G-practice-26.  
*Quote:* It leaves the reformatted file staged for the  
*Problem:* When a pre-commit hook rewrites a file, the commit is aborted and the rewritten file is left modified in the working tree but unstaged; the author must `git add` it again. 'Staged' is the opposite.  
*Why it matters:* A novice will commit again without `git add` and get the same failure.  
*Fix:* 'It leaves the reformatted file modified but unstaged; run `git add` on it and commit again.'

**R1-187** (minor) `analysis/report/20-testing.qmd:1189`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (voice-pass-concerns.md section 5; still present). *Source:* G-practice-25.  
*Quote:* 4. Make a second mutant that parses Site C's dates day first  
*Problem:* Exercise numbers run 1 (279), 2 (457), 1 (694), 3 (793), 4 (936), 4 (1189), 5 (1227). Two exercise 1s and two exercise 4s; the Phase K insertions (declarative validation, style) were numbered independently.  
*Why it matters:* Instructors and graders refer to exercises by number.  
*Fix:* Renumber 1 to 13 in order (694 becomes 3, 793 becomes 4, 936 becomes 5, 1189 becomes 6, and so on), and update any cross-references in G-instructor-guide.qmd.

**R1-188** (minor) `analysis/report/20-testing.qmd:1296`  
*Viewpoint:* referee. *Evidence:* verified (https://github.com/actions/checkout/releases, accessed 2026-11-26: v7.0.1 marked Latest; v6.1.0, v5.1.0, and v4.4.0 also listed). *Prior:* new. *Source:* G-practice-09.  
*Quote:* uses: actions/checkout@v4  
*Problem:* All workflow listings (20:1296, 1520, 1873, 1895, 1920, 2112) use checkout v4 (v4.4.0 at 1920 does exist and the SHA footnote is dated October 2026). The current major is v7, which the book's own workflow uses. Teaching a three-majors-old pin without saying so invites a Dependabot flood on day one and contradicts the 'keep pins current' advice at 1923-1929.  
*Why it matters:* Currency as of November 2026; aging prose.  
*Fix:* Update listings to the current major, or keep v4 but add one dated sentence: 'Major versions of actions change roughly yearly; the listings use v4 for illustration (as of 2026-10). Use the current major and let Dependabot keep it current.' Move version tags into the chapter's 'As of' box (house rule 9).

**R1-189** (major) `analysis/report/20-testing.qmd:1305`  
*Viewpoint:* student. *Evidence:* inspected (installed tinytest vignette source, using_tinytest.Rnw lines 484-489: 'To run all the tests interactively, make sure that all functions of your new package are loaded. After that, run test_all'). *Prior:* fix for Finding 10 incomplete (the exit status is fixed; the load step is absent). *Source:* G-practice-07. Lead: Confirmed by the lead: tinytest::test_all() is a one-line wrapper on run_test_dir(), and the chapter's own test file (20-testing.qmd:211-230) calls age_group() without sourcing it.  
*Quote:* Rscript -e 'res <- tinytest::test_all()'  
*Problem:* test_all() runs the files in inst/tinytest without loading the project's own functions. Every CI recipe in the chapter (20:1305, 1532, 1591, 2120) calls it in a fresh Rscript process that has never sourced R/ or loaded the package; the setup-renv workflow does not even install the project. Any real test that calls a project function, such as clean_crf() from the worked example, fails with 'could not find function'. The chapter's own CI demonstrations avoid this only because their test files test `1 + 1` and janitor (20:1326, 1670-1676). The comment at 20:348-349 acknowledges the issue for the book chunk but never resolves it for CI.  
*Why it matters:* Exercises 12 and 13 ask the student to build exactly this workflow on their own code; it will go red on the first real test, and the red-log section does not list 'could not find function' among common failures.  
*Fix:* Change the test step everywhere to `Rscript -e 'pkgload::load_all(); res <- tinytest::test_all()' -e 'quit(status = as.integer(tinytest::any_fail(res)))'` (add pkgload to the lockfile), or for a compendium without a DESCRIPTION, `-e 'invisible(lapply(list.files("R", full.names = TRUE), source))'` first. Alternatively use `tinytest::build_install_test()`. Add a row to @tbl-ci-failures: Tests, `could not find function "clean_crf"`, project functions not loaded, load them before test_all(). Make one of the CI demonstration suites call a project function so the recipe is exercised.

**R1-190** (major) `analysis/report/20-testing.qmd:1873`  
*Viewpoint:* referee. *Evidence:* verified (https://github.blog/changelog/2026-10-28-github-actions-workflow-lockfiles-are-generally-available/, https://github.blog/changelog/2026-09-23-node-20-is-no-longer-available-in-github-actions, https://api.github.com/repos/actions/checkout/releases, https://raw.githubusercontent.com/actions/checkout/v4.4.0/action.yml, https://api.github.com/repos/actions/checkout/git/ref/tags/v4.4.0, all accessed 2026-11-26). *Prior:* new. *Source:* K-web-07. Lead: Re-fetched by the lead on 2026-11-26: GitHub's notice of 2026-09-23 says Node 20 'is no longer available on GitHub Actions runners. Runners now use Node 24 for JavaScript actions', and actions/checkout v4 declares 'using: node20'. A v4 workflow is therefore forced onto Node 24 and probably still runs; the finding is currency and internal consistency, not breakage.  
*Quote:* **Pin actions by commit, not by tag.** `uses: actions/checkout@v4` names a tag  
*Problem:* Three developments since the October check. (1) GitHub made workflow dependency lockfiles generally available on 28 October 2026 (`.github/workflows/actions.lock`, generated with the `gh actions-lock` extension); they let a workflow keep readable tags while the runner executes the locked commits, and they also lock transitive dependencies of composite actions, which hand-written SHA pins do not. The section teaches only manual SHA pinning plus Dependabot. (2) `actions/checkout` is now at v7 (v7.0.0, 18 June 2026; v7.0.1, 20 July 2026). The book's pinned example, v4.4.0 (SHA 11d5960a... verified correct), still declares `using: node20`, and GitHub's 23 September 2026 changelog says Node 20 'is no longer available on GitHub Actions runners' and that workflows should move to 'the newest action versions that support Node 24'. (3) The same `@v4` tag appears in the book's working workflows at 20-testing.qmd:1296 and 1520 and 23-penguins.qmd:950. Whether v4 still runs under forced Node 24 was not established from the changelog (unverified). Separately, `r-lib/actions/setup-r@v2` already declares node24 (verified), so the r-lib lines are current.  
*Why it matters:* A data science engineer reader will meet lockfiles in practice now; a referee will see a two-major-versions-old pin on a removed runtime in the book's security section.  
*Fix:* Update all `actions/checkout@v4` to the current major with its SHA, dated. Add a short paragraph after the SHA-pinning table: 'Since October 2026, GitHub can lock workflow dependencies for you: `gh actions-lock` writes `.github/workflows/actions.lock`, which pins each action and the actions it calls, while the workflow keeps readable tags. Commit and review the lockfile as you would `renv.lock`.' The analogy to `renv.lock` is a teaching gain.

**R1-191** (major) `analysis/report/20-testing.qmd:2014`  
*Viewpoint:* PI. *Evidence:* inspected (cat .github/workflows/render-book.yml: `permissions: contents: write`; `schedule: - cron: '17 9 * * 1'`; `uses: actions/checkout@v7`; host render step runs `quarto render analysis/report`; job-level `GITHUB_PAT: ${{ secrets.GITHUB_TOKEN }}`). *Prior:* new. *Source:* G-practice-08.  
*Quote:* At the time of writing every action in the file is pinned by tag, not SHA, and there is no `permissions:` block.  
*Problem:* The solution to exercise 10 no longer describes the book's workflow, which was replaced by the consolidated zzcollab workflow (commits 570da48, 40b704d, 89a87a5). It now has a `permissions:` block granting `contents: write`; it also has a weekly schedule; the host render is no longer `--to html`; and secrets are not confined to the deploy step (GITHUB_PAT is set job-wide, and a release step uses GH_TOKEN). More substantively, the book's own workflow contradicts the chapter: it grants write permission to the whole job, pins every action by tag including the third-party Netlify action the solution singles out, and runs no tests at all, which by the chapter's own caption to @tbl-ci-checklist 'proves that the report compiles, not that it is correct'. 20:1758 nevertheless says 'The book you are reading is built this way.'  
*Why it matters:* A skeptical PI who opens the repository will find the book not following its own rules; a student comparing the solution with the file will be confused.  
*Fix:* Either harden the workflow (SHA pins, job-level `contents: read` with `contents: write` only on the release step, a test step), or rewrite the solution to describe the current file honestly and turn the gap into the lesson: 'The book's workflow grants contents: write because it publishes a PDF release; a safer design scopes that permission to one job.' Compute the solution's description from the file at render time where possible, as the audit chunk already does, and drop the hand-written 'At the time of writing' sentence. Rephrase 20:1758 to say what the book's CI does and does not check.


### `19-cdisc.qmd`

**R1-192** (minor) `analysis/report/19-cdisc.qmd:110`  
*Viewpoint:* referee. *Evidence:* unverified (binding guidance 'Providing Regulatory Submissions in Electronic Format: Standardized Study Data' not opened in this review). *Prior:* new (the same point is open for preface.qmd:49 in voice-pass-concerns.md section 3). *Source:* G-practice-11.  
*Quote:* Since December 2016, the United States Food and Drug Administration (FDA) has required study data in CDISC formats for new drug applications (NDAs)  
*Problem:* The requirement applies to studies that started after 17 December 2016 for NDAs, ANDAs, and certain BLAs, and after 17 December 2017 for commercial INDs, and the supported standard versions are set by the FDA Data Standards Catalog. As written, the sentence implies every NDA since that date, omits INDs and ANDAs, and omits the Catalog, which 22:110 does mention.  
*Why it matters:* Accuracy for the pharma referee; consistency with 22 and the preface.  
*Fix:* 'For studies that began after 17 December 2016 (after 17 December 2017 for commercial INDs), FDA requires study data in the standards and versions listed in its Data Standards Catalog, which for clinical data means CDISC SDTM and ADaM.' Have K-web confirm the dates against the binding guidance and make preface.qmd:49 agree.

**R1-193** (minor) `analysis/report/19-cdisc.qmd:700`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (voice-pass-concerns.md section 2 raised the adjacent 'must be smaller' point; still present). *Source:* G-practice-13.  
*Quote:* Deaths after a readmission are events  
*Problem:* 'Deaths after a readmission are events here and not there' is wrong: a subject readmitted and then dead is an event in both parameters (in RDTH30 via the readmission). What differs is the event date and EVNTDESC, not whether the subject counts. 'Must be smaller' (699) holds only if at least one composite event is a readmission without a later death; 'at most' is the correct relation. The DTH30 derivation (668) also lacks the 30-day window check that RDTH30 has (518).  
*Why it matters:* The exercise teaches parameter logic in BDS; the explanation misleads on exactly that logic.  
*Fix:* Replace 699-701 with: 'Every DTH30 event is also an RDTH30 event, so the DTH30 count is at most the RDTH30 count; for a subject readmitted and then dead, the RDTH30 event is the readmission and the DTH30 event is the death, on a later date.' Add `& DTHDT <= STARTDT + 30` to the DTH30 CNSR condition.

**R1-194** (major) `analysis/report/19-cdisc.qmd:902`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new (voice-pass-concerns.md section 2 item 1 raised the code defects; still present). *Source:* G-practice-03.  
*Quote:* The shell this code implements is identical, row for row, to the mock above.  
*Problem:* The tern sketch at 886-899 cannot run: `adtte` has no `event` column (`is_event = 'event'`), and `analyze_vars('CNSR', afun = s_proportion, .stats = 'n_prop')` is not a valid call for a censoring code. Even if it ran, it would not reproduce the mock: the mock at 855-864 has a 'Log-rank p-value' row and an event count, while summarize_coxreg() reports a Cox model estimate and its Wald or likelihood test. The prose then asserts row-for-row identity, which is the very shell-fidelity claim the section teaches students to verify.  
*Why it matters:* The section's lesson is 'a table that computes the right numbers in the wrong shell is still a finding'. The book's own example is such a finding, and a student copying it gets an error.  
*Fix:* Either (a) make the example match its mock with a validated pattern from the tern documentation (for example a count of events derived as `is_event = CNSR == 0` added to adtte before the layout, plus `coxph_pairwise()` for the hazard ratio and log-rank p), and test it once outside the book, or (b) cut the code and replace 902-904 with: 'In tern, each row of the shell becomes one analysis function in the layout, in the shell's order; the dry run on placeholder data is compared line by line against the mock before the data are locked.' Do not claim identity without having run it.

**R1-195** (minor) `analysis/report/19-cdisc.qmd:942`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (voice-pass-concerns.md section 4 item; still present). *Source:* G-practice-14.  
*Quote:* This is the same discipline as the `diffdf` comparison in @sec-cdisc-industry  
*Problem:* The sentence sits inside @sec-cdisc-industry and points to it; 951-952 refers to 'the ADaM double-programming check earlier in this chapter', which comes later (1059-1114).  
*Why it matters:* A reader following the reference finds themselves where they started.  
*Fix:* Give the double-programming subsection its own anchor (for example {#sec-cdisc-double}) and write 'the diffdf comparison in @sec-cdisc-double, later in this section'; change 'earlier' at 951 to 'later'. Better, move the double-programming subsection above the TLF subsection so the reference is backward.

**R1-196** (major) `analysis/report/19-cdisc.qmd:1061`  
*Viewpoint:* referee. *Evidence:* inferred (professional practice; consistent with E6(R3)'s risk-based approach discussed in the same chapter at 1262-1274). *Prior:* new. *Source:* G-practice-04.  
*Quote:* The standard validation of an ADaM dataset or a table in industry  
*Problem:* Double programming is presented as the validation applied to every ADaM dataset and table. Sponsors and CROs assign QC levels by risk: independent double programming for primary and key secondary efficacy outputs and key derived datasets, code review or spot checks for lower-risk listings and supportive tables. The chapter later argues (1262-1274) that validation effort must be scaled to risk, so the earlier blanket statement contradicts its own E6(R3) section.  
*Why it matters:* An entry-level programmer will be assigned a QC plan with tiers on day one; a referee will see the inconsistency with the risk-based argument.  
*Fix:* Rewrite 1061-1062 as: 'For the outputs that carry the trial's conclusions (the primary and key secondary efficacy datasets and tables), the standard validation is double programming. Lower-risk outputs are commonly validated by code review or targeted checks, according to a QC plan that assigns a level to each output.' Add one sentence linking this to the risk-based framework at 1262.

**R1-197** (minor) `analysis/report/19-cdisc.qmd:1074`  
*Viewpoint:* referee. *Evidence:* inferred. *Prior:* new. *Source:* G-practice-15.  
*Quote:* independent derivation of the whole `ADTTE`, from the raw CSV  
*Problem:* In industry, the QC programmer derives from the same SDTM input and the same specification, not from raw collection files; the raw files are usually not available to statistical programming. The book's QC derivation from outcomes.csv and visits.csv tests SDTM mapping and ADaM derivation together. That is a fine check, but it is not double programming as practiced, and the text (1109-1114) presents it as such.  
*Why it matters:* A student will describe the wrong practice in an interview or QC plan.  
*Fix:* Add after 1075: 'In a sponsor, the QC programmer starts from the same SDTM and the same specification. Deriving from the raw files, as here, also checks the SDTM mapping; it is stronger than standard double programming and is possible here only because the synthetic raw files are available.'

**R1-198** (major) `analysis/report/19-cdisc.qmd:1192`  
*Viewpoint:* referee. *Evidence:* verified (https://www.fda.gov/regulatory-information/search-fda-guidance-documents/part-11-electronic-records-electronic-signatures-scope-and-application, accessed 2026-11-26: September 2003 guidance states FDA does 'not intend to take enforcement action to enforce compliance with the validation, audit trail' and record-retention and copying requirements, under the conditions stated). *Prior:* new. *Source:* G-practice-02.  
*Quote:* A system covered by Part 11 must generate a computer-generated, time-stamped audit trail.  
*Problem:* The Part 11 subsection (1178-1236) presents audit trails, record retention, and access controls as flat regulatory requirements. It never mentions the 2003 Scope and Application guidance, under which FDA exercises enforcement discretion on validation, audit trails, record retention, and record copying and relies on predicate rules and a documented risk assessment. That guidance is how Part 11 is actually applied, and it is the bridge to the E6(R3) risk-based discussion that follows.  
*Why it matters:* The chapter's later contrast ('Part 11 is a rule about the record; E6(R3) is risk-based') is partly false: FDA's own Part 11 practice has been risk-based since 2003. A referee will flag this; a new programmer will overestimate what Part 11 alone demands.  
*Fix:* Add after 1190: 'In practice FDA reads Part 11 through its 2003 guidance, Part 11, Electronic Records; Electronic Signatures: Scope and Application, which narrows the rule's scope and states that FDA will exercise enforcement discretion on validation, audit trails, record retention, and record copying, while expecting the sponsor to justify its controls by a documented risk assessment and to meet the predicate rules.' Add the guidance to the bibliography and to Further reading.

**R1-199** (minor) `analysis/report/19-cdisc.qmd:1245`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new (voice-pass-concerns.md section 3 raised it; still present). *Source:* G-practice-10.  
*Quote:* Neither Part 11 nor a  
*Problem:* The sentence at 1245-1247 says Part 11 will not accept a console derivation 'as the basis for a submitted result'. Part 11 governs electronic records and signatures; it does not regulate how an analysis result was computed. The pitfall at 1400-1408 states this correctly ('Part 11 governs the record, not the software'), so the chapter contradicts itself.  
*Why it matters:* A referee will see the inconsistency; a student will cite Part 11 for a claim it does not make.  
*Fix:* Replace with: 'A sponsor's SOPs will not accept it as the basis for a submitted result, and an inspector who asks how the number was produced will find no record. Part 11 itself is silent on how a result is computed; the requirement comes from the sponsor's quality system and E6(R3)'s expectations for traceable data.'

**R1-200** (minor) `analysis/report/19-cdisc.qmd:1256`  
*Viewpoint:* referee. *Evidence:* unverified (web search results only, not opened: Federal Register document 2025-17311 dated 2025-09-09 and FDA guidance page for E6(R3), FDA-2023-D-1955). *Prior:* new. *Source:* G-practice-12. Also reported as K-web-09.  
*Quote:* The European Medicines Agency's Step 5 adoption  
*Problem:* The E6(R3) paragraph gives the EMA implementation date but not FDA's, although the book addresses US students and FDA reportedly published E6(R3) (principles and Annex 1) as final guidance in September 2025. Annex 2 status is left as 'check the database'.  
*Why it matters:* Currency; a US reader needs the FDA status first.  
*Fix:* Add: 'FDA published E6(R3) as final guidance in September 2025 (principles and Annex 1).' Put the EMA and FDA dates and Annex 2 status in a dated 'As of' table (house rule 9). K-web to confirm against the Federal Register notice.

**R1-201** (major) `analysis/report/19-cdisc.qmd:1359`  
*Viewpoint:* referee. *Evidence:* verified (https://www.fda.gov/media/153632/download, Study Data Technical Conformance Guide v6.1 March 2026, accessed 2026-11-26; pdftotext output, Section on file directory structure: 'Place software programs for ADaM datasets, tables and figures in this subfolder' under m5/datasets/[study]/analysis/adam/programs). *Prior:* new. *Source:* G-practice-01.  
*Quote:* Most sponsors have converged on the names `datasets/` and `analysis/programs/`, though the eCTD standard itself does not mandate these exact names.  
*Problem:* FDA's Study Data Technical Conformance Guide specifies the folder tree: m5/datasets/[study]/tabulations/sdtm, m5/datasets/[study]/analysis/adam/datasets, and m5/datasets/[study]/analysis/adam/programs (plus legacy, misc, profiles). The path `analysis/programs/` is wrong (it omits `adam/`), and the claim that the names are a sponsor convention rather than an FDA specification is wrong. The surrounding paragraph (1350-1357) also places datasets under Module 5 'for each study' without naming the m5/datasets top-level folder.  
*Why it matters:* A programmer who builds a submission folder from this paragraph builds a nonconforming one; a pharma referee will read this as an author unfamiliar with the TCG.  
*Fix:* Replace 1356-1361 with: 'FDA's Study Data Technical Conformance Guide fixes the layout: m5/datasets/<study>/tabulations/sdtm/ for SDTM, m5/datasets/<study>/analysis/adam/datasets/ for ADaM, and m5/datasets/<study>/analysis/adam/programs/ for the programs that produced the ADaM datasets, tables, and figures. Define-XML sits beside the datasets it describes.' Cite the TCG (already in the bibliography as fda2024conformance; update the key to the current version).


### `22-sas.qmd`

**R1-202** (minor) `analysis/report/22-sas.qmd:3`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (the plan, line 907, called this 'the real hook'; this finding concerns its framing, not its use). *Source:* G-practice-17.  
*Quote:* R-only graduates of this program have reported being screened out  
*Problem:* Both industry chapters open with unsourced alumni testimony addressed to one program ('graduates of this program', 22:3; 'Alumni of this program', 19:3). A self-study reader or a data science student from another program is not part of 'this program', and the claim cannot be checked.  
*Why it matters:* Framing tension (prompt Section 2); persuasion that relies on unverifiable anecdote weakens with a skeptical PI.  
*Fix:* Write 'Graduates of biostatistics and data science programs report...' and, if possible, add one checkable fact (for example the share of sampled pharma statistical-programming postings that list SAS, with a date and source).

**R1-203** (minor) `analysis/report/22-sas.qmd:107`  
*Viewpoint:* referee. *Evidence:* verified (https://www.fda.gov/media/153632/download, Study Data TCG v6.1 March 2026, accessed 2026-11-26: 'The Transport Format (XPORT) Version 5 is the file format for the submission of all electronic datasets'). *Prior:* new. *Source:* G-practice-21.  
*Quote:* requires its datasets in SAS XPORT (XPT version 5) transport format  
*Problem:* The claim is correct as of the current TCG. However, the impending change (CDISC Dataset-JSON, piloted in R Consortium Pilot 5) appears only in a footnote of 19 (19:1053) and nowhere in 22, whose transport section and boundary figure call XPT v5 'the durable interchange format'. This is the most likely sentence in 22 to age.  
*Why it matters:* Currency; the reader will meet Dataset-JSON within the life of the book.  
*Fix:* Add one dated sentence to 22's transport section: 'As of 2026-11, FDA's Technical Conformance Guide still requires XPT v5; CDISC Dataset-JSON is being piloted as a replacement (@sec-cdisc-industry). Check the current TCG before a submission.' Remove 'durable' from the fig-cap.

**R1-204** (minor) `analysis/report/22-sas.qmd:128`  
*Viewpoint:* PI. *Evidence:* unverified (no source opened; claim about 2026 hiring practice). *Prior:* new. *Source:* G-practice-16.  
*Quote:* Industry positions will expect SAS with R as a second skill, and academic positions the reverse.  
*Problem:* The labor-market claim is unsourced and stated as a rule. Several large sponsors now produce submission outputs in R, and 19:769-771 states the late-2010s shift to R without a source ('Until the late 2010s, almost all ADaM work in industry was done in SAS'). The two chapters frame the market differently and neither cites evidence. The claim will age badly in either direction.  
*Why it matters:* Persuasion and currency; a PI deciding whether a student should spend a week on SAS needs evidence, not a generalization.  
*Fix:* Replace with a dated, hedged sentence and a source: 'As of 2026, many sponsor and CRO job postings still list SAS, increasingly alongside R; check postings in the sector you are targeting.' Cite a survey or the R Consortium submissions pages already in the footnote; align 19:769 to the same wording.

**R1-205** (minor) `analysis/report/22-sas.qmd:660`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* G-practice-18.  
*Quote:* A random slope with an unstructured covariance needs `random intercept visit / subject = subject type = un;`  
*Problem:* In the example, `visit` is in the CLASS statement (615). With a CLASS variable, `random intercept visit` fits a random effect for each visit level, not a random slope; a random slope requires a continuous time variable that is not in CLASS.  
*Why it matters:* A student translating an lmer random-slope model will write the wrong SAS model.  
*Fix:* 'A random slope needs a continuous time variable outside the CLASS statement, for example `random intercept time / subject = subject type = un;` with `time` numeric, matching `(1 + time | subject)` in lmer.'

**R1-206** (major) `analysis/report/22-sas.qmd:667`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new (Part 6 asked for 'an MMRM in both languages', now present; this concerns its specification). *Source:* G-practice-06.  
*Quote:* Visit, treatment, and their interaction enter as fixed effects.  
*Problem:* The description and both code blocks (676-697) specify the trial MMRM without the baseline value of the outcome and without baseline-by-visit interaction, and the outcome is the raw value rather than change from baseline. A primary MMRM in a regulated trial almost always adjusts for baseline (and often baseline by visit), and the pre-specified covariates are part of the SAP. The chapter also does not say that the MMRM's validity under missing data rests on MAR, which 17 discusses.  
*Why it matters:* Students will copy this as 'the' MMRM. A referee will regard the omission of baseline adjustment as a specification error in the one place the book shows the trial primary analysis in both languages.  
*Fix:* Simulate a baseline value in `long`, model change from baseline, and write `model chg = base treatment visit treatment*visit base*visit / ddfm = kr solution;` and `mmrm(chg ~ base * visit + treatment * visit + us(visit | subject), ...)`. Add one sentence: 'The MMRM uses all observed visits and is valid under missing at random given the model; @sec-missing covers sensitivity analyses for departures from it.'

**R1-207** (minor) `analysis/report/22-sas.qmd:860`  
*Viewpoint:* referee. *Evidence:* inspected (the numbers match frozen output: grep of _freeze/19-cdisc/execute-results/html.json shows `nrow(adtte_events)` 508 and CNSR 2 count 163). *Prior:* new. *Source:* G-practice-20.  
*Quote:* so the 163 HF-HOME subjects lost to  
*Problem:* 163, 508, and 671 (22:860, 869-874) are typed in. They are currently correct but break house rule 13 (one source for every running-example number); the same 163 is typed in 15b:246.  
*Why it matters:* A regenerated dataset silently desynchronizes the check question from the data.  
*Fix:* Compute them with inline R from `adtte` (`sum(adtte$CNSR == 2)`, `sum(adtte$CNSR == 0)`, and their sum), which is already built in the hidden chunk at 755.

**R1-208** (minor) `analysis/report/22-sas.qmd:1096`  
*Viewpoint:* student. *Evidence:* unverified (haven and ReadStat behavior not checked; the stopifnot at 1114 prevents the chunk from exercising the case). *Prior:* new. *Source:* G-practice-19.  
*Quote:* It truncates a longer name to  
*Problem:* The claim that haven::write_xpt() silently truncates names longer than eight characters for version 5 is asserted, not shown. My recollection is that ReadStat rejects an overlong name with an error rather than truncating; I did not verify this. The chapter's rule is to show behavior by execution, and the chunk guards against the case before it can be observed.  
*Why it matters:* If write_xpt() errors, the warning is wrong in the safe direction but still wrong; if it truncates, the book should demonstrate it.  
*Fix:* Add a short executed chunk: `try(haven::write_xpt(data.frame(LONGNAME1 = 1, LONGNAME2 = 2), tempfile(), version = 5))` and describe what it actually prints.

**R1-209** (major) `analysis/report/22-sas.qmd:1255`  
*Viewpoint:* referee. *Evidence:* verified (grep -rn -i -e 'proc compare' analysis/report --include='*.qmd' returned no match). *Prior:* new. *Source:* G-practice-05.  
*Quote:* Equivalence means estimates that agree to several decimal places on the same data  
*Problem:* The chapter's premise is that an R fit and a SAS fit must be made to agree, and 19 describes double programming, but neither chapter shows PROC COMPARE, the comparison tool used in nearly every SAS-based QC workflow, nor the cross-language QC pattern that is now the commonest real use of both languages (primary in R, QC in SAS, or the reverse). 19 shows diffdf only display-only (19:1069-1071). The chapter's exercises compare R with R-reproducing-SAS-defaults, never a dataset compare across the language boundary.  
*Why it matters:* The SAS chapter's most likely on-the-job use for an R-first graduate is validating or being validated by a SAS programmer. Without PROC COMPARE (BASE=, COMPARE=, ID, CRITERION=, and reading its 'Values Comparison Summary'), the student cannot do that job, and the section on XPT round trips stops one step short.  
*Fix:* Add a short subsection to 22's transport section, 'Comparing across the boundary': a display-only `proc compare base = qc.adtte compare = work.adtte listall criterion = 1e-8; id usubjid; run;`, an annotated excerpt of its summary, and the R side executed with `all.equal()` or `waldo::compare()` on the round-tripped file. Point from 19:1066 to it.


### `part-7.qmd`

**R1-210** (minor) `analysis/report/part-7.qmd:4`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-37.  
*Quote:* It belongs to the second quarter.  
*Problem:* The preface's one-quarter core places three of this part's five chapters (penguins, ethics, communicating) in weeks 9 and 10 of a single quarter (preface.qmd:243 to 244). The sentence is true only of the two-quarter sequence. Line 21 ('If the quiz ... is easy, skip to the next') also sits awkwardly beside 'The case studies are the least skippable chapters'.  
*Why it matters:* A one-quarter instructor or self-studier reading the part page concludes the part is out of scope.  
*Fix:* 'In the two-quarter sequence it belongs to the second quarter; the one-quarter core uses the penguins case study, the ethics chapter, and the communication chapter.' Change line 21 to 'For the ethics, communication, and federal chapters, the opening quiz tells you whether to skip; do not skip the case studies.'


### `23-penguins.qmd`

**R1-211** (major) `analysis/report/23-penguins.qmd:121`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-01.  
*Quote:* The model was chosen before the coefficients were seen  
*Problem:* The arc table claims the model was pre-specified, but the chapter selects it from an exploratory plot of the same data ('The structure suggests the model', line 396 to 398), there is no SAP for this analysis, and the exercise 2 solution then says 'Report the comparison you pre-specified, not the one that came out better' (line 743) when no comparison was pre-specified. Line 670 recommends reporting both models.  
*Why it matters:* This chapter is the stated model for the capstone. A student learns that 'chosen before the coefficients were seen' is satisfied by choosing after looking at a scatter plot, which is the analytic flexibility that 25d's QRP table (line 223) condemns.  
*Fix:* Add a three-line pre-specification box before the scatter plot (model, primary comparison, sensitivity analyses), tag it, and change the arc row's 'Done when' to 'The model and its sensitivity analyses are written down and tagged before the plot or the fit'. Alternatively, label the penguins analysis explicitly exploratory and change line 743 to 'State which comparison you report, and why, before you see either'.

**R1-212** (minor) `analysis/report/23-penguins.qmd:165`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-06.  
*Quote:* One way to automate it is the in-house `zzcollab`  
*Problem:* The only scaffolding code shown is zzcollab (zzc, make docker-build, make r); the community route is a cross-reference to @sec-zzcollab-assemble. The same applies to the paper render (line 905), the deposit README (line 1018), and the cheat sheet (lines 1072, 1079). Disclosure ('in-house') is present at point of use, which complies, but a reader without zzcollab has no runnable command in this chapter.  
*Why it matters:* Decision 5 requires that a reader without the zz tools can follow every chapter. Here the reader must leave the chapter to find the commands.  
*Fix:* Show the community commands first, in four lines: the rrtools or hand layout from @sec-zzcollab-assemble, renv::init(), docker build -t penguins ., and docker run with quarto render analysis/paper/paper.qmd; then the zzcollab equivalent as the alternative. Put both in the README table and cheat sheet.

**R1-213** (minor) `analysis/report/23-penguins.qmd:210`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-11.  
*Quote:* vis_miss(penguins)  
*Problem:* R 4.5.0 added a base datasets::penguins (installed R NEWS, 'New datasets penguins and penguins_raw'), and the chapter's chunks refer to an unqualified penguins that resolves to the palmerpenguins version only because library(palmerpenguins) is attached later. A student who runs a later chunk in a fresh session, or omits the library call, gets the base version; that its column names differ (for example body_mass rather than body_mass_g) is from memory and unverified.  
*Why it matters:* The failure is an 'object not found' error on body_mass_g that a one-R-course student will not diagnose.  
*Fix:* Use palmerpenguins::penguins in the first chunk (penguins <- palmerpenguins::penguins), as the test file at line 819 already does, and add one sentence noting that base R 4.5 and later ship a different penguins.

**R1-214** (minor) `analysis/report/23-penguins.qmd:441`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-02.  
*Quote:* are real but an order of magnitude smaller.  
*Problem:* Fixed prose describes computed values that contradict it. The frozen output gives flipper spans of 6 mm by year against 27 mm by species (a ratio of about 4.5, not 10); only the mass spans (140 g against 1,380 g) differ by an order of magnitude. 'Real' is also asserted without any test of the year differences.  
*Why it matters:* The chapter's own rule is that no number in the prose is typed; a qualitative claim about computed numbers is the same drift in a different form.  
*Fix:* 'The between-year differences are several times smaller for flipper length and about ten times smaller for mass.' Drop 'real', or compute the ratio inline and phrase it from the computed value.

**R1-215** (minor) `analysis/report/23-penguins.qmd:624`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-09.  
*Quote:* sex_gap <- round(diff(tapply(penguins_resid$resid,  
*Problem:* sex_gap is a difference in mean residuals from a model that omits sex, pooled across species, but line 628 to 629 describes it as the male-female difference 'at the same flipper length and species'. Because males have longer flippers, part of the sex difference is already absorbed by the flipper slope, so the residual gap understates the adjusted sex difference, and pooling hides the species variation that the next sentence describes.  
*Why it matters:* It is the same adjusted-versus-unadjusted confusion that the chapter's Check at line 785 to 797 warns against.  
*Fix:* Either fit lm(body_mass_g ~ flipper_length_mm + species + sex) and report the sex coefficient as the adjusted difference, or describe sex_gap as 'the mean residual of males exceeds that of females by about ... g' without the 'same flipper length' clause.

**R1-216** (major) `analysis/report/23-penguins.qmd:658`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-03. Lead: Raised from minor to major by the lead: a typed verdict contradicted by the chapter's own computed output, the pattern of G1.  
*Quote:* Resist over-modeling. The main-effects model fits well.  
*Problem:* The chapter's own computed results contradict the sentence: a quadratic term improves the fit with p = 0.00071 (diagnostics table, line 577), the interaction model's AIC gives the main-effects model a relative likelihood of 0.029 (line 664), and omitted sex shifts residuals by about 390 g (line 628). The opening also says the diagnostics show 'nothing alarming' (line 5 to 6).  
*Why it matters:* A novice is told to resist larger models in the same paragraph that shows three pieces of evidence against the smaller one, which teaches dismissal of diagnostics.  
*Fix:* Replace with 'The main-effects model is adequate for describing the within-species slope, but three checks point to a richer model: curvature, species-specific slopes, and sex. Report it with those checks, rather than adding terms until nothing is left.'

**R1-217** (major) `analysis/report/23-penguins.qmd:707`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-05.  
*Quote:* No such trial exists for 'assign a penguin a longer flipper'. The question is therefore descriptive  
*Problem:* Target trials are hypothetical by definition; the reason flipper length has no causal effect to estimate is that 'a longer flipper' is not a well-defined intervention, not that no such trial exists. The DAG caption (lines 691 to 693) also asserts 'no arrow runs from one to the other', which is itself a strong causal claim (a null effect) that the chapter says the analysis cannot support.  
*Why it matters:* This is the book's first causal-language lesson in the core path. A student will conclude that a causal question requires an existing or feasible trial, which would rule out most target-trial emulations the citation is meant to teach.  
*Fix:* Replace with 'No target trial can be written for this question, because there is no well-defined intervention that assigns a penguin a longer flipper while holding the rest of the bird fixed. The question is therefore descriptive.' Change the DAG caption to 'The graph omits an arrow from flipper length to body mass because no intervention on flipper length alone is defined, not because the effect is known to be zero.'

**R1-218** (minor) `analysis/report/23-penguins.qmd:740`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-04.  
*Quote:* The `anova()` F-test and the AIC comparison answer the same question two ways, and they should agree.  
*Problem:* AIC and a nested F-test (or likelihood-ratio test) use different criteria. For two added parameters, AIC prefers the larger model when the likelihood-ratio statistic exceeds 4, an implicit alpha of about 0.135, so the two can disagree routinely, and disagreement is not evidence that 'the choice is not doing any work' (line 742).  
*Why it matters:* Students will read disagreement between two criteria as noise rather than as a difference in the question asked (testing versus prediction-oriented selection).  
*Fix:* 'The F-test asks whether the extra slopes are distinguishable from zero at your alpha; AIC asks whether they improve expected out-of-sample fit enough to pay for two parameters, an implicit alpha near 0.14. They can disagree. Decide in advance which question you are answering.'

**R1-219** (major) `analysis/report/23-penguins.qmd:950`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-07.  
*Quote:* uses: actions/checkout@v4  
*Problem:* The case study's CI workflow pins every action by mutable tag and has no permissions block. 20-testing.qmd:1873 ('Pin actions by commit, not by tag') and its rules of thumb (line 2072 to 2074) make SHA pinning and a permissions block the book's standard, and line 940 says this workflow is the one in @sec-testing-ci.  
*Why it matters:* The arc table presents this chapter as the checklist the capstone copies. The worked model contradicts the chapter that taught the step, so the capstone will inherit the insecure form. Whether v4 is still the current major of actions/checkout as of 2026-11-26 is unverified (route to K-web).  
*Fix:* Replace the four uses lines with the SHA-pinned form used in 20-testing.qmd (for example uses: actions/checkout@<sha> # vX.Y.Z), add permissions: contents: read, and add one sentence pointing to @sec-ci-security.

**R1-220** (minor) `analysis/report/23-penguins.qmd:1018`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-10.  
*Quote:* `make docker-build`, then `make docker-render REPORT=analysis/paper/paper.qmd`  
*Problem:* The deposit README answers four questions but omits license and citation, which 25c-federal.qmd:446 to 453 says 'belong in the compendium's root'; and 'A reader given the DOI can rebuild the paper in two commands' (line 1025) assumes the zzcollab Makefile and network access to the base image and package repository at rebuild time, since the image itself is not archived.  
*Why it matters:* The capstone copies this table; a deposit without LICENSE is 'browsable but not legally reusable' by the book's own account (25c:458 to 460).  
*Fix:* Add two rows: 'License: MIT for code, CC BY for text (LICENSE)' and 'How to cite: CITATION.cff with the concept DOI'. Change line 1025 to 'A reader given the DOI can rebuild the paper in two commands, provided the base image and package snapshot remain available; archive the built image if they may not.'

**R1-221** (minor) `analysis/report/23-penguins.qmd:1105`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-08.  
*Quote:* Multiple imputation is preferable when missingness may depend on the outcome  
*Problem:* The statement is correct only for missing covariates whose missingness depends on the observed outcome. For a missing outcome whose missingness depends on the outcome itself (the chapter's own example at lines 315 to 318, the heaviest birds unweighed), the data are missing not at random and standard multiple imputation is also biased.  
*Why it matters:* The prerequisites answer sits beside an example of outcome-dependent missingness, so a student will apply multiple imputation to the case it does not fix.  
*Fix:* 'Multiple imputation, with the outcome in the imputation model, is preferable when a covariate's missingness may depend on the observed outcome. If the outcome's missingness depends on the unobserved outcome itself, neither complete case nor standard imputation is unbiased; a sensitivity analysis is needed (@sec-missing).'


### `24-adni.qmd`

**R1-222** (major) `analysis/report/24-adni.qmd:133`  
*Viewpoint:* referee. *Evidence:* verified (https://www.frontiersin.org/articles/10.3389/fneur.2019.00756/full, accessed 2026-11-26). *Prior:* new. *Source:* H-cases-14.  
*Quote:* Prior work [@grassi2019novel] has established age, education, APOE4 status, and baseline ADAS13 as reliable predictors.  
*Problem:* The cited paper does not support the sentence. It does not use APOE4 as a predictor (APOE appears once, describing other studies); its single-feature pooled AUROC is 0.540 (95% CI 0.494 to 0.590) for years of education and 0.564 for age, so neither is a reliable predictor; and it reports an AUROC of 0.88 on held-out data from baseline sociodemographic, clinical, and neuropsychological measures alone. That contradicts the chapter's framing that 'modest means' 0.75 to 0.80 (line 130 to 132) and that the published range is 'far lower' than 0.96 (Check, lines 179 to 180). The paper also cites a cross-validated AUROC of 0.97 with APOE and EEG.  
*Why it matters:* A referee checks the one citation that anchors the case study and finds it misreported. Students calibrating 'a plausible AUC' will treat 0.88 as leakage.  
*Fix:* Rewrite as: 'Prior work on ADNI using only baseline clinical and neuropsychological measures reports held-out AUROCs up to about 0.88 [@grassi2019novel], with cognitive scores (ADAS, RAVLT, FAQ) the strongest single predictors and age and education weak ones.' Change the Check to 'well above the published range for baseline clinical measures (about 0.75 to 0.88)'. Cite a separate source for APOE4 if it stays in the sentence.

**R1-223** (minor) `analysis/report/24-adni.qmd:222`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-21.  
*Quote:* `zzcollab` has no modeling profile. Install the modeling packages  
*Problem:* The instructions for adding glmnet and survival are given only as zzcollab make targets (make snapshot, make docker-build); the verification block at lines 1258 to 1265 is zzcollab-only, with the tool-neutral route deferred to @sec-zzcollab-audit. Disclosure ('in-house') is present at line 212.  
*Why it matters:* A reader without zzcollab cannot complete the scaffolding step from this chapter (decision 5 compliance).  
*Fix:* Lead with renv::install(c('glmnet', 'survival')), renv::snapshot(), and docker build; give the make targets as the zzcollab equivalent.

**R1-224** (minor) `analysis/report/24-adni.qmd:246`  
*Viewpoint:* student. *Evidence:* verified (grep -n RENV_PATHS_CELLAR in the installed renv 1.3.1 NEWS.md: renv 0.15.0 renamed local sources to 'the package cellar', controlled by RENV_PATHS_CELLAR; RENV_PATHS_LOCAL 'remains supported for backwards compatibility'). *Prior:* new. *Source:* H-cases-17.  
*Quote:* looks for local sources (see `?renv::paths`, `RENV_PATHS_LOCAL`).  
*Problem:* The chapter names the legacy variable and the legacy concept. Current renv documentation and error messages use 'cellar' and RENV_PATHS_CELLAR.  
*Why it matters:* A student searching the renv documentation for 'local sources' will find the cellar documentation under a different name.  
*Fix:* 'They place it in the project's package cellar (renv/cellar, or the path in RENV_PATHS_CELLAR; see ?renv::paths).'

**R1-225** (major) `analysis/report/24-adni.qmd:445`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-12. Lead: Confirmed by the lead in source (24-adni.qmd:445-473): converted_by_3y uses days_since_bl <= 1095.75 while outcome_observed admits anyone followed past 1005.75 days. How many stand-in participants are affected was not computed.  
*Quote:* build_cohort <- function(raw, horizon_days = 3 * 365.25,  
*Problem:* The conversion window ends at 1,095.75 days (line 461 to 462), but a month-36 visit on schedule falls at round(36 * 30.44) = 1,096 days in both the generator (line 349) and the fixture (line 1314), and later still when the visit is late. A dementia diagnosis first recorded at the month-36 visit therefore fails the converted_by_3y test while the participant passes outcome_observed (last_dx_days of at least 1,005.75), so the participant is classed as a non-converter. In the generator, with jitter uniform on -45 to 45 days, about 51 percent of month-36 visits fall after day 1,095.75. The tolerance argument handles early visits only. The same truncation enters km_risk (line 686) and the 'target' in exercise 1, so the four-way comparison cannot reveal it, and no fixture in exercise 5 covers a conversion at month 36.  
*Why it matters:* The chapter's thesis is that quiet outcome misclassification lowers the risk a family hears. Its own model answer misclassifies the closing visit in the same direction, and the error would carry to real ADNIMERGE, where visit dates scatter around the nominal month.  
*Fix:* Close the window on the visit, not a day count: count conversion at any visit with VISCODE at or before m36 (or use days_since_bl <= horizon_days + tolerance_days for the event as well as for observation), and add a fixture participant diagnosed at month 36 whose visit is 20 days late, asserting converted_by_3y is TRUE. In exercise 1, compute the target from the generator's t_convert (mean(t_convert <= 3) among MCI), which is the truth the exercise says is known.

**R1-226** (minor) `analysis/report/24-adni.qmd:520`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-18.  
*Quote:* Kaplan-Meier estimate for the three-year risk, and a Cox or  
*Problem:* Kaplan-Meier, Cox and discrete-time models, censoring, elastic net, lambda (line 936), the Youden index (line 939), and the logit transform behind the calibration slope (line 1071) are used without definition; none of the first four is in F-glossary.qmd (grep returns 0 for 'kaplan', 'elastic net', 'youden', 'calibration slope'). The 'You'll need' list (lines 56 to 61) omits survival, gt, and png, which solutions call.  
*Why it matters:* The stated reader has one R course and one undergraduate statistics background; the chapter defers modeling to a companion book but still requires these terms to follow its central argument about dropout.  
*Fix:* Add a five-row definitions box at line 518 (censoring, Kaplan-Meier, Cox, discrete-time model, elastic net) with one sentence each, add glossary entries, and add survival, gt, and png to the package list.

**R1-227** (minor) `analysis/report/24-adni.qmd:531`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-16.  
*Quote:* correct_pct <- round(100 * mean(analytic_cohort$converted_3y))  
*Problem:* The Pitfall (lines 536 to 546) contrasts the naive 25 percent with 36 percent 'among participants whose outcome was observed', and the object is named correct_pct. Lines 512 to 517 and exercise 1 show the exclusion estimate is itself biased upward (target 31.3 percent), so the callout presents an 11-point understatement when the error against the truth is about 5.5 points.  
*Why it matters:* The variable name and juxtaposition teach that exclusion is the correct answer, which the chapter itself refutes ten lines earlier.  
*Fix:* Rename to excluded_pct and add: '(Exclusion overstates the risk in turn; the Kaplan-Meier estimate in exercise 1 is closer to the truth.)'

**R1-228** (minor) `analysis/report/24-adni.qmd:922`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-20.  
*Quote:* The SAP is written before the analytic cohort is opened (@sec-analysis-plan).  
*Problem:* The chapter presents the SAP (line 919) after it has already built the cohort, produced Table 1 stratified by the outcome (lines 741 to 751), and plotted trajectories (line 786 onward). Read in order, the worked example opens the cohort, inspects outcome-stratified baselines, and then locks the plan.  
*Why it matters:* The order of sections is the order a student will copy, and it contradicts Habit 5.  
*Fix:* Move 'The pre-specified analysis plan' section to directly after 'Working under a data-use agreement', or add one sentence at line 724: 'In the project, the SAP of @sec-adni-sap is tagged before this script runs; the chapter presents it later for exposition only.'

**R1-229** (major) `analysis/report/24-adni.qmd:941`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-15.  
*Quote:* dropout handled as in @sec-adni-cohort  
*Problem:* Lines 522 to 524 say 'The SAP pre-specifies which approach is primary', but the SAP table never names the primary dropout method, and the model fitted at line 1034 to 1037 uses the exclusion cohort, which exercise 1 shows inflates three-year risk (35.4 against a target of 31.3 percent in the frozen output). The held-out test set is drawn from the same exclusion cohort, so the calibration slope, intercept, and plot (lines 1071 to 1131) cannot detect the inflation. 'Subgroups: None' (line 940) also sits uneasily beside 25d-ethics.qmd:1022 to 1028, which says overall validation leaves unanswered whether errors are borne equally, and beside TRIPOD+AI's fairness item (line 1231).  
*Why it matters:* The opening promises that the number the family hears will not be quietly wrong. The primary model delivers a quietly high number, and the validation is structurally blind to it.  
*Fix:* In the SAP table, write 'Dropout: primary, discrete-time logistic or Cox model with censoring at last visit; sensitivity, exclusion of unobserved outcomes, noting its upward bias'. If the logistic model on the excluded cohort stays primary for simplicity, add a sentence that its predicted risks overstate three-year risk for the enrolled population and that a holdout from the same cohort cannot show this. Move 'Performance by sex' into the pre-specified column.

**R1-230** (major) `analysis/report/24-adni.qmd:1243`  
*Viewpoint:* referee. *Evidence:* inferred. *Prior:* new. *Source:* H-cases-13.  
*Quote:* Open; `docker pull` from the registry  
*Problem:* By the chapter's own account the ADNIMERGE package is the data (line 424 to 425 loads adnimerge from it). The chapter installs it into the project library and records it in renv.lock (lines 238 to 247), installs packages 'inside the container' and rebuilds the image (lines 222 to 225), and then publishes 'The built Docker image' openly. If the image build restores renv.lock with the tarball available, the public image contains the DUA-restricted data; if the tarball is absent, the public build fails for every reviewer. Neither case is discussed, and no .dockerignore or separate public image is mentioned. The exact behavior depends on a Dockerfile this chapter does not show, hence 'inferred'.  
*Why it matters:* The chapter's Pitfall at lines 274 to 285 is about restricted rows leaving the enclave without an error. A public image is the largest such leak, and it would be a DUA violation by a student following the deposit table.  
*Fix:* Add to the deposit table: 'Container registry: an image built without ADNIMERGE (install it at run time from the collaborator's own tarball, or keep it in a separate renv profile); private if it must contain the package'. Add a Verification: run requireNamespace('ADNIMERGE') inside the built image and fail the publish step if it returns TRUE. Mention .dockerignore for data/raw.

**R1-231** (minor) `analysis/report/24-adni.qmd:1294`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-19.  
*Quote:* **Habit 12: send structure, not data.**  
*Problem:* Habit 12 in _habits.md is 'Every model output is a hypothesis until verified'; 'send structure, not data' is its second sentence. Elsewhere in my files the habits are cited by their titles (23:1047 to 1053, 25c:584 to 589).  
*Why it matters:* Numbered habits are the book's spacing device; a retitled habit weakens retrieval.  
*Fix:* '**Habit 12: every model output is a hypothesis until verified.** Send structure, not data: under a DUA ...'


### `25d-ethics.qmd`

**R1-232** (major) `analysis/report/25d-ethics.qmd:54`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-24.  
*Quote:* @sec-team-science for the registers of a claim  
*Problem:* 25d-ethics is in the preface's one-quarter core (week 9, preface.qmd:243), but it names 03-team-science as a prerequisite and depends on it at three points: the 'three registers' that become tbl-ethics-verbs (line 372), the HF-HOME intake's immortal-time trap (lines 501 to 503), and the exercise 2 solution (line 532). 03-team-science is not in the core table (preface.qmd:233 to 244). The aggregation-harm row also points to @sec-apis (line 125), likewise not core.  
*Why it matters:* The prompt asks whether any core chapter depends on a non-core chapter; this one does, and a one-quarter student meets undefined 'registers' and an unexplained intake example.  
*Fix:* Inline a three-line definition of the registers before tbl-ethics-verbs and a two-sentence summary of the intake example (patient readmitted on day 3 counted as unvisited) at line 501, so that the cross-references become optional; or add 03-team-science to the core in place of a lighter chapter.

**R1-233** (major) `analysis/report/25d-ethics.qmd:365`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-23.  
*Quote:* adjusting for age, sex, smoking, and body-mass index.  
*Problem:* Body-mass index is plausibly on the causal path from exercise to cancer (exercise lowers adiposity, which affects cancer risk), so adjusting for it estimates something closer to a direct effect and can bias the total effect. The chapter's DAG (lines 482 to 490) omits BMI and sex, the adjustment set the text reads off it (line 465 to 467) names only age and smoking, and the LLM prompt (line 428 to 429) carries the same adjustment set forward unexamined.  
*Why it matters:* The DAG is introduced precisely to show that 'the adjustment set a design needs can be read off the graph'; the worked example then adjusts for a likely mediator without comment, which is the most common adjustment error a referee sees in this literature.  
*Fix:* Add BMI to the DAG as a node on Exercise to BMI to Cancer, and add two sentences: 'Adjusting for BMI blocks part of the effect we want; for the total effect of exercise, leave it out of the adjustment set, or report both and say which question each answers.' Add sex to the DAG or drop it from the example.

**R1-234** (minor) `analysis/report/25d-ethics.qmd:377`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-25.  
*Quote:* Randomized, adequately powered, pre-specified  
*Problem:* Power is not a condition for causal language. An underpowered randomized trial still licenses a causal interpretation of its estimate; what it lacks is precision. The row also suggests 'X reduced Y by delta' without the interval, which the chapter's overlap section (lines 775 to 777) says is the estimand to report.  
*Why it matters:* It teaches students to conflate identification with precision, and it is the template sentence they will copy.  
*Fix:* 'Randomized, analyzed as pre-specified | X reduced Y by delta (95% CI ...) in the trial population; if the interval is wide, say the trial cannot distinguish ... from ...'.

**R1-235** (major) `analysis/report/25d-ethics.qmd:378`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-22.  
*Quote:* the association is consistent with a causal effect but the design cannot establish one  
*Problem:* The row is for an observational design with 'no unmeasured confounding assumed', yet it tells the analyst to retreat to associational language. That is the euphemism the chapter's own 'Causal foundations' section rejects (lines 449 to 459: state the causal question and the assumptions, then report the estimate under them), the learning objective at lines 69 to 71, and the Check at lines 543 to 551. Habit 11 in _habits.md ('say is associated with unless the design licenses causes') has the same tension, which line 455 to 458 tries to reconcile in prose but the table does not reflect.  
*Why it matters:* The causal-language guidance is the chapter's main professional deliverable; two incompatible rules in one chapter leave a student unable to write a target-trial emulation discussion, and a referee would flag it.  
*Fix:* Rewrite the row as: 'Observational, causal question stated, assumptions explicit | Under the stated assumptions (no unmeasured confounding by ..., positivity, correct model), X reduced Y by delta; name the assumptions most likely to fail and how a violation would move the estimate.' Keep the third row for volunteer designs. Align Habit 11 in _habits.md: 'match the verb to the design and its stated assumptions'.

**R1-236** (minor) `analysis/report/25d-ethics.qmd:635`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-27.  
*Quote:* A language model asked to critique a described figure identifies a truncated baseline reliably.  
*Problem:* An unsourced, undated capability claim about language models in a chapter that otherwise sources its claims; it will age within a model generation in either direction.  
*Why it matters:* A skeptical PI will discount the chapter's evidence standard if it asserts tool capabilities from anecdote.  
*Fix:* Delete the two sentences, or reframe as a procedure: 'If you ask a model to critique a figure, give it the axis limits and the encoding explicitly, and check its answer by rendering both versions, as above.'

**R1-237** (minor) `analysis/report/25d-ethics.qmd:946`  
*Viewpoint:* referee. *Evidence:* unverified. *Prior:* new. *Source:* H-cases-26.  
*Quote:* Red versus green is illegible to roughly 8% of men  
*Problem:* The commonly cited figure is about 8 percent of men of Northern European ancestry with some red-green color vision deficiency; prevalence is lower in other populations, and most affected readers have reduced discrimination rather than complete illegibility.  
*Why it matters:* The chapter is about stating to whom an estimate transports; this sentence generalizes a population-specific prevalence.  
*Fix:* 'Red versus green is hard to distinguish for about 1 in 12 men of Northern European ancestry, and fewer in other populations.'


### `25b-communicating.qmd`

**R1-238** (major) `analysis/report/25b-communicating.qmd:51`  
*Viewpoint:* student. *Evidence:* inspected (preface.qmd lines 233 to 249: 25b is in core week 10; 03-team-science is listed 'Outside the core'). *Prior:* new. *Source:* I-close-20.  
*Quote:* **You'll need.** @sec-team-science for the three registers of a  
*Problem:* 25b is a one-quarter core chapter, and its prerequisites card names @sec-team-science, which the preface places outside the core. The chapter's frame also depends on that chapter: Dr. X, the 'three registers of a claim', and the intake question. The core therefore contains a chapter that depends on a non-core chapter, the inconsistency the review prompt asks about.  
*Why it matters:* A one-quarter student meets 'Dr. X' and 'three registers' with no introduction, in the last week of the course.  
*Fix:* Either add @sec-team-science to the core (swap out @sec-ethics or move it to week 9 with @sec-testing), or add two sentences at line 51: 'Dr. X is the heart-failure investigator who brought the HF-HOME question to the statistician (@sec-team-science). The three registers of a claim are causal, associational, and predictive; see @sec-team-science if you skipped it.'

**R1-239** (major) `analysis/report/25b-communicating.qmd:436`  
*Viewpoint:* referee. *Evidence:* verified (grep -n -i -E 'MCID|minimum clinically|clinically important' analysis/report/18-analysis-plan.qmd returned no match). *Prior:* new. *Source:* I-close-13.  
*Quote:* which is why the SAP names it before the data arrive.  
*Problem:* The chapter defines the MCID as 'the reduction the trial was designed to detect' (code comment at 162 to 163). It then says the SAP names the MCID (436 to 437), and the memo prompt cites 'the MCID from the SAP' (831). The canonical SAP in chapter 18 names a design alternative (25 versus 20 percent) and never mentions an MCID. These are different quantities: the design effect is often set larger than the minimum important difference to keep the trial affordable. The classifier also applies the same 5-point threshold to harm (−MCID), an assumption the text does not state. A benefit of 2 points might matter clinically while a harm of 2 points might matter more.  
*Why it matters:* The chapter's whole classification of 'precise null' versus 'inconclusive' hangs on this number. Exercise 1 correctly teaches that an MCID chosen afterward can make any interval a precise null, so attributing it to a SAP that does not contain it is the same flaw in miniature.  
*Fix:* Add to SAP section 8 in chapter 18 one line, 'Minimum clinically important difference: 5 percentage points in either direction, set by the clinical team before enrollment; the design alternative equals it.' Then cite that section in 25b. Alternatively, rename the quantity 'the design difference' throughout 25b and add a sentence: 'Here the design difference stands in for an MCID; in practice they are set separately, and the harm threshold need not equal the benefit threshold.' Add MCID to the glossary (Finding 23 listed it as missing).

**R1-240** (major) `analysis/report/25b-communicating.qmd:773`  
*Viewpoint:* referee. *Evidence:* inspected (18-analysis-plan.qmd lines 1160 to 1176 and 1192 to 1198: primary is the standardized g-computation estimator with a 2,000-resample bootstrap; 25b lines 180 to 194 and 752 compute and label an unadjusted complete-case Wald difference). *Prior:* new (related open item in docs/voice-pass-concerns.md on Comment 3.2). *Source:* I-close-12.  
*Quote:* analyzed as pre-specified in SAP v1.0, tagged before  
*Problem:* The memo is headed 'HF-HOME primary analysis' (752) and says the result was 'analyzed as pre-specified in SAP v1.0'. Its numbers come from `rd_wald()`, the unadjusted complete-case difference. The SAP's primary estimator is the covariate-standardized difference averaged over all randomized patients, which the chapter defers to cumulative exercise 7. The reviewer responses inherit the problem. Comment 3.2 objects to 'a logistic regression' that the chapter never shows. Comment 2.4 quotes the Wald interval as 'the 95% interval' of the primary analysis. Lines 189 to 194 explain the substitution to the reader, but the memo, the document the chapter teaches students to send, does not.  
*Why it matters:* In a chapter about matching words to evidence and about pre-specification, the model memo misstates which analysis was pre-specified. A pharma referee would treat that as a protocol deviation reported as compliance.  
*Fix:* Either compute the standardized estimate and bootstrap interval in `comm-trial` (move the exercise 7 code up, cached) and use it in the memo and responses, or keep the Wald numbers and change the memo line to: 'The pre-specified standardized estimate (SAP v1.0, section 8) is X (CI); the unadjusted complete-case difference shown here agrees to one decimal.' Add a `stopifnot()` that the two agree in classification.

**R1-241** (minor) `analysis/report/25b-communicating.qmd:955`  
*Viewpoint:* referee. *Evidence:* inspected; the legal requirement named in the fix is unverified (not checked on the web). *Prior:* new. *Source:* I-close-22.  
*Quote:* Many journals, funders, and institutional review boards now ask for  
*Problem:* The claim is unsourced and dated by 'now'. The model plain-language summary ends 'so more research is needed', which contradicts the chapter's argument (373 to 388) that HF-HOME is a properly sized, informative result worth more in a meta-analysis than as a headline.  
*Why it matters:* The summary is the one place a participant reads the result, and 'more research is needed' is the cliché the chapter elsewhere trains students to avoid.  
*Fix:* Cite one concrete requirement (for example, the EU Clinical Trials Regulation's lay-summary obligation, after checking its current article and scope) and drop 'now'. End the model summary with: 'The study was large enough to rule out large effects in either direction; it could not tell a small benefit from none.'

**R1-242** (minor) `analysis/report/25b-communicating.qmd:1005`  
*Viewpoint:* referee. *Evidence:* unverified (labeled verified without a URL or command; downgraded by the lead). *Prior:* new. *Source:* I-close-18.  
*Quote:* (CONSORT item 15, [@moher2025consort])  
*Problem:* Item 15 is the CONSORT 2010 number for baseline data. The cited 2025 statement numbers it 25. Item 26 of the 2025 checklist also requires both absolute and relative effect sizes for binary outcomes, and the memo, Comment 2.4 response, and talk report only the absolute risk difference.  
*Why it matters:* The chapter itself warns (1185 to 1187) that citing the wrong version of CONSORT is the error a reviewer catches. Its own citation makes that error.  
*Fix:* Change to '(CONSORT 2025 item 25 [@moher2025consort])'. Add the relative risk with its interval to the memo's Finding line or to the 'What you should know' estimate bullet, computed inline.

**R1-243** (minor) `analysis/report/25b-communicating.qmd:1053`  
*Viewpoint:* student. *Evidence:* verified (https://www.danieldsjoberg.com/gtsummary/reference/tbl_summary.html, accessed 2026-11-26: `missing` default 'adds a missing row only for variables that have missing values'; `missing_text` is the 'string indicating text shown on missing row. Default is "Unknown"'). *Prior:* new. *Source:* I-close-19.  
*Quote:* keeps a visible row for any covariate with incomplete data,  
*Problem:* The text attributes to `missing_text = "Missing"` the behavior of keeping a missing row and preventing a silently shrunk denominator. `missing_text` only relabels the row. The row is shown by the default `missing = "ifany"`. A student who reads this will believe that omitting `missing_text` drops the row.  
*Why it matters:* The section's claim is that a reviewer checks these three choices. A wrong account of what the argument does is a small but teachable tool-behavior error.  
*Fix:* 'Second, `missing = "always"` (stated explicitly, although the default `"ifany"` already shows a row when data are missing) keeps a visible missing row, so the denominator cannot shrink silently; `missing_text = "Missing"` only relabels it from the default "Unknown".' Add `missing = "always"` to the call.

**R1-244** (minor) `analysis/report/25b-communicating.qmd:1189`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (the line 1177 wording is logged open in docs/voice-pass-concerns.md). *Source:* I-close-21.  
*Quote:* Whatever the current list, a design maps to exactly one primary  
*Problem:* 'Exactly one primary guideline' is contradicted three sentences later (1192 to 1195) and by exercise 5's solution, both of which say a paper may owe two. Line 1177, 'A guideline's number changes less often than its content', is unclear: 'number' appears to mean version year.  
*Why it matters:* Students read an absolute rule followed by its exception and cannot tell which governs.  
*Fix:* 'Each claim in a paper maps to one primary guideline, chosen before data are seen; a paper making two kinds of claim may owe two.' At 1177: 'A guideline's version year changes less often than its content.'

**R1-245** (major) `analysis/report/25b-communicating.qmd:1201`  
*Viewpoint:* referee. *Evidence:* verified (CONSORT 2025 checklist item 26, 'result for each group, and the estimated effect size and its precision (such as 95% confidence interval)'; no item requires a p-value; source as in I-close-15, accessed 2026-11-26). *Prior:* new (logged open in docs/voice-pass-concerns.md, still present). *Source:* I-close-17.  
*Quote:* no requirement to report a primary endpoint's p-value prominently; CONSORT does.  
*Problem:* CONSORT does not require a prominent primary p-value. It requires the effect size and its precision and, for binary outcomes, both absolute and relative effect sizes. The Pitfall's argument also misstates the mechanism of guideline shopping. The temptation is to report a randomized comparison as if it were observational in order to escape CONSORT's flow diagram and harms items, not to avoid a p-value.  
*Why it matters:* The chapter elsewhere teaches estimate-and-interval over p-values (1482 to 1484, the Harrell checklist). Attributing a p-value mandate to CONSORT contradicts that and is factually wrong.  
*Fix:* 'CONSORT requires the effect estimate with its precision for every primary and secondary outcome, a participant flow diagram, and all harms, items STROBE does not ask of a randomized comparison. A team whose primary analysis disappointed can be tempted to describe the trial's secondary comparisons in STROBE's looser terms.'

**R1-246** (major) `analysis/report/25b-communicating.qmd:1334`  
*Viewpoint:* referee. *Evidence:* inspected (18-analysis-plan.qmd lines 1140 to 1142: 'open- label RCT'; 25b line 796 'Open-label design'). *Prior:* new. *Source:* I-close-14.  
*Quote:* the SAP, deposited before unblinding,  
*Problem:* HF-HOME is open-label, as the SAP and the memo's own caveat 2 say. Yet the chapter repeatedly anchors pre-specification to 'unblinding' (774, 1206, 1334, 1388, 1471). In an open-label trial there is no treatment blind to break, and the novice reader is never told what event the word refers to. The capstone uses the precise criterion: the SAP tag predates the first code that reads `outcomes.csv`. 'Database lock' (line 3) is also used without definition.  
*Why it matters:* A referee reads 'unblinding' in an open-label trial as a sign the author does not know the design. A student learns a term that does not apply and has no definition for it.  
*Fix:* Replace each instance with 'before any comparison of outcomes by arm' or 'before the outcome file was read'. Define once at first use: 'database lock, the point after which the trial's data may no longer be edited'. If the intent is a statistician kept blind to aggregate results by arm, say so once, in those words.

**R1-247** (major) `analysis/report/25b-communicating.qmd:1336`  
*Viewpoint:* referee. *Evidence:* verified for CONSORT (CONSORT 2025 checklist, item 28, 'Any other analyses performed, including subgroup and sensitivity analyses, distinguishing pre-specified from post hoc', from https://www.ideal-collaboration.net/wp-content/uploads/2025/12/CONSORT_2025_editable_checklist.pdf, a host copy of the BMJ checklist, accessed 2026-11-26, read with pdftotext); inspected for the contradiction. *Prior:* new. *Source:* I-close-15.  
*Quote:* promoting a stratum chosen after seeing the  
*Problem:* The response to Comment 2.1 declines the reduced-EF subgroup because it is 'a stratum chosen after seeing the data', and the Check at 1449 to 1452 repeats 'A subgroup chosen after the data were seen'. The same chapter calls EF the 'pre-specified ejection-fraction (EF) stratum' (1275). The memo recommends 'no subgroup analyses beyond the pre-specified ejection-fraction strata' (803 to 804). Ejection fraction is a stratification factor named in the SAP. The correct ground for declining is that the subgroup was pre-specified as supportive (or as a stratification factor), not as a confirmatory hypothesis with its own error control, and that the interaction test is uninformative. 'Post hoc' is not the ground.  
*Why it matters:* The response models how to defend inferential status. Defending it with a false premise, which the reviewer can refute from the SAP, is the failure the section warns against.  
*Fix:* Rewrite the decline: 'Ejection-fraction stratum was a stratification factor and a pre-specified supportive subgroup (SAP section 7), not a confirmatory hypothesis; the SAP spends its alpha on the primary analysis alone. The interaction test gives p = X, and the trial was not powered for it. We report the subgroup as pre-specified supportive, per CONSORT 2025 item 28.' Adjust the Check to a subgroup that was not pre-specified (for example, age over 75).

**R1-248** (major) `analysis/report/25b-communicating.qmd:1339`  
*Viewpoint:* referee. *Evidence:* inspected (the only guard at 1299 asserts `rd_reduced > rd_preserved`; the memo guard at 746 to 747 checks only `pattern`, `n_harm`, and `n_obs`). *Prior:* new. *Source:* I-close-16.  
*Quote:* between strata is well within what sampling variation produces  
*Problem:* The chapter states that a hidden assertion stops the render 'if a data correction changes the pattern the memo's words describe' (817 to 819), and extends Habit 10 to interpretive words. Several interpretive claims are not guarded. 'Well within what sampling variation produces' (1339) would be false if `p_int` were small. 'About as narrow as the design promised' and 'about half the planned one' (383 to 384) are typed comparisons. The opening's 'fell by two and a half points' (10) is a typed number in the chapter that teaches 'never typed' (122 to 128).  
*Why it matters:* The chapter's claim to model Habit 10 for words is its distinctive contribution. Unguarded interpretive claims show the student that the rule is aspirational.  
*Fix:* Add `p_int > 0.2` and a ratio check (for example `abs(diff / mcid - 0.5) < 0.15`, plus a CI-width check against the design's expected half-width) to the `comm-memo-guard` chunk, and replace line 10's number with inline code, or with 'by a little over two points', which survives small corrections.

**R1-249** (minor) `analysis/report/25b-communicating.qmd:1631`  
*Viewpoint:* student. *Evidence:* inspected (G-instructor-guide.qmd lines 332 to 333 and 1145 to 1146 cite a 'limit of three' for Further reading). *Prior:* new. *Source:* I-close-23.  
*Quote:* - [@gallifant2025tripodllm], the current reporting guideline for  
*Problem:* The chapter lists four Further reading items, breaking the book's own limit of three. The fourth calls TRIPOD-LLM 'the current' guideline, an aging phrase.  
*Why it matters:* This is minor in itself, but it is the kind of inconsistency that signals an unedited late addition.  
*Fix:* Cut the TRIPOD-LLM item (it is already cited in the guideline table at 1151) or replace one item. Drop 'current'.


### `25c-federal.qmd`

**R1-250** (major) `analysis/report/25c-federal.qmd:115`  
*Viewpoint:* referee. *Evidence:* unverified. *Prior:* new. *Source:* H-cases-31.  
*Quote:* Clinical trials registered and results reported on ClinicalTrials.gov  
*Problem:* The dated table that the chapter makes its central device is incomplete in ways a pharmaceutical referee would notice. (1) Registration and results reporting appear only as an NIH policy, without the statutory requirement (FDAAA section 801 and its rule at 42 CFR Part 11) that applies to applicable clinical trials whatever the funder; the book never names either (grep). (2) The NSF, multi-agency, and FDA rows have no effective date, and four of seven rows are unverified (lines 115 to 118); the FDA row omits the study-data-standards dates (studies starting after 17 December 2016 for NDAs, BLAs, and ANDAs; a year later for commercial INDs, from memory). (3) The NIH GDS Policy and Certificates of Confidentiality, both of which govern what may be shared, are absent. The blank cells were recorded in docs/voice-pass-concerns.md and persist at HEAD; the missing requirements are new.  
*Why it matters:* A table with a Verified column signals completeness; a student will treat absent rows as not applicable.  
*Fix:* Add rows for FDAAA 801 and 42 CFR Part 11 (applicable clinical trials, any funder), the NIH GDS Policy, and Certificates of Confidentiality (issued automatically to NIH-funded research collecting identifiable sensitive information); fill or delete the blank rows; have K-web verify each date. Add a caption note that 42 CFR Part 11 is unrelated to 21 CFR Part 11 (electronic records), which 19-cdisc discusses.

**R1-251** (minor) `analysis/report/25c-federal.qmd:143`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-35.  
*Quote:* For a project funded by more than one agency, the most restrictive policy applies.  
*Problem:* There is no single 'most restrictive policy'; each award's terms apply in full, and policies differ on different dimensions (embargo, data scope, plan length, repository), so the project must satisfy every requirement of every funder at once.  
*Why it matters:* A student may pick one policy as governing and miss another funder's distinct requirement.  
*Fix:* 'For a project funded by more than one agency, every funder's terms apply; meet each requirement of each policy, which usually means the strictest version of each element.'

**R1-252** (minor) `analysis/report/25c-federal.qmd:164`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-33.  
*Quote:* Each entry below was checked against a primary source on the date given.  
*Problem:* The box then says the EU AI Act status rests on 'secondary sources' that 'disagreed' (lines 219 to 220) and that NOT-OD-23-149 'was not re-verified for this edition' (lines 207 to 208). In the main table, the OSTP row is marked Verified 2026-10-09 while its footnote says 'Checked against secondary sources' (line 126). The caption defines Verified as checked 'against its source'.  
*Why it matters:* The chapter teaches that a Verified column is what makes a policy table trustworthy; using it loosely undermines the device.  
*Fix:* Change line 164 to 'Each entry states how it was checked and when'; mark the OSTP row 'secondary, 2026-10-09' and the two unverified items 'not verified'.

**R1-253** (minor) `analysis/report/25c-federal.qmd:177`  
*Viewpoint:* referee. *Evidence:* verified (https://www.fda.gov/regulatory-information/search-fda-guidance-documents/considerations-use-artificial-intelligence-support-regulatory-decision-making-drug-and-biological and https://www.fda.gov/about-fda/center-drug-evaluation-and-research-cder/artificial-intelligence-drug-development, accessed 2026-11-26). *Prior:* new. *Source:* K-web-13.  
*Quote:* As of this writing the guidance has not been finalized.  
*Problem:* The claim is still correct (the FDA database lists the January 2025 guidance as 'Draft', docket FDA-2024-D-4689). The box omits a related January 2026 item that FDA's AI page lists: 'Guiding Principles of Good AI Practice in Drug Development', ten principles developed by CDER and CBER with the EMA. That is the only joint FDA and EMA AI document a pharma statistician is likely to be asked about.  
*Why it matters:* The box claims to cover the AI regulatory fronts touching analysis; a pharma referee will notice the omission.  
*Fix:* Add one sentence: 'In January 2026 the FDA and the EMA jointly published ten guiding principles of good AI practice in drug development; they are principles, not binding guidance.'

**R1-254** (minor) `analysis/report/25c-federal.qmd:200`  
*Viewpoint:* PI. *Evidence:* verified (https://grants.nih.gov/grants/guide/notice-files/NOT-OD-25-132.html, accessed 2026-11-26). *Prior:* new. *Source:* K-web-12.  
*Quote:* An application substantially generated by AI, rather than lightly edited with AI assistance, is not treated as the applicant's original work.  
*Problem:* The notice's operative wording is stronger: 'NIH will not consider applications that are either substantially developed by AI', including applications with sections substantially developed by AI, and post-award detection can be referred to the Office of Research Integrity. 'Not treated as original work' understates the consequence (the application is not considered). The notice also caps each PI at six new, renewal, resubmission, or revision applications per calendar year, which the book omits. Dates (released 17 July 2025; applications received on or after 25 September 2025) are correct.  
*Why it matters:* A PI reading this will underestimate the consequence of AI-drafted grant text.  
*Fix:* 'NIH will not consider an application substantially developed by AI, in whole or in any section; light editing with AI assistance is not barred. The same notice limits each PI to six applications per calendar year.'

**R1-255** (major) `analysis/report/25c-federal.qmd:217`  
*Viewpoint:* referee. *Evidence:* secondary source only (law-firm summary, https://www.lewissilkin.com/insights/2026/07/27/the-digital-omnibus-on-ai-enters-into-force-today-102nedo, accessed 2026-11-26); the EUR-Lex text could not be opened, so confirm the Official Journal reference before printing. *Prior:* new. *Source:* K-web-08.  
*Quote:* legislative package (sometimes called the 'AI Omnibus') was in negotiation during 2026 to delay parts of the high-risk-system timeline.  
*Problem:* The Digital Omnibus on AI was published in the Official Journal on 24 July 2026 (OJ L 2026/1744) and entered into force on 27 July 2026. It moved Annex III high-risk obligations from 2 August 2026 to 2 December 2027 and Annex I (product-embedded) obligations to 2 August 2028. Most Article 50 transparency duties still applied from 2 August 2026, with a grace period to 2 December 2026 for synthetic-content marking by systems already on the market. The box (lines 211 to 225) still says the package was in negotiation and that adoption is 'Unverified as of this writing'.  
*Why it matters:* The book tells readers to name the applicable AI rule in a protocol or DMSP; the date it leaves them to look up is now settled and different from the one the box prints (2 August 2026).  
*Fix:* Replace lines 215 to 225 with: 'Transparency duties under Article 50 applied from 2 August 2026. The Digital Omnibus on AI (published 24 July 2026, in force 27 July 2026) moved high-risk obligations to 2 December 2027 for Annex III systems, such as clinical decision support, and to 2 August 2028 for AI embedded in regulated products such as medical devices.' Confirm the OJ reference on EUR-Lex before printing and date the box.

**R1-256** (major) `analysis/report/25c-federal.qmd:225`  
*Viewpoint:* referee. *Evidence:* verified (https://artificialintelligenceact.eu/annex/3/ and https://artificialintelligenceact.eu/article/113/, accessed 2026-11-26; a secondary site that reproduces the Regulation, not EUR-Lex). *Prior:* new. *Source:* H-cases-29.  
*Quote:* high-risk AI system under Annex III (for example, one used in a clinical decision-support role).  
*Problem:* Annex III's health-related entries are life and health insurance risk pricing and emergency call classification, dispatch, and 'emergency healthcare patient triage systems' (point 5). Clinical decision-support software is ordinarily a medical device under the MDR and is high-risk through Article 6(1) and Annex I, which has a later application date than Annex III. The Article 113 page on the same site displays an amended text with Annex III obligations from 2 December 2027 and Annex I from 2 August 2028; I could not confirm on a primary source whether that amendment has been adopted (route to K-web).  
*Why it matters:* A biostatistician building a clinical prediction pipeline would look up the wrong annex and the wrong compliance date.  
*Fix:* 'particularly for any analysis pipeline that is part of a medical device (high-risk through Article 6(1) and Annex I) or that triages emergency patients (Annex III, point 5)'. State both application dates in the dated box once K-web confirms them on EUR-Lex.

**R1-257** (major) `analysis/report/25c-federal.qmd:325`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-30.  
*Quote:* Gene-expression or sequencing data | Usually not, for non-human studies | GEO, SRA | Open  
*Problem:* The row covers all sequencing data but answers only for non-human studies. Human sequence data are genomic data under the NIH Genomic Data Sharing (GDS) Policy and individual-level reads go to controlled access (dbGaP or the protected tier of SRA), not open SRA. The GDS Policy, which is the binding reason dbGaP exists for the genotype row above, is not named anywhere in the book (grep for 'Genomic Data Sharing' and 'GDS policy' returns nothing).  
*Why it matters:* A student with human RNA-seq reads the row as 'GEO, SRA, Open'. Raw human reads are potentially identifying, so this is a disclosure risk if acted on.  
*Fix:* Split the row: 'Gene expression or sequencing, non-human | No | GEO, SRA | Open' and 'Human sequence or genotype data | Yes, potentially identifying | dbGaP (with SRA protected data) under the NIH GDS Policy | Controlled; processed summary data in GEO only if non-identifying'. Add the GDS Policy to tbl-federal-asof.

**R1-258** (minor) `analysis/report/25c-federal.qmd:327`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-32.  
*Quote:* Code, data dictionary, summary tables | No | GitHub, archived to Zenodo | Open  
*Problem:* Summary tables derived from participant data can disclose individuals through small cells (the HF-HOME race table in 25d's exercise 5 has groups of 24 and 27 patients split by arm and outcome). The row answers 'No' to PHI without any small-cell or output-disclosure check, although 02c's trusted-research-environment section covers output disclosure control.  
*Why it matters:* Small-cell suppression is standard practice (many data providers set thresholds such as 11), and a student will deposit unchecked tables openly.  
*Fix:* Change the cell to 'No, after a small-cell check (@sec-deident-practice)', and add a row to the deposit manifest exercise that flags any table cell below a stated threshold.

**R1-259** (minor) `analysis/report/25c-federal.qmd:467`  
*Viewpoint:* referee. *Evidence:* verified (https://cran.r-project.org/src/contrib/PACKAGES, accessed 2026-11-26: 25,888 packages; License fields containing 'MIT' 7,520, about 29 percent; containing 'GPL' 16,692, about 64 percent). *Prior:* new. *Source:* H-cases-34.  
*Quote:* It is also what most CRAN packages use  
*Problem:* GPL-family licenses are the majority on CRAN; MIT is used by under a third of packages.  
*Why it matters:* A false fact in a section whose purpose is to guide a legal choice.  
*Fix:* 'It is one of the two most common licenses on CRAN, after the GPL family, and usethis::use_mit_license() writes it in one call.'

**R1-260** (minor) `analysis/report/25c-federal.qmd:558`  
*Viewpoint:* student. *Evidence:* inferred. *Prior:* new. *Source:* H-cases-36.  
*Quote:* `CITATION.cff` as part of the release checklist, in the same commit that bumps the version tag.  
*Problem:* A version-specific Zenodo DOI is minted only after the GitHub release is published from the tag, so it cannot be written into the tagged commit; line 527 to 528 says the DOI is 'filled in after the Zenodo release exists', which contradicts this Pitfall. The archived snapshot of a release can therefore never contain its own version DOI.  
*Why it matters:* A student following both instructions will either delay the tag or move it after the DOI exists, which breaks the 'tag marks the commit the paper was rendered from' rule (23:1000).  
*Fix:* 'Put the concept DOI (which resolves to the latest version) in CITATION.cff once; cite the version DOI in the paper. Bump version and date-released in the commit that is tagged.'

**R1-261** (blocking) `analysis/report/25c-federal.qmd:634`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* H-cases-28. Lead: Confirmed by the lead in source (25c-federal.qmd:612-640): every raw HF-HOME file, including the identifier-bearing ones, is assigned to 'Controlled access, de-identified release', and the stopifnot() checks only the open rows.  
*Quote:* destination = "Controlled access, de-identified release") |>  
*Problem:* The deposit manifest, the chapter's 'check that runs before anything leaves the institution' (lines 18 to 19), assigns every raw HF-HOME file to the controlled-access deposit, including demographics.csv, whose header carries mrn, first_name, last_name, dob, zip, and phone (inspected), and crf_export.csv with dob and discharge_date. The stopifnot() at lines 643 to 644 checks identifier columns only for files bound for Zenodo, and the prose at lines 652 to 653 says the participant-level files 'belong under controlled access with the de-identified release'. The manifest therefore approves raw identifier-bearing files for deposit in a repository that accepts only de-identified data. This is the same class of error as Part 6 Tier 1 row '25c:414-419' (PHI deposited in dbGaP and TCIA), recurring in the executable check after the prose was fixed.  
*Why it matters:* A student who adapts the solution to a real trial will list the raw PHI files as the controlled-access deposit and see the assertion pass. Harm if acted on.  
*Fix:* Build the manifest from the de-identified release files produced in @sec-deident-practice, not from raw_data/hfhome, and assert for every row leaving the institution: stopifnot(all(deposit$identifier_columns == '')). Change lines 652 to 653 to 'Their de-identified versions belong under controlled access; the raw files never leave the institution.'


### `25-synthesis.qmd`

**R1-262** (blocking) `analysis/report/25-synthesis.qmd:122`  
*Viewpoint:* student. *Evidence:* verified (https://docs.github.com/en/repositories/archiving-a-github-repository/referencing-and-citing-content, accessed 2026-11-26: 'Zenodo can only access public repositories, so make sure the repository you want to archive is public.'). *Prior:* new. *Source:* I-close-01. Lead: Confirmed by the lead in source: artifact 1 is 'a private Git repository' (25-synthesis.qmd:121-122) and the cheat sheet prescribes 'GitHub release with Zenodo sandbox' (417). That the integration sees only public repositories rests on the agent's reading of the GitHub documentation.  
*Quote:* **A compendium** in a private Git repository, with the five pillars (@sec-zzcollab-pillars)  
*Problem:* Artifact 1 requires a private repository, and the cheat sheet (line 417) prescribes 'GitHub release with Zenodo sandbox' for the deposit. Zenodo's GitHub integration cannot see private repositories, so a student who follows both instructions cannot complete milestone 10 by the route the book names. Nothing in the chapter says to make the repository public at release time or to upload an archive by hand.  
*Why it matters:* The capstone is the assessment for the second quarter. A blocked final milestone, discovered in week 8, is the outcome the 'done when' design is meant to prevent, and the student has no way to diagnose it from the book.  
*Fix:* In the Release row of the cheat sheet and in milestone 10, give the route that works with a private repository: 'Create the release archive with `git archive --format=zip v1.0 -o hfhome-v1.0.zip`, then upload it to a new record at sandbox.zenodo.org by hand (or with the Zenodo REST API). The GitHub integration works only for public repositories.' Alternatively, permit a public repository for the synthetic data and say why that is acceptable here and not for real PHI.

**R1-263** (blocking) `analysis/report/25-synthesis.qmd:146`  
*Viewpoint:* referee. *Evidence:* inspected (lines 122 to 147, 189, 196, 317, 383 to 386; 25b lines 1553 to 1561 use demographics.csv for age and sex). *Prior:* new. *Source:* I-close-02. Lead: Confirmed by the lead in source: raw files are committed 'unchanged' (122-124), demographics.csv must 'never appear in the deposit' (146-147), and milestone 10 requires a rebuild 'from the DOI' (196).  
*Quote:* and never appears in the deposit.  
*Problem:* The chapter sets three requirements that cannot all hold. (1) `demographics.csv`, treated as PHI, never appears in the deposit (146 to 147). (2) The raw files are committed unchanged (122 to 124, milestone 2 at 188) and every number is rebuilt 'from the raw export' by one command (189, 385 to 386). (3) A classmate rebuilds the report 'from the DOI in a fresh container' (196), and rubric row 1 rewards a rebuild 'from the DOI alone' (317). The SAP's standardized estimator needs age and sex from `demographics.csv`. Moreover, a deposit made with the GitHub-Zenodo integration archives the whole repository at the tag (GitHub documentation, as in I-close-01), so the identifier file would be deposited by default. Separately, committing that file to a GitHub-hosted repository and running it through GitHub Actions contradicts 'it never leaves the compendium' for any real PHI, and the chapter does not note the difference.  
*Why it matters:* The capstone is where the habit of keeping identifiers out of a deposit is assessed, and the prescribed workflow deposits them. A referee reading this as a model for a real trial would object. A student cannot satisfy the rubric without violating the PHI rule.  
*Fix:* Give the pipeline two entry points and say so in milestone 6 and 10: 'The public rebuild starts from the de-identified release; the full rebuild from raw files is run in the clean-room check and documented, not deposited.' Keep `raw_data/demographics.csv` out of the tagged tree (for example, `.gitignore` it and record only its checksum), and add a sentence: 'With real PHI, the raw files would not be pushed to GitHub or processed by hosted CI at all; your institution's approved storage replaces both.'

**R1-264** (major) `analysis/report/25-synthesis.qmd:191`  
*Viewpoint:* student. *Evidence:* inspected (milestone table 185 to 198; schedule 280 to 291; `wc -w` on second-quarter chapters: 18-analysis-plan 11,154 words, 20-testing 13,355). *Prior:* new. *Source:* I-close-05. Lead: Confirmed by the lead in source: milestone 5 tests 'the joins, and the primary estimate' (191), which are milestones 6 and 7.  
*Quote:* A `tinytest` suite on the cleaner, the joins, and the primary estimate  
*Problem:* Milestone 5 is due in week 4 and requires tests on the joins and the primary estimate. The joins are milestone 6 (week 5) and the primary analysis is milestone 7 (week 6). In addition, the primary estimate reads `outcomes.csv`, which week 4 is meant to keep sealed until the SAP tag. Week 4 also carries the heaviest reading of the term: the two longest chapters in the book, about 24,500 words including code. In that same week students write a SAP, tag it, write a DMSP, and stand up CI, all tied to chapters read that week.  
*Why it matters:* A student cannot meet the 'done when' criterion on time without working out of order. Working out of order around the outcome seal is the pre-specification failure the capstone grades.  
*Fix:* Split milestone 5. 5a (week 4): tests on the cleaner and a CI workflow, with the planted Site E bug as the criterion. 5b (due with milestone 7): tests on the joins' row counts and an independent re-derivation of the primary estimate. Move @sec-testing to week 3 with @sec-cloud, or move @sec-cloud to week 9, which has no reading.

**R1-265** (blocking) `analysis/report/25-synthesis.qmd:225`  
*Viewpoint:* student. *Evidence:* inspected (10-zzcollab.qmd lines 1307 to 1310 and 1320 to 1330; the hand-assembled route at 10-zzcollab.qmd lines 510 to 900 builds with `docker build`/`docker run` and has no Makefile). *Prior:* new. *Source:* I-close-04. Lead: Confirmed by the lead in source (219-226, 416): make docker-build and make docker-render with no disclosure that they are zzcollab targets.  
*Quote:* make docker-render REPORT=analysis/paper/paper.qmd  
*Problem:* The clean-room Verification (221 to 226) and the cheat sheet (416) use `make docker-build` and `make docker-render REPORT=...`. These are Makefile targets of the authors' `zzcollab` framework, presented without disclosure. They also contradict chapter 10, which says `make docker-render` renders an R Markdown report and that `make docker-render-qmd` renders `analysis/report/index.qmd`. Chapter 10 never mentions a `REPORT=` variable. A student who assembled the compendium by hand, the route the book teaches first, has no Makefile at all.  
*Why it matters:* The clean-room check is the capstone's central reproducibility test (rubric row 4 'Exemplary'). For the community-tool reader it fails at the first command. This also breaks the settled author-tool rule that a reader without `zz*` tools can follow every chapter.  
*Fix:* Show the tool-neutral commands first, copied from 10-zzcollab's build section: `docker build -t hfhome-check .` then `docker run --rm -v "$(pwd)/analysis/paper:/work/analysis/paper" hfhome-check`. Follow with: 'If you scaffolded with `zzcollab` (written by this book's authors), the equivalent targets are listed in @tbl-zzcollab-make.' Then reconcile the target name and `REPORT=` usage with chapter 10 against the current zzcollab repository.

**R1-266** (minor) `analysis/report/25-synthesis.qmd:264`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* I-close-08.  
*Quote:* `git log --follow -- <file>` on the scripts that read the  
*Problem:* `git log --follow -- <file>` lists commits that touched a file. It does not find the first commit in which any script began to read `outcomes.csv`, which is what milestone 4 needs: an existing script can acquire the read later, or a new script can be added under any name. The pickaxe search finds it directly. The same imprecision recurs in the quiz answer at line 439.  
*Why it matters:* The tag-before-outcome check is the capstone's evidence of pre-specification. It should be shown with the command that answers the question.  
*Fix:* Replace with: 'A reviewer runs `git log --reverse -S outcomes.csv --format="%h %ad %s" --date=iso` to find the first commit that introduced a read of the outcome file in any script, and compares its date with `git log -1 --format=%ad sap-v1.0`.'

**R1-267** (minor) `analysis/report/25-synthesis.qmd:289`  
*Viewpoint:* student. *Evidence:* inspected (part-8.qmd line 6; schedule rows 286 and 289). *Prior:* new. *Source:* I-close-09.  
*Quote:* @sec-federal, this chapter  
*Problem:* The schedule assigns 'this chapter' as reading in week 8, but students need the capstone chapter in week 1 to start milestone 1. Also, part-8.qmd line 6 says the capstone 'assumes every part before it, with Part VI optional', while week 5 assigns both Part VI chapters as reading without marking them optional.  
*Why it matters:* These are small contradictions, but they sit in the one table an instructor will copy into a syllabus.  
*Fix:* Week 1 reading: '@sec-quarto; this chapter (the project and milestones sections)'. Week 5: '@sec-cdisc, @sec-sas (optional; pharmaceutical track)', with 'or catch-up week' for others.

**R1-268** (major) `analysis/report/25-synthesis.qmd:308`  
*Viewpoint:* PI. *Evidence:* inspected (rubric table 315 to 332). *Prior:* new. *Source:* I-close-06.  
*Quote:* Two students who reach different conclusions from the same data can both earn full marks.  
*Problem:* The rubric has twelve process rows and no row for statistical validity: whether the estimator targets the SAP's estimand, whether the analysis set is the randomized population, whether the per-protocol 'immortal-time trap' was avoided. Rows 5 and 11 touch pre-specification and verbs, but a student who pre-specifies and correctly reports a wrong analysis can score 36 of 36. The statement that a student whose estimate matches the generator's 'can fail' compounds the impression.  
*Why it matters:* This confirms objection (a) of the skeptical PI, that tooling displaces methods. A rubric that cannot award fewer marks for a wrong estimand is hard to defend to a biostatistics faculty, and the pharma referee would not accept it as a model.  
*Fix:* Add a thirteenth row, 'The analysis answers the estimand': 'Not yet' means a per-protocol or as-treated comparison is presented as primary, or the denominator is not the randomized population. 'Meets' means the SAP's standardized estimator on the randomized population, with the complete-case limitation stated. 'Exemplary' adds an independent re-derivation that agrees. Then reword line 308 to: 'Two students whose defensible analyses reach different conclusions can both earn full marks; an analysis that answers the wrong question cannot.'

**R1-269** (major) `analysis/report/25-synthesis.qmd:388`  
*Viewpoint:* referee. *Evidence:* inspected for the text; the history (later findings of research misconduct against the principal investigator) is from general knowledge and unverified here. *Prior:* new. *Source:* I-close-07.  
*Quote:* The Duke errors were of exactly these kinds. In a compendium like yours they are found in an afternoon  
*Problem:* The paragraph claims that the Duke errors (offset gene lists, reversed labels) were 'of exactly these kinds' as a misread Site E identifier or a SAP changed after unblinding, and that a compendium finds them 'in an afternoon'. Reversed sensitive/resistant labels are not caught by an identifier assertion or by `git log`. The case also later involved falsified data, which no compendium detects. The next sentence's hedge ('Reproducibility cannot guarantee correctness') is right, but the overclaim comes first.  
*Why it matters:* This is the closing persuasive paragraph of the book. A skeptical PI or referee who knows the Duke case will discount the whole argument on one overstatement. The honest claim, that a compendium makes the forensic reconstruction cheap and possible for anyone, is strong enough on its own.  
*Fix:* Replace lines 388 to 391 with: 'The Duke errors were of the kinds a compendium makes visible: misaligned rows and swapped labels in a pipeline no outsider could rerun. With the code, data, and environment deposited, the two statisticians' months of reconstruction become a rerun and a diff. Deliberate falsification, which the Duke case also involved, is outside what any workflow can catch.'

**R1-270** (minor) `analysis/report/25-synthesis.qmd:410`  
*Viewpoint:* PI. *Evidence:* inspected (also lines 369 to 371). *Prior:* new. *Source:* I-close-10.  
*Quote:* Layout of @sec-zzcollab-assemble, or `zzc tidyverse`  
*Problem:* The community route comes first, which is correct. However, the authors' `zzc` command appears in the cheat sheet without disclosure at the point of use, and the closing paragraph (369 to 371) calls `zzcollab` optional without saying who wrote it.  
*Why it matters:* Settled decisions 5 and 22 require disclosure at the point of use, and the capstone is the page a student will reread most.  
*Fix:* 'Layout of @sec-zzcollab-assemble, or `zzc tidyverse` (the authors' `zzcollab`, optional)'.

**R1-271** (major) `analysis/report/25-synthesis.qmd:417`  
*Viewpoint:* student. *Evidence:* verified for the prefix (https://developers.zenodo.org/, accessed 2026-11-26: 'The sandbox environment will issue test DOIs using the 10.5072 prefix instead of Zenodo's normal prefix (10.5281)', and the sandbox 'can be cleaned at anytime'); non-resolution through doi.org is inferred from 10.5072 being a test prefix and from third-party reports, not from a primary statement. *Prior:* new. *Source:* I-close-03.  
*Quote:* GitHub release with Zenodo sandbox | Test DOI resolves  
*Problem:* The check 'Test DOI resolves' and milestone 10's 'rebuilds the report from the DOI' (196) assume a sandbox DOI behaves like a production DOI. Sandbox DOIs carry the 10.5072 test prefix, are not registered for resolution, and the records can be wiped at any time. A student who pastes the DOI into doi.org will see a failure and conclude that the deposit failed.  
*Why it matters:* A check that fails when the work is correct teaches the student to ignore checks, the opposite of the book's motto.  
*Fix:* Replace the check with 'The record page on sandbox.zenodo.org shows the files and a 10.5072 test DOI; the DOI does not resolve through doi.org, by design.' In milestone 10, say 'from the sandbox record' instead of 'from the DOI', and warn that sandbox records may be deleted, so the grader should rebuild within the term.

**R1-272** (minor) `analysis/report/25-synthesis.qmd:450`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (logged open in docs/voice-pass-concerns.md, still present). *Source:* I-close-11.  
*Quote:* The lockfile (`renv.lock`) and the Dockerfile, which pin the  
*Problem:* Quiz question 3 (line 97 to 98) asks for 'three files'. The answer names three and then says the raw data and scripts 'must be in the deposit too', so the correct answer is more than three, and the raw-data part contradicts line 147 (see I-close-02).  
*Why it matters:* A quiz whose answer rejects its own question undermines the 'Ready to start?' device.  
*Fix:* Reword the question: 'Which files must exist for them to rebuild your memo's numbers, and which of them pin the environment?' The answer then lists the lockfile, the Dockerfile, the report source, the scripts, and the de-identified data, and names the two that pin the environment.


### `C-alternative-wrangling.qmd`

**R1-273** (minor) `analysis/report/C-alternative-wrangling.qmd:114`  
*Viewpoint:* referee. *Evidence:* inferred. *Prior:* new. *Source:* J-cross-22.  
*Quote:* On a million-row cohort this is the difference between an instantaneous update and a multi-second one.  
*Problem:* Since R 3.1.0, adding or replacing a column copies the list of column pointers, not every column, so `mutate()` on a million rows typically takes milliseconds; the multi-second figure is not supported. Related overstatements: 'much faster than base R or dplyr on any dataset above a few million rows' (73-74); 'Before the tidyverse stabilized in 2016, essentially all R data manipulation was base R' (34-35), which ignores data.table (2006) and plyr (2008); line 155-156 says Parquet is read 'faster than a native `data.frame` can', which compares a reader to a data structure. Not timed by this reviewer.  
*Why it matters:* A referee reads unmeasured performance claims as advocacy; the book elsewhere insists on computed numbers.  
*Fix:* 'By-reference assignment avoids even the shallow copy, which matters most inside loops over many groups or columns; measure with `bench::mark()` before choosing a paradigm for speed.' Replace 34-35 with 'Before the tidyverse, most R data manipulation was base R, with `plyr` and `data.table` as the main alternatives.'

**R1-274** (minor) `analysis/report/C-alternative-wrangling.qmd:196`  
*Viewpoint:* student. *Evidence:* unverified. *Prior:* new. *Source:* J-cross-23.  
*Quote:* As of early 2026 the R binding is usable but not mature enough to recommend as a default.  
*Problem:* The `polars` status is stated three times (30, 196-198, 229), each 'as of early 2026', and the appendix opens with 'in 2026' (8). The R binding's release status as of November 2026 was not checked. Exercise 2 (242-243) says `tools::dependsOnPkgs('data.table')` lists packages that import data.table, but its default `recursive = TRUE` also returns indirect dependents (inferred from the documented default).  
*Why it matters:* Three copies of a perishable fact age three times; house rule 9 asks for one dated box.  
*Fix:* Keep one dated sentence in the `polars` section ('Status as of 2026-11: ...', after checking the current CRAN or r-universe release) and make the table cell and bullet say 'see the `polars` section'. Use `tools::dependsOnPkgs('data.table', recursive = FALSE)`.


### `D-peer-survey.qmd`

**R1-275** (minor) `analysis/report/D-peer-survey.qmd:14`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* new. *Source:* J-cross-24.  
*Quote:* The survey covers master's-level curricula in biostatistics and allied statistical-computing courses at United States institutions.  
*Problem:* The survey that justifies seven chapters (5-8) covers US biostatistics programs only, with most sources dated 2024. The plan's October coverage sweep (REFACTOR-PLAN.md:3000-3004: 27 courses including Canada, UK, Europe, Data Carpentry, and an industry course) is not reflected. Line 79-80 calls Broman's book the peer treatment of 'the reproducibility material in Part I', which now sits mainly in Parts II and IV.  
*Why it matters:* For the data science reader and for currency, a 2024 biostatistics-only survey is weaker evidence than the book already holds.  
*Fix:* Add a short section 'The 2026 coverage sweep' summarizing the plan's 13.1 table (counts by source type, read-in-full status) and adding at least three data science MS curricula. Change 'Part I' to 'Parts II and IV'.


### `E-lab-software.qmd`

**R1-276** (major) `analysis/report/E-lab-software.qmd:26`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* fix for Finding 29 incomplete. *Source:* J-cross-02.  
*Quote:* @sec-zzcollab is about `zzcollab` and cannot be separated from it  
*Problem:* Two of the appendix's central claims are stale. (a) The chapter is now the tool-neutral 'Assembling the Compendium', with zzcollab in an optional section that 'nothing else in the book depends on' (10-zzcollab.qmd:1237-1239). (b) Lines 28-32 say the case studies 'use `zztable1` and `zzlongplot` for table and figure production', but both now use gtsummary and ggplot2 and show the zz tools only as optional (23-penguins.qmd:357; 24-adni.qmd:754, 811), and 25b-communicating.qmd:1077 says zztable1 'is not used in this book's worked examples'. Line 34-39 ('Not every chapter meets that standard yet') names no chapter.  
*Why it matters:* The disclosure appendix is where a skeptical PI or referee checks how much rests on the authors' software; it currently overstates the dependence the authors worked to remove, and contradicts three chapters.  
*Fix:* Rewrite lines 26-39 as: 'No chapter requires any of this software. @sec-zzcollab assembles the compendium by hand and shows `zzcollab` in one optional section. The case studies use `gtsummary` and `ggplot2` and mention `zztable1` and `zzlongplot` as options. The one exception is @sec-analysis-plan, which executes `zzpower` beside base R (see below).' Then fix J-cross-05 and delete the exception.

**R1-277** (major) `analysis/report/E-lab-software.qmd:44`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* fix for Finding 29 incomplete. *Source:* J-cross-06.  
*Quote:* A Docker-based research collaboration framework.  
*Problem:* Decision 5 requires each zz package to be presented 'with its validation status'. Entries are inconsistent: zztable1, zzobj2fig, zzpower, zzedc state defects; zzcollab (44-47), zzrenvcheck, zzgit (which has no test suite per plan 13.6), zzvim-R, zzlongplot (87-91), zzmesoimpute, zzfisher give none. zzlongplot's agreement check is in 16-graphics.qmd:993-1006 but not here. The appendix also lists nof1power (118-123), an empty scaffold, and zzworld (155-159), which 'No chapter uses'.  
*Why it matters:* A referee cannot judge which tools are tested and trusted from the one place the book promises to make that visible.  
*Fix:* Replace the prose entries with one table: Tool, Version, Tests (count and whether correctness tests), Comparison with the community tool (result), Status (Feature, Mention, Not yet), Used in. Plan 13.6 supplies every cell. Cut nof1power and zzworld, or move them to a one-line 'other lab software not used in the book'. Date the table ('as of 2026-10').


### `F-glossary.qmd`

**R1-278** (major) `analysis/report/F-glossary.qmd:6`  
*Viewpoint:* student. *Evidence:* verified (`grep -o -h -E 'F-glossary\.qmd#gloss-[a-z0-9-]+' --include='*.qmd' -r . | sort -u | wc -l` returns 26; 107 anchors defined). *Prior:* fix for Finding 23 incomplete. *Source:* J-cross-08.  
*Quote:* A term set in bold in a chapter links to its entry here.  
*Problem:* Only 26 of 107 entries are reachable from any chapter, so the stated rule is mostly untrue. High-frequency terms are absent: LLM, CDISC, FDA, NIH, ICH, API, CRAN, SQL, YAML, SHA/digest, Dockerfile, container, GitHub Actions, pre-commit hook, coding agent, MCP, trusted research environment, MCSE, intention-to-treat, and the running study HF-HOME (40 files). Ten entries have no chapter pointer (FMI, Define-XML, end-to-end, integration, and snapshot test, alt text, CC BY, OER, `snapshot()`/`restore()`, cross-reference).  
*Why it matters:* The glossary is the novice's safety net for unexpanded terms (J-cross-07); a net with these holes fails the reader the book names.  
*Fix:* Change line 6-7 to 'Terms in bold at first use link here' and make it true by linking every glossary term at its first bold use per chapter. Add the twenty missing entries above, including 'HF-HOME. The book's running study: a synthetic multi-site trial of home-health visits after heart-failure discharge. See @sec-synthesis.' Add a 'See' pointer to each of the ten entries lacking one.

**R1-279** (minor) `analysis/report/F-glossary.qmd:81`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* J-cross-09.  
*Quote:* Continuous integration (CI).  
*Problem:* 'CI' is defined only as continuous integration, while the book uses '95% CI' for confidence interval in 03-team-science.qmd:595, 16-graphics.qmd:462, 18-analysis-plan.qmd:1173, 24-adni.qmd:938, and 25b-communicating.qmd:723. 25-synthesis.qmd:132 uses CI for continuous integration in the same chapter set as 25b.  
*Why it matters:* A first-year student meeting 'CI' in the capstone after the communicating chapter has two meanings and one glossary entry.  
*Fix:* Reserve 'CI' for confidence interval (the statistical reader's default) and write 'continuous integration' in full, or keep both and add to the glossary: 'CI. Confidence interval in statistical output; continuous integration in workflow chapters. Context decides.'

**R1-280** (minor) `analysis/report/F-glossary.qmd:530`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* new. *Source:* J-cross-25.  
*Quote:* A `zzcollab` project's `Makefile` wraps the routine Docker and render commands.  
*Problem:* The glossary defines a general tool (`make`) through the authors' framework and points only to the optional zzcollab section. Similar partial-compliance points from the author-tool table: 24-adni.qmd:222-225 gives package-install steps only for the zzcollab path ('`zzcollab` has no modeling profile'); 24-adni.qmd:1258-1268 leads with zzcollab `make` targets and relegates the neutral audit to a parenthesis; 17-missing.qmd:1295 names the in-house `zzmesoimpute` without naming `survival::survreg` or NADA2.  
*Why it matters:* Each is small, but decision 5 asks for the community tool first at the point of use, and these are the places a reader without zzcollab is left to infer the step.  
*Fix:* Glossary: 'A `Makefile` names targets and the commands that build them; `make target` runs them. Compendia often use one to wrap Docker and render commands (@sec-rrtools-build; one example is @sec-zzcollab-optional).' 24-adni:222: 'Install `glmnet` and `survival` with `renv::install()` and `renv::snapshot()`; in a zzcollab project, `make snapshot`.' 24-adni:1258: lead with `renv::status()`, `docker build --no-cache`, and the render, then the make equivalents. 17-missing:1295: add 'beside `survival::survreg()` and the NADA2 package'.


### `G-instructor-guide.qmd`

**R1-281** (major) `analysis/report/G-instructor-guide.qmd:20`  
*Viewpoint:* PI. *Evidence:* inspected (preface.qmd 215 to 254; G 10 to 27; 25-synthesis 270 to 295 and milestone table; `wc -w` as in I-close-05). *Prior:* new. *Source:* I-close-27.  
*Quote:* one-quarter course, the preface gives a core path of twenty  
*Problem:* G's course-length section agrees with the preface on the split: Q1 is Parts I to III, Q2 is Parts IV to VIII, and the core is twenty chapters. The capstone schedule agrees that Q2 reads Parts IV to VIII. What G does not reconcile is that the one-quarter core is not Q1. It takes six chapters from Q2 (@sec-quarto, @sec-analysis-plan, @sec-testing, @sec-ethics, @sec-penguins, @sec-communicating). It omits Q1 chapters that the capstone milestones cite as prerequisites: @sec-team-science (milestone 1), @sec-types (3), @sec-targets (3), @sec-deident-practice (6). G gives no first-quarter schedule at all. Neither document says what a student who took the core quarter must read before attempting the capstone in a second course.  
*Why it matters:* The three plans (two-quarter, core, capstone) agree on paper only where each is described separately. An instructor moving from the core to the capstone would discover the gaps mid-term.  
*Fix:* Add to G one table with three columns: two-quarter Q1, two-quarter Q2, and the one-quarter core, each week listing chapters. Add a sentence: 'Students who took the core and continue to the capstone should first read @sec-team-science, @sec-types, @sec-functions, @sec-targets, and @sec-deident-practice; the capstone's milestones 1, 3, and 6 assume them.'

**R1-282** (major) `analysis/report/G-instructor-guide.qmd:40`  
*Viewpoint:* PI. *Evidence:* inspected (whole appendix; the two rubrics are at 106 to 137 and in 25-synthesis). *Prior:* new. *Source:* I-close-24.  
*Quote:* This material previously opened each chapter; it moved here so  
*Problem:* About 1,200 of the appendix's 1,301 lines are per-chapter source and revision notes ('This edition merged', 'The former ... was cut', 'earlier corrections are unchanged'). These are meaningful to the author's revision history and not to an adopting instructor. The appendix lacks what decision 7 placed it here to provide: (a) a week-by-week schedule for the first quarter of the two-quarter sequence; (b) a setup week (installing R, Git, Docker; managed laptops without admin rights; GitHub accounts; Docker Desktop licensing); (c) an assessment plan beyond the intake and capstone rubrics; (d) guidance on graded work, given that every closed exercise's key is printed in a collapsible callout beside it; (e) time estimates per chapter for preparation; (f) which exercises need accounts, Docker, or SAS.  
*Why it matters:* Goal 4 (usable for the course) depends on an instructor who did not write the book being able to run it. A skeptical department adopting the book would look here first.  
*Fix:* Restructure the appendix into (1) 'Running the course': both schedules (Q1 and Q2, or core), a week-0 setup checklist with the admin-rights fallbacks (Posit Cloud, a university JupyterHub or RStudio Server, Codespaces), and accounts needed. (2) 'Assessment': which exercises to grade, unprinted variants of the closed exercises (or a policy that graded work uses a different seed of HF-HOME), and the two existing rubrics. (3) 'Chapter notes': one short paragraph each on purpose and known difficulties. Move the revision history to the repository's changelog.

**R1-283** (major) `analysis/report/G-instructor-guide.qmd:750`  
*Viewpoint:* referee. *Evidence:* inspected (also lines 929, 964, 998 to 999, 1056 to 1060, 1254 to 1255). *Prior:* new. *Source:* I-close-25.  
*Quote:* Its wording should be checked against the article before the chapter ships.  
*Problem:* The appendix contains internal to-do notes addressed to the author, not to instructors: 'should be checked ... before the chapter ships' (750 to 751), 'A downloadable SAP skeleton is planned' (928 to 929), 'a fuller translation appendix is planned' (963 to 964), 'a finding for the author' (999), 'SAS OnDemand access was deferred by the author' (1056 to 1057). The disclosures of unverified material are valuable. The to-do framing and the unfulfilled promises are not.  
*Why it matters:* A reader who meets 'before the chapter ships' in a published book concludes the book has not shipped. The skeptical PI, deciding whether to assign it, will reach the same conclusion. Promised artifacts that do not exist cost credibility.  
*Fix:* Do the epigraph check, or remove the epigraph. Delete 'planned' promises unless the artifact exists. Collect the genuine open verifications into one dated table, 'Verification status as of YYYY-MM-DD' (item, chapter, what remains, who should check), for example 'SAS blocks: not run on SAS; logs constructed'. Fix the book's own workflow pinning rather than calling it 'a finding for the author'.

**R1-284** (minor) `analysis/report/G-instructor-guide.qmd:1168`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (logged open in docs/voice-pass-concerns.md, still present). *Source:* I-close-29.  
*Quote:* Each of the five failures  
*Problem:* 'Each of the five failures belongs to an earlier chapter' is followed by four chapters. 'Hernan' (1153, 1166) and 'Hernán' (1067) are both used.  
*Why it matters:* Small, but checkable by any reader.  
*Fix:* Name the five failures with their chapters, or say 'The five failures belong to four earlier chapters'. Use 'Hernán' throughout.

**R1-285** (minor) `analysis/report/G-instructor-guide.qmd:1252`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new (logged open in docs/voice-pass-concerns.md, still present). *Source:* I-close-28.  
*Quote:* instructor's review. Grade milestone 11 with the same rubric.  
*Problem:* The note says to drop milestone 11 in a short term and, in the next sentence, to grade milestone 11. It also omits the capstone's own guidance (25-synthesis 339 to 340) that the review is scored with the same rubric when it is kept.  
*Why it matters:* The instruction is self-contradictory as written.  
*Fix:* 'If milestone 11 is kept, grade the review with the same rubric (25-synthesis); if it is dropped, students respond to the instructor's review in milestone 12.'


### `H-tooling.qmd`

**R1-286** (minor) `analysis/report/H-tooling.qmd:269`  
*Viewpoint:* student. *Evidence:* verified (https://vitals.tidyverse.org/reference/Task.html, accessed 2026-11-26: `Task$eval(..., epochs = NULL, view = interactive())`; dataset needs `input` and `target`; `generate()` takes an ellmer Chat object). *Prior:* new. *Source:* J-cross-11.  
*Quote:* freq_task$eval(model = "claude-opus-5-5", epochs = 1)  
*Problem:* Three mismatches with the package: `eval()` has no `model` argument (the model is fixed by the Chat passed to `generate()`); `generate()` is called with no Chat; and `val_set` has columns `med_text` and `label`, not the `input` and `target` the comment at line 265 requires. `model_graded_qa()` is also a poor scorer for a four-category exact label.  
*Why it matters:* The block is labeled display-only but presented as the same harness; a reader who adapts it fails three times.  
*Fix:* Replace with: `val_set_v <- dplyr::rename(val_set, input = med_text, target = label)`; `freq_task <- Task$new(dataset = val_set_v, solver = generate(chat_anthropic(model = model_id)), scorer = detect_exact())`; `freq_task$eval(epochs = 1)` (check `detect_exact()` exists in the installed version).


### `I-rmd-migration.qmd`

**R1-287** (minor) `analysis/report/I-rmd-migration.qmd:134`  
*Viewpoint:* student. *Evidence:* inferred (https://quarto.org/docs/tools/jupyter-lab.html, accessed 2026-11-26, documents the command but not whether outputs survive). *Prior:* new. *Source:* J-cross-21.  
*Quote:* For collaborators who prefer Jupyter, this conversion is lossless:  
*Problem:* A `.qmd` stores no cell outputs, so converting an executed `.ipynb` to `.qmd` drops its outputs; the round trip is lossless for source, not for the notebook. Line 505 also glosses Habit 8 as 'a clean render is not a correct render', while _habits.md:15-17 defines Habit 8 as the plausible-number rule (11-quarto.qmd:1198 does the same).  
*Why it matters:* A student who converts a collaborator's executed notebook and back loses the outputs the collaborator expected to see.  
*Fix:* 'This conversion keeps text, code, and cell metadata; outputs are not stored in a `.qmd` and are regenerated only when you render.' At 505 write 'Habit 8, applied to documents: a clean render is not a correct one.'

**R1-288** (minor) `analysis/report/I-rmd-migration.qmd:511`  
*Viewpoint:* referee. *Evidence:* inferred. *Prior:* new. *Source:* J-cross-20.  
*Quote:* Declare every language's packages in the document (`py_require()`) or the lockfile, not in a README.  
*Problem:* The rule of thumb is labeled 'Habit 4: pin the environment', but the example `reticulate::py_require("pandas")` (456) declares an unversioned package, provisioned at render time into an ephemeral environment (459-461). That records the dependency, not its version, and needs network access at every render. The check-answer (463-470) argues it is stronger than `requirements.txt`, which is true for enforcement but not for pinning.  
*Why it matters:* The book's environment argument (08, 09) rests on exact versions; this passage teaches a reader that an unpinned declaration satisfies Habit 4.  
*Fix:* Use `reticulate::py_require("pandas==2.2.3")` (or the current version) and add: 'Give the version, as you would in `renv.lock`; an unversioned requirement resolves to whatever is newest on the day of the render.' Name the `reticulate` version from which `py_require()` exists instead of 'Modern'.


### `J-cheat-sheets.qmd`

**R1-289** (minor) `analysis/report/J-cheat-sheets.qmd:10`  
*Viewpoint:* student. *Evidence:* verified (`grep -n 'cheat-sheet}' 14b-functions.qmd K-interactive-deliverables.qmd` finds `tbl-functions-cheat-sheet` at 14b:1218 and `tbl-interactive-cheat-sheet` at K:432). *Prior:* new. *Source:* J-cross-15.  
*Quote:* @tbl-cheat-sheet-index lists the chapters in reading order, grouped by part, with a cross-reference to each chapter's table.  
*Problem:* The index omits two existing cheat sheets: 14b-functions and K-interactive-deliverables. The Part I row grouping follows the single book; in Volume 2 (where this appendix is printed) the cross-references to Volume 1 and 3 chapters become plain text, which the page does not mention.  
*Why it matters:* The index is the one place a reader goes for 'which command did I use'; silent omissions undercut it.  
*Fix:* Add '| | @sec-functions | @tbl-functions-cheat-sheet |' after line 31 and '| | @sec-interactive-deliverables | @tbl-interactive-cheat-sheet |' after line 50. Add to line 12-13: 'In a print volume, a chapter in another volume is named with that volume's own number.'


### `K-interactive-deliverables.qmd`

**R1-290** (minor) `analysis/report/K-interactive-deliverables.qmd:153`  
*Viewpoint:* referee. *Evidence:* inferred. *Prior:* new. *Source:* J-cross-17.  
*Quote:* tm_g_km(label = "Time to event",  
*Problem:* The `teal` sketch fits a Kaplan-Meier module to `dataname = "ADSL"` (154); time-to-event modules read the ADTTE dataset, which the sketch does not pass. Line 133 names a data class `CDISCFilterableTeal`, which docs/voice-pass-concerns.md:166 already flagged as possibly not a current class (current teal uses `cdisc_data()` returning a `teal_data` object); the item is still open. Not checked against current teal documentation.  
*Why it matters:* The sketch is meant to show 'the shape of the API'; a wrong dataset for a KM module is a clinical-data-standards error that 19-cdisc teaches against.  
*Fix:* Pass `ADTTE = hf_adtte` to `cdisc_data()` and set `dataname = "ADTTE"` in `tm_g_km()`; replace the `CDISCFilterableTeal` phrase with 'a `teal_data` object built by `cdisc_data()`', after checking the current teal reference.

**R1-291** (major) `analysis/report/K-interactive-deliverables.qmd:271`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* J-cross-16.  
*Quote:* How does the primary outcome compare between arms so far?  
*Problem:* The 'smallest Shiny app worth building' is framed as answering a clinical operations team's question (269-272), and its `outcome_table` (330-338) shows events and risk by randomized arm during an active trial. Lines 368-371 then say who may see unblinded arm-level counts is a governance decision, and the LLM prompt (393-396) names exactly this table as the failure mode. The worked example models the error the appendix warns against.  
*Why it matters:* In a blinded trial, operations staff do not see arm-level outcome comparisons; a student who copies the sketch builds an unblinding tool. A pharma referee will reject this.  
*Fix:* Change the second question to 'How do pooled event counts and data completeness track over time?' and replace the `group_by(arm)` table with pooled counts by site and visit window. Add a sentence: 'An arm-level comparison belongs to the unblinded statistician's report to the data monitoring committee, not to an operations dashboard.' Keep the LLM prompt.


### `credits.qmd`

**R1-292** (major) `analysis/report/credits.qmd:5`  
*Viewpoint:* PI. *Evidence:* inspected. *Prior:* new. *Source:* J-cross-18.  
*Quote:* TODO: add source and license of the cover image here once chosen.  
*Problem:* The published book (HTML and the three PDFs) prints a TODO on the credits page. The plan recorded the cover TODO as open (REFACTOR-PLAN.md:230, 576-584); Phase 13.7 reports a cover image used on all three volumes, so an image exists without attribution.  
*Why it matters:* A visible TODO in the license-bearing page undermines the book's argument that provenance is recorded; an unattributed image may breach its license.  
*Fix:* Record the cover's creator, source URL, license, and changes, or, if the cover is original work, write 'Cover: original design by the rgtlab curriculum team, CC BY 4.0.' Add a render check that fails on 'TODO' in any .qmd.

**R1-293** (minor) `analysis/report/credits.qmd:77`  
*Viewpoint:* referee. *Evidence:* inspected. *Prior:* new. *Source:* J-cross-19.  
*Quote:* In-house tools `zzcollab`, `zztable1`, `zzlongplot`,  
*Problem:* The list omits in-house tools the book names: `zzpower` (executed in 18), `zzedc`, `zzfisher`, `zzworld`, `nof1power` (all in appendix E). The GPL-3 license claim for each was not checked against the repositories. Line 28 dates the Wickham photograph 2015-11-04 while the source filename reads 2016-02-04.  
*Why it matters:* A credits page is a compliance record; an incomplete or inconsistent one invites the question of which other entries are wrong.  
*Fix:* List every tool in appendix E with its license as stated in its repository's DESCRIPTION, or write 'the in-house tools in @sec-lab-software, each under the license in its repository'. Confirm the photograph date on the Wikimedia file page.


### `vol1-about.qmd`

**R1-294** (major) `analysis/report/vol1-about.qmd:30`  
*Viewpoint:* student. *Evidence:* inspected. *Prior:* new. *Source:* J-cross-01.  
*Quote:* It is the one-quarter supplement for pharmaceutical-track students.  
*Problem:* Volume 3 holds four of the twenty core chapters (de-identification, analysis plans, testing, ethics; tools/build-volumes.py:132-136), yet vol1-about:27-31, vol2-about.qmd:26-30, and vol3-about.qmd:15-17 describe it as a supplement for pharmaceutical-track students 'alongside the one-quarter core'. The preface core places de-identification in Week 1 (preface.qmd:236), so a print reader needs Volumes 1 and 3 in the first week. vol1-about:17 says Volume 1 follows 'the first quarter', which it does not.  
*Why it matters:* An instructor or self-study reader buying print volumes will omit Volume 3 and lose a third of the core, including the SAP and testing chapters that the capstone and communicating chapter depend on.  
*Fix:* Replace the sentence in all three about pages with: 'Volume 3 holds four chapters of the one-quarter core (de-identification, analysis plans, testing, ethics) and the industry chapters (CDISC, SAS); every course needs it.' In vol1-about:17 write 'Together these cover most of the first quarter; Week 1's de-identification chapter is in Volume 3.' Alternatively move 02b, 18, 20, 25d out of Volume 3.


## 5. Proposed motivational case bank

From K-web (Section 3 of its report). 'Verified' means the agent
opened the primary page or abstract on 2026-11-26 and confirmed the
summary; Crossref metadata was confirmed for every DOI. The lead did
not re-open these. Cases marked for the opening are the strongest
additions for 01-why and the preface.

| ID | Case (field, year) | Summary | Lesson | Citation | Status |
|---|---|---|---|---|---|
| B1 | PHE COVID-19 reporting (public health, 2020) | 15,841 positive cases omitted because input files exceeded the loading process's size limit | Row-count assertions on every load make a silent truncation loud | gov.uk PHE statement on delayed reporting | verified (the Excel detail is press-reported) |
| B2 | Spreadsheet gene-name conversion (genomics, 2016) | About one fifth of papers with Excel gene lists had names converted to dates | Read data with typed column specifications | Ziemann et al., Genome Biology, doi:10.1186/s13059-016-1044-7 | verified |
| B3 | Longevity GWAS retraction (genomics, 2010 to 2011) | A Science GWAS predicting exceptional longevity was retracted | Record provenance and processing environment | doi:10.1126/science.1190532; retraction doi:10.1126/science.333.6041.404-a | retraction verified; reason unverified |
| B4 | Surgisphere (clinical epidemiology, 2020) | Lancet and NEJM papers on an unauditable registry retracted within weeks | The right to audit is a precondition of analysis | doi:10.1016/S0140-6736(20)31324-6; doi:10.1056/NEJMoa2007621 | verified |
| B5 | JAMA COPD trial (clinical trials, 2019); **opening** | A programming error reversed the coding of study groups; retracted and replaced with the opposite conclusion | Assert arm labels against the randomization file; double programming | Aboumatar et al., JAMA, doi:10.1001/jama.2019.11954 | verified |
| B6 | Many Analysts, One Data Set (psychology, 2018) | 29 teams, one dataset, odds ratios from 0.89 to 2.93 | Pre-specification and sensitivity grids | Silberzahn et al., AMPPS, doi:10.1177/2515245917747646 | verified |
| B7 | Reproducibility Project: Psychology (2015) | 36 percent of 100 replications significant versus 97 percent of originals | Replicability differs from reproducibility | Open Science Collaboration, Science, doi:10.1126/science.aac4716 | verified |
| B8 | R code in Harvard Dataverse (cross-disciplinary, 2022); **opening** | 74 percent of over 9,000 published R files failed on first run, 56 percent after automated cleaning | `renv`, a run-from-clean script, and CI fix most failure modes | Trisovic et al., Scientific Data, doi:10.1038/s41597-022-01143-6 | verified |
| B9 | Open data at Cognition (psychology, 2018) | Only 62 percent of shared data reusable; many values not reproducible without author help | Sharing data is not sharing an analysis | Hardwicke et al., R Soc Open Sci, doi:10.1098/rsos.180448 | verified |
| B10 | Leakage in ML-based science (ML, 2023); **opening** | Leakage in 17 fields and 294 papers | A pipeline that separates training and test by construction | Kapoor and Narayanan, Patterns, doi:10.1016/j.patter.2023.100804 | verified |
| B11 | Epic Sepsis Model (industry ML, 2021) | A widely deployed model performed far below its reported accuracy on external validation | Independent validation of vendor models | Wong et al., JAMA Intern Med, doi:10.1001/jamainternmed.2021.2626 | scope verified; performance figures unverified |
| B12 | Cost as a proxy for need (industry, 2019) | A care-management algorithm predicted cost, not illness | Correct code can still mislead; the target is a judgment (25d) | Obermeyer et al., Science, doi:10.1126/science.aax2342 | verified |
| B13 | OS-dependent file order (chemistry, 2019); **opening** | Published scripts gave different NMR results on different operating systems | Pin the environment; sort explicitly | Bhandari Neupane et al., Org Lett, doi:10.1021/acs.orglett.9b03216 | verified |
| B14 | FreeSurfer versions (neuroimaging, 2012) | Volumes differed by 8.8 percent on average across software versions | Docker's case in one sentence | Gronenschild et al., PLoS ONE, doi:10.1371/journal.pone.0038234 | verified |
| B15 | Google Flu Trends (data science, 2014) | A search-based predictor drifted far from CDC surveillance | Validate against ground truth; version models | Lazer et al., Science, doi:10.1126/science.1248506 | verified |
| B16 | Knight Capital (industry software, 2012) | Mis-deployed code sent over 4 million orders in 45 minutes; over $460 million lost | The engineer reader's case for CI and rebuild from source | SEC press release 2013-222 | verified |
| B17 | AEA data and code policy (economics, success) | Replication materials required before acceptance; a Data Editor checks them | A field that adopted these habits as a publication requirement | aeaweb.org data and code policy | verified |
| B18 | R submissions to FDA (pharma, success) | R-built TLFs and ADaM passed FDA pilot review | Answers the 'SAS only' objection in the opening | R Consortium submissions working group site | verified as listed |

## 6. Prioritized action plan

Estimates use the measured density of about 210 words a page
(283,051 words over 1,343 pages). They are estimates, not
measurements.

| Tier | Scope | Findings | Effort | Pages |
|---|---|---|---|---|
| 1. Correctness and harm (before the book is next assigned) | All 9 blocking findings; the governance gaps of G6 (R1-065, R1-090 to R1-092, R1-146, R1-230, R1-291); the HF-HOME inconsistencies of G7 (R1-137, R1-180, R1-240, R1-155, R1-063); R1-006 (NIH scope), R1-168 (BAA), R1-189 (`test_all`), R1-176 (`zzpower` in a core chapter), R1-116 (`sapply`), R1-225 (ADNI window), R1-201 and R1-198 (eCTD, Part 11) | about 30 | 6 to 9 days | +3 |
| 2. The core path and the first weeks | G2 and G5: make the core self-contained, place 14b, relabel Volume 3; a tested 'Day zero' setup path per platform including no-admin; `.gitattributes`; `gh`; Docker install and licensing; Rtools; Windows `PATH` | about 25 | 5 to 8 days, plus a clean-machine test on Windows and macOS | +12 |
| 3. Verdict assertions (G1) | A `stopifnot()` beside every typed judgment of a computed number, starting with 06, 16, 23, 24, 25b; regenerate the 10 `check()` transcript from real output | about 10 | 2 days | 0 |
| 4. Persuasion and audience (G3, G4) | Landing page and preface opening with a case; four opening cases from Section 5 (B5, B8, B10, B13); a short 'Answering your supervisor' section on the four objections; a usable student script; the data science bridges of Section 2 | about 15 | 4 to 6 days | +8 |
| 5. Currency sweep (G8) | GitHub Actions (v7, SHA, workflow lockfiles); EU AI Act and OSTP after confirming primary sources; Rtools; Dockerfile R version; purrr transcripts; CONSORT 2025; E6(R3); replace every undated 'as of this writing' with a date | about 25 | 3 to 4 days | +1 |
| 6. Apparatus (G9) | Rewrite the instructor guide as a guide (schedule, setup week, assessment, keys policy) and move the revision log to the repository; credits TODO; glossary entries and links; acronym expansion; 'CI' collision; Appendix E | about 20 | 4 to 5 days | -30 |
| 7. Industry gaps (G10) | Risk-based QC tiers, PROC COMPARE and cross-language QC, baseline covariate in the MMRM, a working `tern` example or an honest sketch label | about 10 | 3 to 4 days (SAS output needs SAS access) | +6 |
| 8. Remaining minor findings | The 178 minor findings not covered above | about 150 | 8 to 12 days | about 0 |

**Net page change:** about +0 to +5 pages if Tier 6 moves the
revision notes out of the instructor guide, which offsets Tiers 1 to
5 and 7; about +30 otherwise.

**Process changes, which cost little and prevent recurrence:**

1. Have every section added since the October reviews (the Phase K
   Tier 2 and 3 additions, the capstone, the 25c deposit code) read
   by an independent second reader before it ships. House rule 14
   requires this for the statistical and compliance chapters; it has
   not been done (the plan's own outstanding list).
2. Add the verdict-assertion rule of G1 to the house rules and to the
   manuscript tests.
3. Run the core path once, start to finish, on a clean student
   account on Windows and on macOS before the next term.
4. Decide decision 22 (`zzrctsim`): implement the feature or record
   its withdrawal.

## 7. Scope disclosure

- **Read in full.** All 69 `.qmd` files and the three shared partials
  in `analysis/report/` were read in full by exactly one of ten
  reading agents (A-open to J-cross), each of which lists its files
  and line counts in its report header. K-web read no chapter in
  full; it grepped the chapters for the claims it checked. The lead
  read the preface, `_quarto.yml`, the plan's summary, house rules,
  implementation record, decisions, and Part 13.4 and 13.7, and the
  passages behind every claim it re-checked; the lead did not read
  every chapter.
- **Lead's reading of the agents' work, and its depth.** In full:
  A-open's case inventory and objection analysis, K-web's opening-case
  and case-bank sections, J-cross's six cross-cutting analyses, and
  every agent's 'Notes for the lead' and chapter verdicts. At digest
  depth: a one-line digest of each blocking and major finding, and a
  keyword scan of the minor findings for compliance and statistical
  items that might be misgraded (one was raised to major).
- **Quotes.** Every finding's verbatim quote was checked by script
  against its cited file with whitespace collapsed and ellipses
  split: 307 checked, 307 found exactly, 1 line number corrected. A
  matching quote shows the text exists, not that the finding about it
  is right.
- **Re-checked by the lead.** Eleven claims covering fourteen
  findings, including all nine blocking findings: the Duke misconduct
  finding (Federal Register, re-fetched); the 06 bias verdict
  (rendered PDF text); the 16 contrast claim (tracked freeze output);
  the `ellmer` removal (CRAN NEWS); the missing repository
  instructions before 04b (grep of every earlier file); the 25c
  deposit manifest (source); the capstone's private repository,
  deposit contradiction, undisclosed Makefile targets, and milestone
  order (source, 25-synthesis); the NIH policy scope
  (NOT-OD-21-013); the GitHub Node 20 removal and checkout runtime
  (GitHub changelog and `action.yml`); the `tinytest::test_all()`
  behavior (function body and chapter source); and the 24 follow-up
  window (source). The substance of every re-checked finding held.
  One severity was lowered (R1-168, blocking to major), the Node 20
  finding was kept at major because runners now force Node 24, and
  one evidence label (the `ellmer` finding's local NEWS file) was
  replaced by the CRAN URL. One external premise was not re-opened:
  that Zenodo's GitHub integration cannot see private repositories
  (R1-262) rests on the agent's reading of GitHub's documentation.
  The other 280 findings rest on their agents' reading and were not
  re-checked beyond the quote match.
- **Origin of the blocking passages.** Established with `git log -S`
  on a distinctive phrase and `git blame` on the cited line
  (inspected); for R1-022 the phrase search found no match because
  the sentence wraps, and `git blame` gives Phase H batch 1.
- **Code executed.** The lead rendered the book once at HEAD in a
  separate worktree with the local R library: exit 0, no warnings, no
  unresolved references or missing citations in the HTML, no literal
  entities in the PDF, 1,343 pages. With `freeze: auto` and a tracked
  `_freeze/`, no chunk was re-executed (the tracked files were
  unchanged), so the render is a structural check, not evidence that
  the code runs. No reviewing agent executed book code. The
  lockfile was not restored; `ellmer` is not installed locally.
- **Not verified.** 22 findings are marked unverified, 18 inferred,
  and 2 rest on secondary sources only: the OSTP repeal (R1-005) and
  the EU AI Act Omnibus (R1-255), whose Official Journal text could
  not be opened. Neither should be printed without a primary source.
  Seven currency items could not be checked at all (the HHS
  de-identification page, current RStudio defaults, rocker tags, the
  Posit Package Manager URL pattern, pre-commit, riskmetric,
  institutional LLM rules). SAS syntax in 22 remains unverified, as
  in October.
- **Less attention.** The three volume builds were not rendered or
  read (they are generated copies). Exercises were read and their
  keys checked by reasoning, not by running them. The appendices
  received one agent between them, alongside book-wide greps.
- **Personas.** The three viewpoints (student, skeptical PI,
  pharmaceutical referee) were simulated by AI agents. This review is
  not a substitute for a human statistical and regulatory reader, or
  for a pilot with students, both of which the plan already lists as
  outstanding.
