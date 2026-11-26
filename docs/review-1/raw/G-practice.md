# Raw report G-practice
*2026-11-26 09:34 PST*

## Header
- Agent: G-practice
- Files read in full: analysis/report/20-testing.qmd (2208 lines), analysis/report/part-6.qmd (16 lines), analysis/report/19-cdisc.qmd (1566 lines), analysis/report/22-sas.qmd (1351 lines)
- Files only inspected: .github/workflows/render-book.yml (read in full as evidence for 20-testing exercise 10); analysis/report/preface.qmd lines 228 to 256 (core path); _freeze/19-cdisc/execute-results/html.json (grep for frozen counts only, not cited as a source); REFACTOR-PLAN.md (sections required by the brief plus grep); docs/voice-pass-concerns.md (in full); DEEP-REVIEW.md lines 85 to 165; installed tinytest vignette source (using_tinytest.Rnw, grep)
- Code executed: No code executed (read-only shell commands only: wc, grep, sed -n, cat, find, curl and pdftotext on two FDA PDFs into the scratchpad)
- Web sources opened: 5 (list in findings)

## Chapter summaries

### part-6.qmd
- Verdict: A clear, short part introduction that correctly marks the industry chapters as optional except for the pharmaceutical track, consistent with the preface (preface.qmd:253). Nothing to fix beyond what the chapters themselves need.
- Goals: persuasion n/a; novice access met; accuracy and currency met; course and self-study met
- Strengths to keep: honest 'optional' framing; one bullet per chapter stating the deliverable.

### 19-cdisc.qmd
- Verdict: The strongest chapter of the three for this reader. The censoring-code pitfall, the executed ADSL and ADTTE derivations with declared join relationships, and the independent re-derivation compared subject by subject are the right lessons, and the Tier 1 fixes (CNSR == 0, mITT, TRTEDT from EX, LLM data rule) are present. The regulated-computing section added in Phase K is the weak part: it misstates the eCTD folder structure, presents Part 11 without the 2003 enforcement-discretion guidance, overstates what Part 11 governs, and the display-only tern sketch would not run and does not implement the mock it claims to.
- Goals: persuasion met (opening is concrete); novice access partly (heavy acronym load, though expanded); accuracy and currency partly; course and self-study met
- Strengths to keep: the CNSR pitfall at 19:368-383 and its executed demonstration; executed verification callouts that compare two derivations; the shell and mock discussion; the LLM prompt that sends the specification and synthetic rows, never data (19:1147-1150); the Part 11 versus E6(R3) distinction.

### 20-testing.qmd
- Verdict: The testing half is excellent and distinctive: structure versus correctness, a planted-mutant demonstration that actually runs, and an executed proof that test_all() exits 0 on failure. The CI half teaches a workflow that will go red for a reason the chapter never mentions (test_all() does not load the project's functions), uses an action major version three releases behind the book's own workflow, and asks the student to audit the book's workflow with a solution that no longer describes it. The book's own workflow contradicts the chapter's least-privilege advice.
- Goals: persuasion met; novice access partly; accuracy and currency partly; course and self-study partly
- Strengths to keep: opening story (20:3-15); test-ci-exit-status chunk (20:1322-1341); test-crf-mutant and test-crf-verify (20:1097-1136); the red-log table (20:1697-1707); the tj-actions supply-chain example with CVE.

### 22-sas.qmd
- Verdict: Accurate on the details that matter most and that earlier reviews flagged (XPT not SAS, GENMOD PARAM=GLM, PHREG CLASS, censoring list cnsr(1 2), between-within with TYPE=UN), and the defaults table (22:406-422) is genuinely useful to a professional. It omits the one industry practice the chapter's premise most needs, cross-language double programming with PROC COMPARE, and its MMRM omits the baseline covariate that a trial MMRM almost always includes. Several numbers are typed in rather than computed.
- Goals: persuasion partly (screening-anecdote opener is unsourced and program-specific); novice access met; accuracy and currency partly; course and self-study met (no SAS required)
- Strengths to keep: tbl-sas-defaults; the missing-value comparison pitfall (22:265-273); the annotated MERGE log and its notes; the round-trip verification callout; the 671 versus 508 check question.

## Findings

### G-practice-01
File: analysis/report/19-cdisc.qmd
Line: 1359
Quote: Most sponsors have converged on the names `datasets/` and `analysis/programs/`, though the eCTD standard itself does not mandate these exact names.
Severity: major
Viewpoint: referee
Evidence: verified (https://www.fda.gov/media/153632/download, Study Data Technical Conformance Guide v6.1 March 2026, accessed 2026-11-26; pdftotext output, Section on file directory structure: 'Place software programs for ADaM datasets, tables and figures in this subfolder' under m5/datasets/[study]/analysis/adam/programs)
Prior: new
Section: 5.5
Problem: FDA's Study Data Technical Conformance Guide specifies the folder tree: m5/datasets/[study]/tabulations/sdtm, m5/datasets/[study]/analysis/adam/datasets, and m5/datasets/[study]/analysis/adam/programs (plus legacy, misc, profiles). The path `analysis/programs/` is wrong (it omits `adam/`), and the claim that the names are a sponsor convention rather than an FDA specification is wrong. The surrounding paragraph (1350-1357) also places datasets under Module 5 'for each study' without naming the m5/datasets top-level folder.
Why it matters: A programmer who builds a submission folder from this paragraph builds a nonconforming one; a pharma referee will read this as an author unfamiliar with the TCG.
Fix: Replace 1356-1361 with: 'FDA's Study Data Technical Conformance Guide fixes the layout: m5/datasets/<study>/tabulations/sdtm/ for SDTM, m5/datasets/<study>/analysis/adam/datasets/ for ADaM, and m5/datasets/<study>/analysis/adam/programs/ for the programs that produced the ADaM datasets, tables, and figures. Define-XML sits beside the datasets it describes.' Cite the TCG (already in the bibliography as fda2024conformance; update the key to the current version).

### G-practice-02
File: analysis/report/19-cdisc.qmd
Line: 1192
Quote: A system covered by Part 11 must generate a computer-generated, time-stamped audit trail.
Severity: major
Viewpoint: referee
Evidence: verified (https://www.fda.gov/regulatory-information/search-fda-guidance-documents/part-11-electronic-records-electronic-signatures-scope-and-application, accessed 2026-11-26: September 2003 guidance states FDA does 'not intend to take enforcement action to enforce compliance with the validation, audit trail' and record-retention and copying requirements, under the conditions stated)
Prior: new
Section: 5.5
Problem: The Part 11 subsection (1178-1236) presents audit trails, record retention, and access controls as flat regulatory requirements. It never mentions the 2003 Scope and Application guidance, under which FDA exercises enforcement discretion on validation, audit trails, record retention, and record copying and relies on predicate rules and a documented risk assessment. That guidance is how Part 11 is actually applied, and it is the bridge to the E6(R3) risk-based discussion that follows.
Why it matters: The chapter's later contrast ('Part 11 is a rule about the record; E6(R3) is risk-based') is partly false: FDA's own Part 11 practice has been risk-based since 2003. A referee will flag this; a new programmer will overestimate what Part 11 alone demands.
Fix: Add after 1190: 'In practice FDA reads Part 11 through its 2003 guidance, Part 11, Electronic Records; Electronic Signatures: Scope and Application, which narrows the rule's scope and states that FDA will exercise enforcement discretion on validation, audit trails, record retention, and record copying, while expecting the sponsor to justify its controls by a documented risk assessment and to meet the predicate rules.' Add the guidance to the bibliography and to Further reading.

### G-practice-03
File: analysis/report/19-cdisc.qmd
Line: 902
Quote: The shell this code implements is identical, row for row, to the mock above.
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new (voice-pass-concerns.md section 2 item 1 raised the code defects; still present)
Section: 5.5
Problem: The tern sketch at 886-899 cannot run: `adtte` has no `event` column (`is_event = 'event'`), and `analyze_vars('CNSR', afun = s_proportion, .stats = 'n_prop')` is not a valid call for a censoring code. Even if it ran, it would not reproduce the mock: the mock at 855-864 has a 'Log-rank p-value' row and an event count, while summarize_coxreg() reports a Cox model estimate and its Wald or likelihood test. The prose then asserts row-for-row identity, which is the very shell-fidelity claim the section teaches students to verify.
Why it matters: The section's lesson is 'a table that computes the right numbers in the wrong shell is still a finding'. The book's own example is such a finding, and a student copying it gets an error.
Fix: Either (a) make the example match its mock with a validated pattern from the tern documentation (for example a count of events derived as `is_event = CNSR == 0` added to adtte before the layout, plus `coxph_pairwise()` for the hazard ratio and log-rank p), and test it once outside the book, or (b) cut the code and replace 902-904 with: 'In tern, each row of the shell becomes one analysis function in the layout, in the shell's order; the dry run on placeholder data is compared line by line against the mock before the data are locked.' Do not claim identity without having run it.

### G-practice-04
File: analysis/report/19-cdisc.qmd
Line: 1061
Quote: The standard validation of an ADaM dataset or a table in industry
Severity: major
Viewpoint: referee
Evidence: inferred (professional practice; consistent with E6(R3)'s risk-based approach discussed in the same chapter at 1262-1274)
Prior: new
Section: 5.5
Problem: Double programming is presented as the validation applied to every ADaM dataset and table. Sponsors and CROs assign QC levels by risk: independent double programming for primary and key secondary efficacy outputs and key derived datasets, code review or spot checks for lower-risk listings and supportive tables. The chapter later argues (1262-1274) that validation effort must be scaled to risk, so the earlier blanket statement contradicts its own E6(R3) section.
Why it matters: An entry-level programmer will be assigned a QC plan with tiers on day one; a referee will see the inconsistency with the risk-based argument.
Fix: Rewrite 1061-1062 as: 'For the outputs that carry the trial's conclusions (the primary and key secondary efficacy datasets and tables), the standard validation is double programming. Lower-risk outputs are commonly validated by code review or targeted checks, according to a QC plan that assigns a level to each output.' Add one sentence linking this to the risk-based framework at 1262.

### G-practice-05
File: analysis/report/22-sas.qmd
Line: 1255
Quote: Equivalence means estimates that agree to several decimal places on the same data
Severity: major
Viewpoint: referee
Evidence: verified (grep -rn -i -e 'proc compare' analysis/report --include='*.qmd' returned no match)
Prior: new
Section: 5.5
Problem: The chapter's premise is that an R fit and a SAS fit must be made to agree, and 19 describes double programming, but neither chapter shows PROC COMPARE, the comparison tool used in nearly every SAS-based QC workflow, nor the cross-language QC pattern that is now the commonest real use of both languages (primary in R, QC in SAS, or the reverse). 19 shows diffdf only display-only (19:1069-1071). The chapter's exercises compare R with R-reproducing-SAS-defaults, never a dataset compare across the language boundary.
Why it matters: The SAS chapter's most likely on-the-job use for an R-first graduate is validating or being validated by a SAS programmer. Without PROC COMPARE (BASE=, COMPARE=, ID, CRITERION=, and reading its 'Values Comparison Summary'), the student cannot do that job, and the section on XPT round trips stops one step short.
Fix: Add a short subsection to 22's transport section, 'Comparing across the boundary': a display-only `proc compare base = qc.adtte compare = work.adtte listall criterion = 1e-8; id usubjid; run;`, an annotated excerpt of its summary, and the R side executed with `all.equal()` or `waldo::compare()` on the round-tripped file. Point from 19:1066 to it.

### G-practice-06
File: analysis/report/22-sas.qmd
Line: 667
Quote: Visit, treatment, and their interaction enter as fixed effects.
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new (Part 6 asked for 'an MMRM in both languages', now present; this concerns its specification)
Section: 5.5
Problem: The description and both code blocks (676-697) specify the trial MMRM without the baseline value of the outcome and without baseline-by-visit interaction, and the outcome is the raw value rather than change from baseline. A primary MMRM in a regulated trial almost always adjusts for baseline (and often baseline by visit), and the pre-specified covariates are part of the SAP. The chapter also does not say that the MMRM's validity under missing data rests on MAR, which 17 discusses.
Why it matters: Students will copy this as 'the' MMRM. A referee will regard the omission of baseline adjustment as a specification error in the one place the book shows the trial primary analysis in both languages.
Fix: Simulate a baseline value in `long`, model change from baseline, and write `model chg = base treatment visit treatment*visit base*visit / ddfm = kr solution;` and `mmrm(chg ~ base * visit + treatment * visit + us(visit | subject), ...)`. Add one sentence: 'The MMRM uses all observed visits and is valid under missing at random given the model; @sec-missing covers sensitivity analyses for departures from it.'

### G-practice-07
File: analysis/report/20-testing.qmd
Line: 1305
Quote: Rscript -e 'res <- tinytest::test_all()'
Severity: major
Viewpoint: student
Evidence: inspected (installed tinytest vignette source, using_tinytest.Rnw lines 484-489: 'To run all the tests interactively, make sure that all functions of your new package are loaded. After that, run test_all')
Prior: fix for Finding 10 incomplete (the exit status is fixed; the load step is absent)
Section: 5.2
Problem: test_all() runs the files in inst/tinytest without loading the project's own functions. Every CI recipe in the chapter (20:1305, 1532, 1591, 2120) calls it in a fresh Rscript process that has never sourced R/ or loaded the package; the setup-renv workflow does not even install the project. Any real test that calls a project function, such as clean_crf() from the worked example, fails with 'could not find function'. The chapter's own CI demonstrations avoid this only because their test files test `1 + 1` and janitor (20:1326, 1670-1676). The comment at 20:348-349 acknowledges the issue for the book chunk but never resolves it for CI.
Why it matters: Exercises 12 and 13 ask the student to build exactly this workflow on their own code; it will go red on the first real test, and the red-log section does not list 'could not find function' among common failures.
Fix: Change the test step everywhere to `Rscript -e 'pkgload::load_all(); res <- tinytest::test_all()' -e 'quit(status = as.integer(tinytest::any_fail(res)))'` (add pkgload to the lockfile), or for a compendium without a DESCRIPTION, `-e 'invisible(lapply(list.files("R", full.names = TRUE), source))'` first. Alternatively use `tinytest::build_install_test()`. Add a row to @tbl-ci-failures: Tests, `could not find function "clean_crf"`, project functions not loaded, load them before test_all(). Make one of the CI demonstration suites call a project function so the recipe is exercised.

### G-practice-08
File: analysis/report/20-testing.qmd
Line: 2014
Quote: At the time of writing every action in the file is pinned by tag, not SHA, and there is no `permissions:` block.
Severity: major
Viewpoint: PI
Evidence: inspected (cat .github/workflows/render-book.yml: `permissions: contents: write`; `schedule: - cron: '17 9 * * 1'`; `uses: actions/checkout@v7`; host render step runs `quarto render analysis/report`; job-level `GITHUB_PAT: ${{ secrets.GITHUB_TOKEN }}`)
Prior: new
Section: 5.5
Problem: The solution to exercise 10 no longer describes the book's workflow, which was replaced by the consolidated zzcollab workflow (commits 570da48, 40b704d, 89a87a5). It now has a `permissions:` block granting `contents: write`; it also has a weekly schedule; the host render is no longer `--to html`; and secrets are not confined to the deploy step (GITHUB_PAT is set job-wide, and a release step uses GH_TOKEN). More substantively, the book's own workflow contradicts the chapter: it grants write permission to the whole job, pins every action by tag including the third-party Netlify action the solution singles out, and runs no tests at all, which by the chapter's own caption to @tbl-ci-checklist 'proves that the report compiles, not that it is correct'. 20:1758 nevertheless says 'The book you are reading is built this way.'
Why it matters: A skeptical PI who opens the repository will find the book not following its own rules; a student comparing the solution with the file will be confused.
Fix: Either harden the workflow (SHA pins, job-level `contents: read` with `contents: write` only on the release step, a test step), or rewrite the solution to describe the current file honestly and turn the gap into the lesson: 'The book's workflow grants contents: write because it publishes a PDF release; a safer design scopes that permission to one job.' Compute the solution's description from the file at render time where possible, as the audit chunk already does, and drop the hand-written 'At the time of writing' sentence. Rephrase 20:1758 to say what the book's CI does and does not check.

### G-practice-09
File: analysis/report/20-testing.qmd
Line: 1296
Quote: uses: actions/checkout@v4
Severity: minor
Viewpoint: referee
Evidence: verified (https://github.com/actions/checkout/releases, accessed 2026-11-26: v7.0.1 marked Latest; v6.1.0, v5.1.0, and v4.4.0 also listed)
Prior: new
Section: 5.4
Problem: All workflow listings (20:1296, 1520, 1873, 1895, 1920, 2112) use checkout v4 (v4.4.0 at 1920 does exist and the SHA footnote is dated October 2026). The current major is v7, which the book's own workflow uses. Teaching a three-majors-old pin without saying so invites a Dependabot flood on day one and contradicts the 'keep pins current' advice at 1923-1929.
Why it matters: Currency as of November 2026; aging prose.
Fix: Update listings to the current major, or keep v4 but add one dated sentence: 'Major versions of actions change roughly yearly; the listings use v4 for illustration (as of 2026-10). Use the current major and let Dependabot keep it current.' Move version tags into the chapter's 'As of' box (house rule 9).

### G-practice-10
File: analysis/report/19-cdisc.qmd
Line: 1245
Quote: Neither Part 11 nor a
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new (voice-pass-concerns.md section 3 raised it; still present)
Section: 5.5
Problem: The sentence at 1245-1247 says Part 11 will not accept a console derivation 'as the basis for a submitted result'. Part 11 governs electronic records and signatures; it does not regulate how an analysis result was computed. The pitfall at 1400-1408 states this correctly ('Part 11 governs the record, not the software'), so the chapter contradicts itself.
Why it matters: A referee will see the inconsistency; a student will cite Part 11 for a claim it does not make.
Fix: Replace with: 'A sponsor's SOPs will not accept it as the basis for a submitted result, and an inspector who asks how the number was produced will find no record. Part 11 itself is silent on how a result is computed; the requirement comes from the sponsor's quality system and E6(R3)'s expectations for traceable data.'

### G-practice-11
File: analysis/report/19-cdisc.qmd
Line: 110
Quote: Since December 2016, the United States Food and Drug Administration (FDA) has required study data in CDISC formats for new drug applications (NDAs)
Severity: minor
Viewpoint: referee
Evidence: unverified (binding guidance 'Providing Regulatory Submissions in Electronic Format: Standardized Study Data' not opened in this review)
Prior: new (the same point is open for preface.qmd:49 in voice-pass-concerns.md section 3)
Section: 5.5
Problem: The requirement applies to studies that started after 17 December 2016 for NDAs, ANDAs, and certain BLAs, and after 17 December 2017 for commercial INDs, and the supported standard versions are set by the FDA Data Standards Catalog. As written, the sentence implies every NDA since that date, omits INDs and ANDAs, and omits the Catalog, which 22:110 does mention.
Why it matters: Accuracy for the pharma referee; consistency with 22 and the preface.
Fix: 'For studies that began after 17 December 2016 (after 17 December 2017 for commercial INDs), FDA requires study data in the standards and versions listed in its Data Standards Catalog, which for clinical data means CDISC SDTM and ADaM.' Have K-web confirm the dates against the binding guidance and make preface.qmd:49 agree.

### G-practice-12
File: analysis/report/19-cdisc.qmd
Line: 1256
Quote: The European Medicines Agency's Step 5 adoption
Severity: minor
Viewpoint: referee
Evidence: unverified (web search results only, not opened: Federal Register document 2025-17311 dated 2025-09-09 and FDA guidance page for E6(R3), FDA-2023-D-1955)
Prior: new
Section: 5.4
Problem: The E6(R3) paragraph gives the EMA implementation date but not FDA's, although the book addresses US students and FDA reportedly published E6(R3) (principles and Annex 1) as final guidance in September 2025. Annex 2 status is left as 'check the database'.
Why it matters: Currency; a US reader needs the FDA status first.
Fix: Add: 'FDA published E6(R3) as final guidance in September 2025 (principles and Annex 1).' Put the EMA and FDA dates and Annex 2 status in a dated 'As of' table (house rule 9). K-web to confirm against the Federal Register notice.

### G-practice-13
File: analysis/report/19-cdisc.qmd
Line: 700
Quote: Deaths after a readmission are events
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (voice-pass-concerns.md section 2 raised the adjacent 'must be smaller' point; still present)
Section: 5.5
Problem: 'Deaths after a readmission are events here and not there' is wrong: a subject readmitted and then dead is an event in both parameters (in RDTH30 via the readmission). What differs is the event date and EVNTDESC, not whether the subject counts. 'Must be smaller' (699) holds only if at least one composite event is a readmission without a later death; 'at most' is the correct relation. The DTH30 derivation (668) also lacks the 30-day window check that RDTH30 has (518).
Why it matters: The exercise teaches parameter logic in BDS; the explanation misleads on exactly that logic.
Fix: Replace 699-701 with: 'Every DTH30 event is also an RDTH30 event, so the DTH30 count is at most the RDTH30 count; for a subject readmitted and then dead, the RDTH30 event is the readmission and the DTH30 event is the death, on a later date.' Add `& DTHDT <= STARTDT + 30` to the DTH30 CNSR condition.

### G-practice-14
File: analysis/report/19-cdisc.qmd
Line: 942
Quote: This is the same discipline as the `diffdf` comparison in @sec-cdisc-industry
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (voice-pass-concerns.md section 4 item; still present)
Section: 5.6
Problem: The sentence sits inside @sec-cdisc-industry and points to it; 951-952 refers to 'the ADaM double-programming check earlier in this chapter', which comes later (1059-1114).
Why it matters: A reader following the reference finds themselves where they started.
Fix: Give the double-programming subsection its own anchor (for example {#sec-cdisc-double}) and write 'the diffdf comparison in @sec-cdisc-double, later in this section'; change 'earlier' at 951 to 'later'. Better, move the double-programming subsection above the TLF subsection so the reference is backward.

### G-practice-15
File: analysis/report/19-cdisc.qmd
Line: 1074
Quote: independent derivation of the whole `ADTTE`, from the raw CSV
Severity: minor
Viewpoint: referee
Evidence: inferred
Prior: new
Section: 5.5
Problem: In industry, the QC programmer derives from the same SDTM input and the same specification, not from raw collection files; the raw files are usually not available to statistical programming. The book's QC derivation from outcomes.csv and visits.csv tests SDTM mapping and ADaM derivation together. That is a fine check, but it is not double programming as practiced, and the text (1109-1114) presents it as such.
Why it matters: A student will describe the wrong practice in an interview or QC plan.
Fix: Add after 1075: 'In a sponsor, the QC programmer starts from the same SDTM and the same specification. Deriving from the raw files, as here, also checks the SDTM mapping; it is stronger than standard double programming and is possible here only because the synthetic raw files are available.'

### G-practice-16
File: analysis/report/22-sas.qmd
Line: 128
Quote: Industry positions will expect SAS with R as a second skill, and academic positions the reverse.
Severity: minor
Viewpoint: PI
Evidence: unverified (no source opened; claim about 2026 hiring practice)
Prior: new
Section: 5.4
Problem: The labor-market claim is unsourced and stated as a rule. Several large sponsors now produce submission outputs in R, and 19:769-771 states the late-2010s shift to R without a source ('Until the late 2010s, almost all ADaM work in industry was done in SAS'). The two chapters frame the market differently and neither cites evidence. The claim will age badly in either direction.
Why it matters: Persuasion and currency; a PI deciding whether a student should spend a week on SAS needs evidence, not a generalization.
Fix: Replace with a dated, hedged sentence and a source: 'As of 2026, many sponsor and CRO job postings still list SAS, increasingly alongside R; check postings in the sector you are targeting.' Cite a survey or the R Consortium submissions pages already in the footnote; align 19:769 to the same wording.

### G-practice-17
File: analysis/report/22-sas.qmd
Line: 3
Quote: R-only graduates of this program have reported being screened out
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (the plan, line 907, called this 'the real hook'; this finding concerns its framing, not its use)
Section: 5.1
Problem: Both industry chapters open with unsourced alumni testimony addressed to one program ('graduates of this program', 22:3; 'Alumni of this program', 19:3). A self-study reader or a data science student from another program is not part of 'this program', and the claim cannot be checked.
Why it matters: Framing tension (prompt Section 2); persuasion that relies on unverifiable anecdote weakens with a skeptical PI.
Fix: Write 'Graduates of biostatistics and data science programs report...' and, if possible, add one checkable fact (for example the share of sampled pharma statistical-programming postings that list SAS, with a date and source).

### G-practice-18
File: analysis/report/22-sas.qmd
Line: 660
Quote: A random slope with an unstructured covariance needs `random intercept visit / subject = subject type = un;`
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: In the example, `visit` is in the CLASS statement (615). With a CLASS variable, `random intercept visit` fits a random effect for each visit level, not a random slope; a random slope requires a continuous time variable that is not in CLASS.
Why it matters: A student translating an lmer random-slope model will write the wrong SAS model.
Fix: 'A random slope needs a continuous time variable outside the CLASS statement, for example `random intercept time / subject = subject type = un;` with `time` numeric, matching `(1 + time | subject)` in lmer.'

### G-practice-19
File: analysis/report/22-sas.qmd
Line: 1096
Quote: It truncates a longer name to
Severity: minor
Viewpoint: student
Evidence: unverified (haven and ReadStat behavior not checked; the stopifnot at 1114 prevents the chunk from exercising the case)
Prior: new
Section: 5.5
Problem: The claim that haven::write_xpt() silently truncates names longer than eight characters for version 5 is asserted, not shown. My recollection is that ReadStat rejects an overlong name with an error rather than truncating; I did not verify this. The chapter's rule is to show behavior by execution, and the chunk guards against the case before it can be observed.
Why it matters: If write_xpt() errors, the warning is wrong in the safe direction but still wrong; if it truncates, the book should demonstrate it.
Fix: Add a short executed chunk: `try(haven::write_xpt(data.frame(LONGNAME1 = 1, LONGNAME2 = 2), tempfile(), version = 5))` and describe what it actually prints.

### G-practice-20
File: analysis/report/22-sas.qmd
Line: 860
Quote: so the 163 HF-HOME subjects lost to
Severity: minor
Viewpoint: referee
Evidence: inspected (the numbers match frozen output: grep of _freeze/19-cdisc/execute-results/html.json shows `nrow(adtte_events)` 508 and CNSR 2 count 163)
Prior: new
Section: 5.6
Problem: 163, 508, and 671 (22:860, 869-874) are typed in. They are currently correct but break house rule 13 (one source for every running-example number); the same 163 is typed in 15b:246.
Why it matters: A regenerated dataset silently desynchronizes the check question from the data.
Fix: Compute them with inline R from `adtte` (`sum(adtte$CNSR == 2)`, `sum(adtte$CNSR == 0)`, and their sum), which is already built in the hidden chunk at 755.

### G-practice-21
File: analysis/report/22-sas.qmd
Line: 107
Quote: requires its datasets in SAS XPORT (XPT version 5) transport format
Severity: minor
Viewpoint: referee
Evidence: verified (https://www.fda.gov/media/153632/download, Study Data TCG v6.1 March 2026, accessed 2026-11-26: 'The Transport Format (XPORT) Version 5 is the file format for the submission of all electronic datasets')
Prior: new
Section: 5.4
Problem: The claim is correct as of the current TCG. However, the impending change (CDISC Dataset-JSON, piloted in R Consortium Pilot 5) appears only in a footnote of 19 (19:1053) and nowhere in 22, whose transport section and boundary figure call XPT v5 'the durable interchange format'. This is the most likely sentence in 22 to age.
Why it matters: Currency; the reader will meet Dataset-JSON within the life of the book.
Fix: Add one dated sentence to 22's transport section: 'As of 2026-11, FDA's Technical Conformance Guide still requires XPT v5; CDISC Dataset-JSON is being piloted as a replacement (@sec-cdisc-industry). Check the current TCG before a submission.' Remove 'durable' from the fig-cap.

### G-practice-22
File: analysis/report/20-testing.qmd
Line: 586
Quote: it can warn at any failure but stop the pipeline only once failures exceed a fraction of the rows
Severity: minor
Viewpoint: student
Evidence: unverified (pointblank documentation not opened)
Prior: new (voice-pass-concerns.md section 2; still present)
Section: 5.5
Problem: In pointblank's agent workflow, action levels set warn and stop states recorded in the report; to my knowledge they do not halt the R session as they do when validation functions are applied directly to a table. The prose and the display-only code (593-598) imply the pipeline stops. 638-641 does correctly add stopifnot(all_passed()).
Why it matters: A student will believe the pipeline is guarded when it is not, the exact failure the section warns against at 623-626.
Fix: Verify against the pointblank documentation; if confirmed, write 'In an agent, these thresholds set the step's state in the report; to stop the script, test the result, for example `stopifnot(all_passed(agent))`, as below.'

### G-practice-23
File: analysis/report/20-testing.qmd
Line: 662
Quote: out <- confront(hf_rand, rules)
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (voice-pass-concerns.md section 2; still present)
Section: 5.5
Problem: The rule set includes `visit_day >= 0` (659), a column of the visits table, but it is confronted with the randomization table `hf_rand`, whose rules at 539-542 involve only `arm` and `patient_id`. `hf_rand`, `hf_visits`, and `hf_outcomes` are never defined in the chapter.
Why it matters: A student who runs the display-only code gets an error or a rule evaluated as missing, in a section about trustworthy checks.
Fix: Split into two validators (one on `hf_rand`, one on `hf_visits`), and add one line defining the three tables from the HF-HOME CSVs where the section begins.

### G-practice-24
File: analysis/report/20-testing.qmd
Line: 696
Quote: `ascertained` is logical with no missing values
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (voice-pass-concerns.md section 2; still present)
Section: 5.2
Problem: The exercise asks for a type check, but neither solution (705-722) checks that `ascertained` is logical; both check only for missing values. The solution's comparison of concision (725-731) therefore compares rules that do not match the exercise.
Why it matters: Exercise and key disagree; a student who writes the type check will think they over-did it.
Fix: Add `col_is_logical(columns = ascertained)` to the agent and `is.logical(hf_outcomes$ascertained)` to the stopifnot() version.

### G-practice-25
File: analysis/report/20-testing.qmd
Line: 1189
Quote: 4. Make a second mutant that parses Site C's dates day first
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (voice-pass-concerns.md section 5; still present)
Section: 5.6
Problem: Exercise numbers run 1 (279), 2 (457), 1 (694), 3 (793), 4 (936), 4 (1189), 5 (1227). Two exercise 1s and two exercise 4s; the Phase K insertions (declarative validation, style) were numbered independently.
Why it matters: Instructors and graders refer to exercises by number.
Fix: Renumber 1 to 13 in order (694 becomes 3, 793 becomes 4, 936 becomes 5, 1189 becomes 6, and so on), and update any cross-references in G-instructor-guide.qmd.

### G-practice-26
File: analysis/report/20-testing.qmd
Line: 956
Quote: It leaves the reformatted file staged for the
Severity: minor
Viewpoint: student
Evidence: unverified (pre-commit documentation not opened; behavior from expert knowledge)
Prior: new (voice-pass-concerns.md section 3; still present)
Section: 5.5
Problem: When a pre-commit hook rewrites a file, the commit is aborted and the rewritten file is left modified in the working tree but unstaged; the author must `git add` it again. 'Staged' is the opposite.
Why it matters: A novice will commit again without `git add` and get the same failure.
Fix: 'It leaves the reformatted file modified but unstaged; run `git add` on it and commit again.'

### G-practice-27
File: analysis/report/20-testing.qmd
Line: 54
Quote: @sec-types for dates and coded values
Severity: minor
Viewpoint: student
Evidence: inspected (preface.qmd:233-250 lists 20-testing in core week 9 and 14-types outside the core)
Prior: new
Section: 5.3
Problem: A core chapter (testing, week 9) lists a non-core chapter (@sec-types) as a prerequisite. The one-quarter core is therefore not self-contained. 19-cdisc also requires @sec-types (19:55), so the pharmaceutical track ('add @sec-cdisc and @sec-sas to the core', preface.qmd:253) also silently needs 14-types.
Why it matters: Prompt 5.3 asks whether any core chapter depends on a non-core chapter; this one does.
Fix: Either move the date and coded-value material 20 actually uses into a two-sentence aside in 20 and drop @sec-types from its 'You'll need', or add 14-types to the core. In the preface, say that the pharmaceutical track adds 14-types with 19 and 22.

## Notes for the lead

- Prior Tier 1 and Part 6 items for my files, checked in current source: 20 CI exit status fixed (20:1305-1306, demonstrated 20:1322-1341); 20 'Quiz question and answer name different functions' not found; 19 CNSR == 0 fixed throughout; 19 mITT, safety set, TRTEDT from EX, analysis set versus estimand population fixed (19:385-407, 437-441); 19 LLM pasting SDTM fixed (19:1147-1150); 19 SDTM dates are character (19:221-224, verified by stopifnot at 284-285); 22 'FDA requires SAS' fixed (22:106-117); 22 GENMOD PARAM=GLM, PHREG CLASS, MMRM added; 22 MERGE example now plausible; 22 'five introduces six' replaced by 'Six procedures' (22:259). No regressions found.
- voice-pass-concerns.md item '22-sas.qmd:705 between-within with TYPE = UN': I believe the book is correct. The PROC MIXED documentation for DDFM=BETWITHIN states an exception that, with no RANDOM statement and REPEATED TYPE=UN, all effects receive the between-subject degrees of freedom. Not opened in this review (unverified); recommend closing the item after K-web checks documentation.sas.com.
- Items for K-web: R Submissions Pilot 4 response date (May 2026) and Pilot 5 status (19:1021-1028, 1049-1057); riskmetric maintenance-only and val.meter (19:1043-1047); Air 'in beta' (20:861); precommit rev v0.4.3 (20:898); FDA statement that eCTD accepts R packages as .zip (19:1390-1393); FDA CDISC requirement dates (19:110, preface.qmd:49); FDA E6(R3) final guidance date (19:1252); whether E6(R3) text uses ALCOA (19:1280 says it does not); Dependabot alert coverage for SHA pins (20:1926-1929).
- Cross-chapter: the HF-HOME derivation of ADSL and ADTTE is duplicated in a hidden chunk in 22 (22:755-814). This is deliberate for standalone rendering, but it is a second source of the same numbers (house rule 13); a shared `R/` function would remove the drift risk.
- Cross-chapter: 14b-functions appears in neither the core list nor the 'outside the core' list in preface.qmd:233-250 (J-cross to confirm).
- Style: 20 and 22 code use double-quoted strings while 19 uses single quotes. This is code, not prose, so not a house-rule violation, but it is inconsistent within one volume.
- Not checked: whether tern, Tplyr, riskmetric, diffdf, pointblank, validate, and pkglite display-only code runs (packages not installed; no execution allowed); the haven truncation behavior (G-practice-19); mmrm's Kenward-Roger correspondence to SAS DDFM=KR for unstructured covariance (my recollection is that 'Kenward-Roger' corresponds to DDFM=KR and 'Kenward-Roger-Linear' to KR(LINEAR); not verified).
- Web sources opened (accessed 2026-11-26): https://github.com/actions/checkout/releases; https://www.fda.gov/media/93818/download (eCTD TCG v1.8, November 2022; confirms datasets go per the Study Data TCG); https://www.fda.gov/media/153632/download (Study Data TCG, revision history through v6.1 March 2026; folder structure and XPT v5); https://www.fda.gov/regulatory-information/search-fda-guidance-documents/part-11-electronic-records-electronic-signatures-scope-and-application; one web search (E6(R3) FDA final guidance; results not opened).
