# Raw report I-close
*2026-11-26 09:34 PST*

## Header
- Agent: I-close
- Files read in full: analysis/report/25b-communicating.qmd (1667 lines), analysis/report/part-8.qmd (19 lines), analysis/report/25-synthesis.qmd (454 lines), analysis/report/G-instructor-guide.qmd (1301 lines)
- Files only inspected: analysis/report/preface.qmd (lines 190 to 275, the course-length section), analysis/report/_quarto.yml (chapter order), analysis/report/10-zzcollab.qmd (grep for make targets; lines 1255 to 1330), analysis/report/18-analysis-plan.qmd (grep; lines 1140 to 1275, the canonical HF-HOME SAP), analysis/report/14b-functions.qmd (grep for section ids), word counts of the second-quarter chapters (wc -w); REFACTOR-PLAN.md lines 132 to 210, 1168 to 1200, 1616 to 1684, 2037 to 2143, 2486 to 2641, 2728 to 2857, 2989 to 3010, 3040 to 3075; docs/voice-pass-concerns.md lines 130 to 260; greps of DEEP-REVIEW.md, REVIEW-CHECKLIST.md, STA199-ASSESSMENT.md, docs/review-white-paper.md
- Code executed: No code executed
- Web sources opened: 5 (listed in findings: Zenodo developer documentation, GitHub documentation on citing content, gtsummary tbl_summary reference, a CONSORT 2025 checklist PDF, plus two web searches)

## Chapter summaries

### 25b-communicating.qmd
- Verdict: The strongest chapter in the closing material and close to the book's model for executed, honest communication: the inconclusive HF-HOME result is treated as a result, every displayed number is inline, and the reviewer-response genre is taught with real judgment. Its defects are internal consistency failures that a pharmaceutical referee will find immediately: the memo calls a non-pre-specified estimator the pre-specified primary analysis, the MCID is attributed to a SAP that never names one, an open-label trial is 'unblinded', and the subgroup response contradicts the memo.
- Goals: persuasion partly (the payoff paragraph at 1384 to 1391 is the best PI-facing argument in the late book); novice access partly (database lock, unblinding, Wald, g-computation used without definition); accuracy and currency partly; course and self-study met for the two-quarter sequence, partly for the one-quarter core (depends on a non-core chapter)
- Strengths to keep: four-pattern interval classification with an executed assertion; the before/after memo; the two-dimensional tipping grid shared with chapter 17; the posture table for reviewer responses; the 'tell the PI about 0.71 to 0.78' Check, which is the best ethics-of-practice passage in the book.

### part-8.qmd
- Verdict: Adequate as a part opener. One sentence ('Part VI optional') contradicts the capstone schedule.
- Goals: persuasion n/a; novice access met; accuracy and currency met; course and self-study partly
- Strengths to keep: the 'Ready to start?' framing in place of 'Skip ahead?'.

### 25-synthesis.qmd
- Verdict: A real integrative capstone that answers Finding 22 of the plan: twelve milestones with checkable 'done when' criteria, a habit-indexed rubric, and a ten-week schedule. As written it is not doable end to end: the deposit route it prescribes (private repository plus the GitHub-Zenodo integration) does not work, the deposit cannot both omit the identifier file and rebuild from raw, the clean-room commands rely on the authors' Makefile and contradict chapter 10, and milestone 5 asks for tests on artifacts that are due two weeks later.
- Goals: persuasion partly (the closing Duke paragraph overclaims); novice access partly; accuracy and currency partly; course and self-study partly (untested in a live course, as G admits)
- Strengths to keep: the milestone table with 'done when' criteria; the outcome-seal Pitfall that admits the honor system; the Zenodo sandbox instruction; the planted-bug CI criterion; the Check on typed-but-matching numbers.

### G-instructor-guide.qmd
- Verdict: This appendix is mostly a revision log ('This edition merged', 'The former ... was cut') with source attributions, not a guide an instructor can teach from. It has no first-quarter schedule, no setup week, no assessment plan beyond two rubrics, and nothing on graded work in a book that prints every key. It also carries internal to-do notes that should not ship.
- Goals: persuasion n/a; novice access n/a; accuracy and currency partly (its candor about unverified items is valuable); course and self-study not met
- Strengths to keep: the per-chapter 'outstanding verification' disclosures (cloud prices, SAS not run, CDISC second reader); the client-intake rubric (lines 106 to 137), which is the model for what every chapter should have.

## Findings

### I-close-01
File: analysis/report/25-synthesis.qmd
Line: 122
Quote: **A compendium** in a private Git repository, with the five pillars (@sec-zzcollab-pillars)
Severity: blocking
Viewpoint: student
Evidence: verified (https://docs.github.com/en/repositories/archiving-a-github-repository/referencing-and-citing-content, accessed 2026-11-26: 'Zenodo can only access public repositories, so make sure the repository you want to archive is public.')
Prior: new
Section: 5.2
Problem: Artifact 1 requires a private repository, and the cheat sheet (line 417) prescribes 'GitHub release with Zenodo sandbox' for the deposit. Zenodo's GitHub integration cannot see private repositories, so a student who follows both instructions cannot complete milestone 10 by the route the book names. Nothing in the chapter says to make the repository public at release time or to upload an archive by hand.
Why it matters: The capstone is the assessment for the second quarter. A blocked final milestone, discovered in week 8, is the outcome the 'done when' design is meant to prevent, and the student has no way to diagnose it from the book.
Fix: In the Release row of the cheat sheet and in milestone 10, give the route that works with a private repository: 'Create the release archive with `git archive --format=zip v1.0 -o hfhome-v1.0.zip`, then upload it to a new record at sandbox.zenodo.org by hand (or with the Zenodo REST API). The GitHub integration works only for public repositories.' Alternatively, permit a public repository for the synthetic data and say why that is acceptable here and not for real PHI.

### I-close-02
File: analysis/report/25-synthesis.qmd
Line: 146
Quote: and never appears in the deposit.
Severity: blocking
Viewpoint: referee
Evidence: inspected (lines 122 to 147, 189, 196, 317, 383 to 386; 25b lines 1553 to 1561 use demographics.csv for age and sex)
Prior: new
Section: 5.5
Problem: The chapter sets three requirements that cannot all hold. (1) `demographics.csv`, treated as PHI, never appears in the deposit (146 to 147). (2) The raw files are committed unchanged (122 to 124, milestone 2 at 188) and every number is rebuilt 'from the raw export' by one command (189, 385 to 386). (3) A classmate rebuilds the report 'from the DOI in a fresh container' (196), and rubric row 1 rewards a rebuild 'from the DOI alone' (317). The SAP's standardized estimator needs age and sex from `demographics.csv`. Moreover, a deposit made with the GitHub-Zenodo integration archives the whole repository at the tag (GitHub documentation, as in I-close-01), so the identifier file would be deposited by default. Separately, committing that file to a GitHub-hosted repository and running it through GitHub Actions contradicts 'it never leaves the compendium' for any real PHI, and the chapter does not note the difference.
Why it matters: The capstone is where the habit of keeping identifiers out of a deposit is assessed, and the prescribed workflow deposits them. A referee reading this as a model for a real trial would object. A student cannot satisfy the rubric without violating the PHI rule.
Fix: Give the pipeline two entry points and say so in milestone 6 and 10: 'The public rebuild starts from the de-identified release; the full rebuild from raw files is run in the clean-room check and documented, not deposited.' Keep `raw_data/demographics.csv` out of the tagged tree (for example, `.gitignore` it and record only its checksum), and add a sentence: 'With real PHI, the raw files would not be pushed to GitHub or processed by hosted CI at all; your institution's approved storage replaces both.'

### I-close-03
File: analysis/report/25-synthesis.qmd
Line: 417
Quote: GitHub release with Zenodo sandbox | Test DOI resolves
Severity: major
Viewpoint: student
Evidence: verified for the prefix (https://developers.zenodo.org/, accessed 2026-11-26: 'The sandbox environment will issue test DOIs using the 10.5072 prefix instead of Zenodo's normal prefix (10.5281)', and the sandbox 'can be cleaned at anytime'); non-resolution through doi.org is inferred from 10.5072 being a test prefix and from third-party reports, not from a primary statement
Prior: new
Section: 5.5
Problem: The check 'Test DOI resolves' and milestone 10's 'rebuilds the report from the DOI' (196) assume a sandbox DOI behaves like a production DOI. Sandbox DOIs carry the 10.5072 test prefix, are not registered for resolution, and the records can be wiped at any time. A student who pastes the DOI into doi.org will see a failure and conclude that the deposit failed.
Why it matters: A check that fails when the work is correct teaches the student to ignore checks, the opposite of the book's motto.
Fix: Replace the check with 'The record page on sandbox.zenodo.org shows the files and a 10.5072 test DOI; the DOI does not resolve through doi.org, by design.' In milestone 10, say 'from the sandbox record' instead of 'from the DOI', and warn that sandbox records may be deleted, so the grader should rebuild within the term.

### I-close-04
File: analysis/report/25-synthesis.qmd
Line: 225
Quote: make docker-render REPORT=analysis/paper/paper.qmd
Severity: blocking
Viewpoint: student
Evidence: inspected (10-zzcollab.qmd lines 1307 to 1310 and 1320 to 1330; the hand-assembled route at 10-zzcollab.qmd lines 510 to 900 builds with `docker build`/`docker run` and has no Makefile)
Prior: new
Section: 5.2
Problem: The clean-room Verification (221 to 226) and the cheat sheet (416) use `make docker-build` and `make docker-render REPORT=...`. These are Makefile targets of the authors' `zzcollab` framework, presented without disclosure. They also contradict chapter 10, which says `make docker-render` renders an R Markdown report and that `make docker-render-qmd` renders `analysis/report/index.qmd`. Chapter 10 never mentions a `REPORT=` variable. A student who assembled the compendium by hand, the route the book teaches first, has no Makefile at all.
Why it matters: The clean-room check is the capstone's central reproducibility test (rubric row 4 'Exemplary'). For the community-tool reader it fails at the first command. This also breaks the settled author-tool rule that a reader without `zz*` tools can follow every chapter.
Fix: Show the tool-neutral commands first, copied from 10-zzcollab's build section: `docker build -t hfhome-check .` then `docker run --rm -v "$(pwd)/analysis/paper:/work/analysis/paper" hfhome-check`. Follow with: 'If you scaffolded with `zzcollab` (written by this book's authors), the equivalent targets are listed in @tbl-zzcollab-make.' Then reconcile the target name and `REPORT=` usage with chapter 10 against the current zzcollab repository.

### I-close-05
File: analysis/report/25-synthesis.qmd
Line: 191
Quote: A `tinytest` suite on the cleaner, the joins, and the primary estimate
Severity: major
Viewpoint: student
Evidence: inspected (milestone table 185 to 198; schedule 280 to 291; `wc -w` on second-quarter chapters: 18-analysis-plan 11,154 words, 20-testing 13,355)
Prior: new
Section: 5.3
Problem: Milestone 5 is due in week 4 and requires tests on the joins and the primary estimate. The joins are milestone 6 (week 5) and the primary analysis is milestone 7 (week 6). In addition, the primary estimate reads `outcomes.csv`, which week 4 is meant to keep sealed until the SAP tag. Week 4 also carries the heaviest reading of the term: the two longest chapters in the book, about 24,500 words including code. In that same week students write a SAP, tag it, write a DMSP, and stand up CI, all tied to chapters read that week.
Why it matters: A student cannot meet the 'done when' criterion on time without working out of order. Working out of order around the outcome seal is the pre-specification failure the capstone grades.
Fix: Split milestone 5. 5a (week 4): tests on the cleaner and a CI workflow, with the planted Site E bug as the criterion. 5b (due with milestone 7): tests on the joins' row counts and an independent re-derivation of the primary estimate. Move @sec-testing to week 3 with @sec-cloud, or move @sec-cloud to week 9, which has no reading.

### I-close-06
File: analysis/report/25-synthesis.qmd
Line: 308
Quote: Two students who reach different conclusions from the same data can both earn full marks.
Severity: major
Viewpoint: PI
Evidence: inspected (rubric table 315 to 332)
Prior: new
Section: 5.1
Problem: The rubric has twelve process rows and no row for statistical validity: whether the estimator targets the SAP's estimand, whether the analysis set is the randomized population, whether the per-protocol 'immortal-time trap' was avoided. Rows 5 and 11 touch pre-specification and verbs, but a student who pre-specifies and correctly reports a wrong analysis can score 36 of 36. The statement that a student whose estimate matches the generator's 'can fail' compounds the impression.
Why it matters: This confirms objection (a) of the skeptical PI, that tooling displaces methods. A rubric that cannot award fewer marks for a wrong estimand is hard to defend to a biostatistics faculty, and the pharma referee would not accept it as a model.
Fix: Add a thirteenth row, 'The analysis answers the estimand': 'Not yet' means a per-protocol or as-treated comparison is presented as primary, or the denominator is not the randomized population. 'Meets' means the SAP's standardized estimator on the randomized population, with the complete-case limitation stated. 'Exemplary' adds an independent re-derivation that agrees. Then reword line 308 to: 'Two students whose defensible analyses reach different conclusions can both earn full marks; an analysis that answers the wrong question cannot.'

### I-close-07
File: analysis/report/25-synthesis.qmd
Line: 388
Quote: The Duke errors were of exactly these kinds. In a compendium like yours they are found in an afternoon
Severity: major
Viewpoint: referee
Evidence: inspected for the text; the history (later findings of research misconduct against the principal investigator) is from general knowledge and unverified here
Prior: new
Section: 5.5
Problem: The paragraph claims that the Duke errors (offset gene lists, reversed labels) were 'of exactly these kinds' as a misread Site E identifier or a SAP changed after unblinding, and that a compendium finds them 'in an afternoon'. Reversed sensitive/resistant labels are not caught by an identifier assertion or by `git log`. The case also later involved falsified data, which no compendium detects. The next sentence's hedge ('Reproducibility cannot guarantee correctness') is right, but the overclaim comes first.
Why it matters: This is the closing persuasive paragraph of the book. A skeptical PI or referee who knows the Duke case will discount the whole argument on one overstatement. The honest claim, that a compendium makes the forensic reconstruction cheap and possible for anyone, is strong enough on its own.
Fix: Replace lines 388 to 391 with: 'The Duke errors were of the kinds a compendium makes visible: misaligned rows and swapped labels in a pipeline no outsider could rerun. With the code, data, and environment deposited, the two statisticians' months of reconstruction become a rerun and a diff. Deliberate falsification, which the Duke case also involved, is outside what any workflow can catch.'

### I-close-08
File: analysis/report/25-synthesis.qmd
Line: 264
Quote: `git log --follow -- <file>` on the scripts that read the
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.5
Problem: `git log --follow -- <file>` lists commits that touched a file. It does not find the first commit in which any script began to read `outcomes.csv`, which is what milestone 4 needs: an existing script can acquire the read later, or a new script can be added under any name. The pickaxe search finds it directly. The same imprecision recurs in the quiz answer at line 439.
Why it matters: The tag-before-outcome check is the capstone's evidence of pre-specification. It should be shown with the command that answers the question.
Fix: Replace with: 'A reviewer runs `git log --reverse -S outcomes.csv --format="%h %ad %s" --date=iso` to find the first commit that introduced a read of the outcome file in any script, and compares its date with `git log -1 --format=%ad sap-v1.0`.'

### I-close-09
File: analysis/report/25-synthesis.qmd
Line: 289
Quote: @sec-federal, this chapter
Severity: minor
Viewpoint: student
Evidence: inspected (part-8.qmd line 6; schedule rows 286 and 289)
Prior: new
Section: 5.3
Problem: The schedule assigns 'this chapter' as reading in week 8, but students need the capstone chapter in week 1 to start milestone 1. Also, part-8.qmd line 6 says the capstone 'assumes every part before it, with Part VI optional', while week 5 assigns both Part VI chapters as reading without marking them optional.
Why it matters: These are small contradictions, but they sit in the one table an instructor will copy into a syllabus.
Fix: Week 1 reading: '@sec-quarto; this chapter (the project and milestones sections)'. Week 5: '@sec-cdisc, @sec-sas (optional; pharmaceutical track)', with 'or catch-up week' for others.

### I-close-10
File: analysis/report/25-synthesis.qmd
Line: 410
Quote: Layout of @sec-zzcollab-assemble, or `zzc tidyverse`
Severity: minor
Viewpoint: PI
Evidence: inspected (also lines 369 to 371)
Prior: new
Section: 5.6
Problem: The community route comes first, which is correct. However, the authors' `zzc` command appears in the cheat sheet without disclosure at the point of use, and the closing paragraph (369 to 371) calls `zzcollab` optional without saying who wrote it.
Why it matters: Settled decisions 5 and 22 require disclosure at the point of use, and the capstone is the page a student will reread most.
Fix: 'Layout of @sec-zzcollab-assemble, or `zzc tidyverse` (the authors' `zzcollab`, optional)'.

### I-close-11
File: analysis/report/25-synthesis.qmd
Line: 450
Quote: The lockfile (`renv.lock`) and the Dockerfile, which pin the
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (logged open in docs/voice-pass-concerns.md, still present)
Section: 5.2
Problem: Quiz question 3 (line 97 to 98) asks for 'three files'. The answer names three and then says the raw data and scripts 'must be in the deposit too', so the correct answer is more than three, and the raw-data part contradicts line 147 (see I-close-02).
Why it matters: A quiz whose answer rejects its own question undermines the 'Ready to start?' device.
Fix: Reword the question: 'Which files must exist for them to rebuild your memo's numbers, and which of them pin the environment?' The answer then lists the lockfile, the Dockerfile, the report source, the scripts, and the de-identified data, and names the two that pin the environment.

### I-close-12
File: analysis/report/25b-communicating.qmd
Line: 773
Quote: analyzed as pre-specified in SAP v1.0, tagged before
Severity: major
Viewpoint: referee
Evidence: inspected (18-analysis-plan.qmd lines 1160 to 1176 and 1192 to 1198: primary is the standardized g-computation estimator with a 2,000-resample bootstrap; 25b lines 180 to 194 and 752 compute and label an unadjusted complete-case Wald difference)
Prior: new (related open item in docs/voice-pass-concerns.md on Comment 3.2)
Section: 5.5
Problem: The memo is headed 'HF-HOME primary analysis' (752) and says the result was 'analyzed as pre-specified in SAP v1.0'. Its numbers come from `rd_wald()`, the unadjusted complete-case difference. The SAP's primary estimator is the covariate-standardized difference averaged over all randomized patients, which the chapter defers to cumulative exercise 7. The reviewer responses inherit the problem. Comment 3.2 objects to 'a logistic regression' that the chapter never shows. Comment 2.4 quotes the Wald interval as 'the 95% interval' of the primary analysis. Lines 189 to 194 explain the substitution to the reader, but the memo, the document the chapter teaches students to send, does not.
Why it matters: In a chapter about matching words to evidence and about pre-specification, the model memo misstates which analysis was pre-specified. A pharma referee would treat that as a protocol deviation reported as compliance.
Fix: Either compute the standardized estimate and bootstrap interval in `comm-trial` (move the exercise 7 code up, cached) and use it in the memo and responses, or keep the Wald numbers and change the memo line to: 'The pre-specified standardized estimate (SAP v1.0, section 8) is X (CI); the unadjusted complete-case difference shown here agrees to one decimal.' Add a `stopifnot()` that the two agree in classification.

### I-close-13
File: analysis/report/25b-communicating.qmd
Line: 436
Quote: which is why the SAP names it before the data arrive.
Severity: major
Viewpoint: referee
Evidence: verified (grep -n -i -E 'MCID|minimum clinically|clinically important' analysis/report/18-analysis-plan.qmd returned no match)
Prior: new
Section: 5.5
Problem: The chapter defines the MCID as 'the reduction the trial was designed to detect' (code comment at 162 to 163). It then says the SAP names the MCID (436 to 437), and the memo prompt cites 'the MCID from the SAP' (831). The canonical SAP in chapter 18 names a design alternative (25 versus 20 percent) and never mentions an MCID. These are different quantities: the design effect is often set larger than the minimum important difference to keep the trial affordable. The classifier also applies the same 5-point threshold to harm (−MCID), an assumption the text does not state. A benefit of 2 points might matter clinically while a harm of 2 points might matter more.
Why it matters: The chapter's whole classification of 'precise null' versus 'inconclusive' hangs on this number. Exercise 1 correctly teaches that an MCID chosen afterward can make any interval a precise null, so attributing it to a SAP that does not contain it is the same flaw in miniature.
Fix: Add to SAP section 8 in chapter 18 one line, 'Minimum clinically important difference: 5 percentage points in either direction, set by the clinical team before enrollment; the design alternative equals it.' Then cite that section in 25b. Alternatively, rename the quantity 'the design difference' throughout 25b and add a sentence: 'Here the design difference stands in for an MCID; in practice they are set separately, and the harm threshold need not equal the benefit threshold.' Add MCID to the glossary (Finding 23 listed it as missing).

### I-close-14
File: analysis/report/25b-communicating.qmd
Line: 1334
Quote: the SAP, deposited before unblinding,
Severity: major
Viewpoint: referee
Evidence: inspected (18-analysis-plan.qmd lines 1140 to 1142: 'open- label RCT'; 25b line 796 'Open-label design')
Prior: new
Section: 5.2
Problem: HF-HOME is open-label, as the SAP and the memo's own caveat 2 say. Yet the chapter repeatedly anchors pre-specification to 'unblinding' (774, 1206, 1334, 1388, 1471). In an open-label trial there is no treatment blind to break, and the novice reader is never told what event the word refers to. The capstone uses the precise criterion: the SAP tag predates the first code that reads `outcomes.csv`. 'Database lock' (line 3) is also used without definition.
Why it matters: A referee reads 'unblinding' in an open-label trial as a sign the author does not know the design. A student learns a term that does not apply and has no definition for it.
Fix: Replace each instance with 'before any comparison of outcomes by arm' or 'before the outcome file was read'. Define once at first use: 'database lock, the point after which the trial's data may no longer be edited'. If the intent is a statistician kept blind to aggregate results by arm, say so once, in those words.

### I-close-15
File: analysis/report/25b-communicating.qmd
Line: 1336
Quote: promoting a stratum chosen after seeing the
Severity: major
Viewpoint: referee
Evidence: verified for CONSORT (CONSORT 2025 checklist, item 28, 'Any other analyses performed, including subgroup and sensitivity analyses, distinguishing pre-specified from post hoc', from https://www.ideal-collaboration.net/wp-content/uploads/2025/12/CONSORT_2025_editable_checklist.pdf, a host copy of the BMJ checklist, accessed 2026-11-26, read with pdftotext); inspected for the contradiction
Prior: new
Section: 5.5
Problem: The response to Comment 2.1 declines the reduced-EF subgroup because it is 'a stratum chosen after seeing the data', and the Check at 1449 to 1452 repeats 'A subgroup chosen after the data were seen'. The same chapter calls EF the 'pre-specified ejection-fraction (EF) stratum' (1275). The memo recommends 'no subgroup analyses beyond the pre-specified ejection-fraction strata' (803 to 804). Ejection fraction is a stratification factor named in the SAP. The correct ground for declining is that the subgroup was pre-specified as supportive (or as a stratification factor), not as a confirmatory hypothesis with its own error control, and that the interaction test is uninformative. 'Post hoc' is not the ground.
Why it matters: The response models how to defend inferential status. Defending it with a false premise, which the reviewer can refute from the SAP, is the failure the section warns against.
Fix: Rewrite the decline: 'Ejection-fraction stratum was a stratification factor and a pre-specified supportive subgroup (SAP section 7), not a confirmatory hypothesis; the SAP spends its alpha on the primary analysis alone. The interaction test gives p = X, and the trial was not powered for it. We report the subgroup as pre-specified supportive, per CONSORT 2025 item 28.' Adjust the Check to a subgroup that was not pre-specified (for example, age over 75).

### I-close-16
File: analysis/report/25b-communicating.qmd
Line: 1339
Quote: between strata is well within what sampling variation produces
Severity: major
Viewpoint: referee
Evidence: inspected (the only guard at 1299 asserts `rd_reduced > rd_preserved`; the memo guard at 746 to 747 checks only `pattern`, `n_harm`, and `n_obs`)
Prior: new
Section: 5.5
Problem: The chapter states that a hidden assertion stops the render 'if a data correction changes the pattern the memo's words describe' (817 to 819), and extends Habit 10 to interpretive words. Several interpretive claims are not guarded. 'Well within what sampling variation produces' (1339) would be false if `p_int` were small. 'About as narrow as the design promised' and 'about half the planned one' (383 to 384) are typed comparisons. The opening's 'fell by two and a half points' (10) is a typed number in the chapter that teaches 'never typed' (122 to 128).
Why it matters: The chapter's claim to model Habit 10 for words is its distinctive contribution. Unguarded interpretive claims show the student that the rule is aspirational.
Fix: Add `p_int > 0.2` and a ratio check (for example `abs(diff / mcid - 0.5) < 0.15`, plus a CI-width check against the design's expected half-width) to the `comm-memo-guard` chunk, and replace line 10's number with inline code, or with 'by a little over two points', which survives small corrections.

### I-close-17
File: analysis/report/25b-communicating.qmd
Line: 1201
Quote: no requirement to report a primary endpoint's p-value prominently; CONSORT does.
Severity: major
Viewpoint: referee
Evidence: verified (CONSORT 2025 checklist item 26, 'result for each group, and the estimated effect size and its precision (such as 95% confidence interval)'; no item requires a p-value; source as in I-close-15, accessed 2026-11-26)
Prior: new (logged open in docs/voice-pass-concerns.md, still present)
Section: 5.5
Problem: CONSORT does not require a prominent primary p-value. It requires the effect size and its precision and, for binary outcomes, both absolute and relative effect sizes. The Pitfall's argument also misstates the mechanism of guideline shopping. The temptation is to report a randomized comparison as if it were observational in order to escape CONSORT's flow diagram and harms items, not to avoid a p-value.
Why it matters: The chapter elsewhere teaches estimate-and-interval over p-values (1482 to 1484, the Harrell checklist). Attributing a p-value mandate to CONSORT contradicts that and is factually wrong.
Fix: 'CONSORT requires the effect estimate with its precision for every primary and secondary outcome, a participant flow diagram, and all harms, items STROBE does not ask of a randomized comparison. A team whose primary analysis disappointed can be tempted to describe the trial's secondary comparisons in STROBE's looser terms.'

### I-close-18
File: analysis/report/25b-communicating.qmd
Line: 1005
Quote: (CONSORT item 15, [@moher2025consort])
Severity: minor
Viewpoint: referee
Evidence: verified (CONSORT 2025 checklist: 'Baseline data 25 A table showing baseline demographic and clinical characteristics for each group'; item 26 requires 'for binary outcomes, presentation of both absolute and relative effect size'; source as in I-close-15)
Prior: new
Section: 5.5
Problem: Item 15 is the CONSORT 2010 number for baseline data. The cited 2025 statement numbers it 25. Item 26 of the 2025 checklist also requires both absolute and relative effect sizes for binary outcomes, and the memo, Comment 2.4 response, and talk report only the absolute risk difference.
Why it matters: The chapter itself warns (1185 to 1187) that citing the wrong version of CONSORT is the error a reviewer catches. Its own citation makes that error.
Fix: Change to '(CONSORT 2025 item 25 [@moher2025consort])'. Add the relative risk with its interval to the memo's Finding line or to the 'What you should know' estimate bullet, computed inline.

### I-close-19
File: analysis/report/25b-communicating.qmd
Line: 1053
Quote: keeps a visible row for any covariate with incomplete data,
Severity: minor
Viewpoint: student
Evidence: verified (https://www.danieldsjoberg.com/gtsummary/reference/tbl_summary.html, accessed 2026-11-26: `missing` default 'adds a missing row only for variables that have missing values'; `missing_text` is the 'string indicating text shown on missing row. Default is "Unknown"')
Prior: new
Section: 5.5
Problem: The text attributes to `missing_text = "Missing"` the behavior of keeping a missing row and preventing a silently shrunk denominator. `missing_text` only relabels the row. The row is shown by the default `missing = "ifany"`. A student who reads this will believe that omitting `missing_text` drops the row.
Why it matters: The section's claim is that a reviewer checks these three choices. A wrong account of what the argument does is a small but teachable tool-behavior error.
Fix: 'Second, `missing = "always"` (stated explicitly, although the default `"ifany"` already shows a row when data are missing) keeps a visible missing row, so the denominator cannot shrink silently; `missing_text = "Missing"` only relabels it from the default "Unknown".' Add `missing = "always"` to the call.

### I-close-20
File: analysis/report/25b-communicating.qmd
Line: 51
Quote: **You'll need.** @sec-team-science for the three registers of a
Severity: major
Viewpoint: student
Evidence: inspected (preface.qmd lines 233 to 249: 25b is in core week 10; 03-team-science is listed 'Outside the core')
Prior: new
Section: 5.3
Problem: 25b is a one-quarter core chapter, and its prerequisites card names @sec-team-science, which the preface places outside the core. The chapter's frame also depends on that chapter: Dr. X, the 'three registers of a claim', and the intake question. The core therefore contains a chapter that depends on a non-core chapter, the inconsistency the review prompt asks about.
Why it matters: A one-quarter student meets 'Dr. X' and 'three registers' with no introduction, in the last week of the course.
Fix: Either add @sec-team-science to the core (swap out @sec-ethics or move it to week 9 with @sec-testing), or add two sentences at line 51: 'Dr. X is the heart-failure investigator who brought the HF-HOME question to the statistician (@sec-team-science). The three registers of a claim are causal, associational, and predictive; see @sec-team-science if you skipped it.'

### I-close-21
File: analysis/report/25b-communicating.qmd
Line: 1189
Quote: Whatever the current list, a design maps to exactly one primary
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (the line 1177 wording is logged open in docs/voice-pass-concerns.md)
Section: 5.6
Problem: 'Exactly one primary guideline' is contradicted three sentences later (1192 to 1195) and by exercise 5's solution, both of which say a paper may owe two. Line 1177, 'A guideline's number changes less often than its content', is unclear: 'number' appears to mean version year.
Why it matters: Students read an absolute rule followed by its exception and cannot tell which governs.
Fix: 'Each claim in a paper maps to one primary guideline, chosen before data are seen; a paper making two kinds of claim may owe two.' At 1177: 'A guideline's version year changes less often than its content.'

### I-close-22
File: analysis/report/25b-communicating.qmd
Line: 955
Quote: Many journals, funders, and institutional review boards now ask for
Severity: minor
Viewpoint: referee
Evidence: inspected; the legal requirement named in the fix is unverified (not checked on the web)
Prior: new
Section: 5.4
Problem: The claim is unsourced and dated by 'now'. The model plain-language summary ends 'so more research is needed', which contradicts the chapter's argument (373 to 388) that HF-HOME is a properly sized, informative result worth more in a meta-analysis than as a headline.
Why it matters: The summary is the one place a participant reads the result, and 'more research is needed' is the cliché the chapter elsewhere trains students to avoid.
Fix: Cite one concrete requirement (for example, the EU Clinical Trials Regulation's lay-summary obligation, after checking its current article and scope) and drop 'now'. End the model summary with: 'The study was large enough to rule out large effects in either direction; it could not tell a small benefit from none.'

### I-close-23
File: analysis/report/25b-communicating.qmd
Line: 1631
Quote: - [@gallifant2025tripodllm], the current reporting guideline for
Severity: minor
Viewpoint: student
Evidence: inspected (G-instructor-guide.qmd lines 332 to 333 and 1145 to 1146 cite a 'limit of three' for Further reading)
Prior: new
Section: 5.6
Problem: The chapter lists four Further reading items, breaking the book's own limit of three. The fourth calls TRIPOD-LLM 'the current' guideline, an aging phrase.
Why it matters: This is minor in itself, but it is the kind of inconsistency that signals an unedited late addition.
Fix: Cut the TRIPOD-LLM item (it is already cited in the guideline table at 1151) or replace one item. Drop 'current'.

### I-close-24
File: analysis/report/G-instructor-guide.qmd
Line: 40
Quote: This material previously opened each chapter; it moved here so
Severity: major
Viewpoint: PI
Evidence: inspected (whole appendix; the two rubrics are at 106 to 137 and in 25-synthesis)
Prior: new
Section: 5.3
Problem: About 1,200 of the appendix's 1,301 lines are per-chapter source and revision notes ('This edition merged', 'The former ... was cut', 'earlier corrections are unchanged'). These are meaningful to the author's revision history and not to an adopting instructor. The appendix lacks what decision 7 placed it here to provide:
  (a) a week-by-week schedule for the first quarter of the two-quarter sequence;
  (b) a setup week (installing R, Git, Docker; managed laptops without admin rights; GitHub accounts; Docker Desktop licensing);
  (c) an assessment plan beyond the intake and capstone rubrics;
  (d) guidance on graded work, given that every closed exercise's key is printed in a collapsible callout beside it;
  (e) time estimates per chapter for preparation;
  (f) which exercises need accounts, Docker, or SAS.
Why it matters: Goal 4 (usable for the course) depends on an instructor who did not write the book being able to run it. A skeptical department adopting the book would look here first.
Fix: Restructure the appendix into (1) 'Running the course': both schedules (Q1 and Q2, or core), a week-0 setup checklist with the admin-rights fallbacks (Posit Cloud, a university JupyterHub or RStudio Server, Codespaces), and accounts needed. (2) 'Assessment': which exercises to grade, unprinted variants of the closed exercises (or a policy that graded work uses a different seed of HF-HOME), and the two existing rubrics. (3) 'Chapter notes': one short paragraph each on purpose and known difficulties. Move the revision history to the repository's changelog.

### I-close-25
File: analysis/report/G-instructor-guide.qmd
Line: 750
Quote: Its wording should be checked against the article before the chapter ships.
Severity: major
Viewpoint: referee
Evidence: inspected (also lines 929, 964, 998 to 999, 1056 to 1060, 1254 to 1255)
Prior: new
Section: 5.6
Problem: The appendix contains internal to-do notes addressed to the author, not to instructors: 'should be checked ... before the chapter ships' (750 to 751), 'A downloadable SAP skeleton is planned' (928 to 929), 'a fuller translation appendix is planned' (963 to 964), 'a finding for the author' (999), 'SAS OnDemand access was deferred by the author' (1056 to 1057). The disclosures of unverified material are valuable. The to-do framing and the unfulfilled promises are not.
Why it matters: A reader who meets 'before the chapter ships' in a published book concludes the book has not shipped. The skeptical PI, deciding whether to assign it, will reach the same conclusion. Promised artifacts that do not exist cost credibility.
Fix: Do the epigraph check, or remove the epigraph. Delete 'planned' promises unless the artifact exists. Collect the genuine open verifications into one dated table, 'Verification status as of YYYY-MM-DD' (item, chapter, what remains, who should check), for example 'SAS blocks: not run on SAS; logs constructed'. Fix the book's own workflow pinning rather than calling it 'a finding for the author'.

### I-close-26
File: analysis/report/G-instructor-guide.qmd
Line: 42
Quote: the book's order, Parts I to VIII, followed by the two appendices
Severity: major
Viewpoint: student
Evidence: inspected (grep -n -E 'sec-functions|14b|Functions' over G-instructor-guide.qmd and preface.qmd returned no match; _quarto.yml line 78 places 14b-functions.qmd in Part III)
Prior: new
Section: 5.3
Problem: The appendix claims to follow the book's order but has no entry for 'Writing and Debugging Functions' (14b-functions.qmd, Part III). The preface's course-length section omits it too: it is neither in the core table nor in the 'Outside the core' list nor among the optional chapters. It is the only chapter in the book with no stated place in either plan.
Why it matters: Functions are a prerequisite for `targets` (10b), testing (20), and the capstone's pipeline. An instructor building a syllabus from the preface will drop the chapter without noticing.
Fix: Add 14b to the preface (either core, swapping with a less foundational chapter, or 'Outside the core' with a note that @sec-targets and @sec-testing assume it). Add a G entry with its sources and rationale.

### I-close-27
File: analysis/report/G-instructor-guide.qmd
Line: 20
Quote: one-quarter course, the preface gives a core path of twenty
Severity: major
Viewpoint: PI
Evidence: inspected (preface.qmd 215 to 254; G 10 to 27; 25-synthesis 270 to 295 and milestone table; `wc -w` as in I-close-05)
Prior: new
Section: 5.3
Problem: G's course-length section agrees with the preface on the split: Q1 is Parts I to III, Q2 is Parts IV to VIII, and the core is twenty chapters. The capstone schedule agrees that Q2 reads Parts IV to VIII. What G does not reconcile is that the one-quarter core is not Q1. It takes six chapters from Q2 (@sec-quarto, @sec-analysis-plan, @sec-testing, @sec-ethics, @sec-penguins, @sec-communicating). It omits Q1 chapters that the capstone milestones cite as prerequisites: @sec-team-science (milestone 1), @sec-types (3), @sec-targets (3), @sec-deident-practice (6). G gives no first-quarter schedule at all. Neither document says what a student who took the core quarter must read before attempting the capstone in a second course.
Why it matters: The three plans (two-quarter, core, capstone) agree on paper only where each is described separately. An instructor moving from the core to the capstone would discover the gaps mid-term.
Fix: Add to G one table with three columns: two-quarter Q1, two-quarter Q2, and the one-quarter core, each week listing chapters. Add a sentence: 'Students who took the core and continue to the capstone should first read @sec-team-science, @sec-types, @sec-functions, @sec-targets, and @sec-deident-practice; the capstone's milestones 1, 3, and 6 assume them.'

### I-close-28
File: analysis/report/G-instructor-guide.qmd
Line: 1252
Quote: instructor's review. Grade milestone 11 with the same rubric.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (logged open in docs/voice-pass-concerns.md, still present)
Section: 5.6
Problem: The note says to drop milestone 11 in a short term and, in the next sentence, to grade milestone 11. It also omits the capstone's own guidance (25-synthesis 339 to 340) that the review is scored with the same rubric when it is kept.
Why it matters: The instruction is self-contradictory as written.
Fix: 'If milestone 11 is kept, grade the review with the same rubric (25-synthesis); if it is dropped, students respond to the instructor's review in milestone 12.'

### I-close-29
File: analysis/report/G-instructor-guide.qmd
Line: 1168
Quote: Each of the five failures
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (logged open in docs/voice-pass-concerns.md, still present)
Section: 5.6
Problem: 'Each of the five failures belongs to an earlier chapter' is followed by four chapters. 'Hernan' (1153, 1166) and 'Hernán' (1067) are both used.
Why it matters: Small, but checkable by any reader.
Fix: Name the five failures with their chapters, or say 'The five failures belong to four earlier chapters'. Use 'Hernán' throughout.

## Notes for the lead

- Capstone doability, summary judgment: not doable as written. I-close-01, -02, and -04 each block milestone 10 or the clean-room check, and -05 makes milestone 5 unmeetable on schedule. With those fixed it is plausible but heavy: twelve milestones in ten weeks beside about 14 chapters, and G (1254 to 1255) states it has never been run in a live course. I recommend a pilot with a TA before adoption, and a minimum path that drops milestones 11 and 12, plus the optional ADSL.
- Instructor guide versus preface: the Q1/Q2 split and the twenty-chapter core agree in wording (G 10 to 22, preface 215 to 254). They disagree in substance on what the capstone needs (I-close-27), and both omit 14b-functions (I-close-26). The core table in the preface differs from decision 16's list in REFACTOR-PLAN.md: the shell was replaced by Assembling the Compendium after commit e65549e. I did not judge whether that change is recorded; J-cross may.
- Cross-chapter: 18-analysis-plan.qmd names no MCID (I-close-13) and its SAP excerpt omits section 7 (subgroups), so I could not confirm whether EF is a pre-specified subgroup or only a stratification factor; F-repro should check. The 'unblinding' language in an open-label trial also appears in 18 (lines 770, 784, 817 to 818), F-repro's file.
- The capstone's Zenodo route also appears in 23-penguins (former exercise 6, 'deposit to Zenodo', per G 1097 to 1099) and possibly 25c-federal; H-cases should check whether those assume a public repository.
- 25b uses double-quoted strings throughout its R code (for example lines 135 to 148). House style requires single quotes in prose; I did not raise code quoting as a finding.
- Prior-work status: five of my findings (I-close-11, -12 in part, -17, -21, -28, -29) were already logged as open, unchecked items in docs/voice-pass-concerns.md and remain in the current source. I marked them 'new' because the brief's Prior options do not cover 'logged open, not fixed'.
- Not verified: whether 10.5072 DOIs fail at doi.org (inferred); the EU lay-summary requirement (I-close-22); the later Duke misconduct history (I-close-07). The CONSORT 2025 checklist was read from a third-party host's copy of the BMJ checklist (its metadata names DOI 10.1136/bmj-2024-081123), not from the BMJ site.
- Web searches run (generic queries): 'Zenodo GitHub integration private repositories supported'; 'Zenodo sandbox DOI 10.5072 does not resolve test DOI'; 'CONSORT 2025 checklist item baseline ...'.
