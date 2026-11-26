# Raw report H-cases
*2026-11-26 09:36 PST*

## Header
- Agent: H-cases
- Files read in full: part-7.qmd (23 lines), 23-penguins.qmd (1119 lines), 24-adni.qmd (1401 lines), 25d-ethics.qmd (1164 lines), 25c-federal.qmd (706 lines)
- Files only inspected: _habits.md (full, 27 lines); preface.qmd (lines 215 to 245, core table); _quarto.yml (part-7 block); 20-testing.qmd (grep for SHA pinning, lines 1863 to 2165); 18-analysis-plan.qmd (grep for repositories, lines 1399 to 1400); 10-zzcollab.qmd, 17-missing.qmd, 05-git-solo.qmd, 11-quarto.qmd, 21-ai-coding.qmd, 00-intro.qmd, E-lab-software.qmd (anchor greps only); references.bib (grep of cited keys); analysis/data/raw_data/hfhome/demographics.csv and crf_export.csv (header lines); frozen output in the tracked freeze cache for 23, 24, 25c, 25d (read with a python3 JSON reader; cache committed in 4545265, the same commit as the latest source edit of all four chapters); zzcollab Makefile templates (grep for make targets); zzlongplot R/lplot.R (signature); installed renv 1.3.1 NEWS.md and R 4.6.2 NEWS (grep)
- Code executed: No code executed
- Web sources opened: 4 (list in findings)

Helper commands used, none of which executes book code: grep, sed-free Read, wc, git log, python3 -I to parse JSON and HTML text, curl -sL to fetch four public pages into the session scratchpad. A fifth fetch (a Digital Omnibus summary page) returned only a cookie banner and is not counted.

## Chapter summaries

### part-7.qmd
- Verdict: A clear, short part introduction that names the five chapters and their roles. Its one sentence of course placement conflicts with the preface's one-quarter core, which includes three of its five chapters.
- Goals: persuasion n/a; novice access met; accuracy and currency met; course and self-study partly
- Strengths to keep: brevity; the 'least skippable' framing of the case studies.

### 23-penguins.qmd
- Verdict: The strongest worked model in the book for a novice: every number is computed, the residuals-by-sex demonstration is a memorable lesson, and the planted-bug test is exactly the right habit. It weakens itself in three places: it claims pre-specification it did not do, its causal-language passage misstates what a target trial is, and its CI workflow breaks the book's own pinning rule.
- Goals: persuasion partly (no real-world stakes; the stakes are pedagogical); novice access met; accuracy and currency partly; course and self-study met
- Strengths to keep: the arc table as a capstone checklist; computed inline numbers; residuals against omitted variables; the mutant test and its explanation of why the slope test still passes; the 'Hosting is not archiving' check; the data-science-friendly dataset.

### 24-adni.qmd
- Verdict: The most professionally valuable chapter in my set: a DUA-restricted prediction study with a synthetic stand-in, participant-level validation, calibration, and a cohort flow. Its central lesson (outcome classification under dropout) is undercut by a boundary bug in its own model answer, its literature anchor misreports the cited paper, and its deposit table would publish a container image that plausibly carries the restricted data.
- Goals: persuasion met (the family vignette is vivid); novice access partly (survival and penalized-regression terms are undefined); accuracy and currency partly; course and self-study partly (not in the core; demanding for self-study)
- Strengths to keep: the opening vignette; the synthetic generator with schema assertions and the 'three rules' for generators; exercise 1's four-way comparison of dropout handling; the participant-level folds exercise; the TRIPOD+AI mapping table; the statement that synthetic numbers must never be reported.

### 25d-ethics.qmd
- Verdict: A persuasive chapter that a skeptical PI would respect: it opens on a real case, ties each failure to where it is caught, and demonstrates the overlapping-interval fallacy with executed code. Its causal-language guidance is internally inconsistent, its worked confounding example silently adjusts for a likely mediator, and as a core chapter it depends on a non-core chapter.
- Goals: persuasion met; novice access met; accuracy and currency partly; course and self-study partly
- Strengths to keep: OkCupid opening; the 'caught by' table; the ASA principles map; the misconduct versus QRP distinction; flag_causal(); the truncated-axis and overlap demonstrations with computed numbers; Obermeyer as a data-science bridge; the HF-HOME subgroup half-width exercise.

### 25c-federal.qmd
- Verdict: The Tier 1 PHI-deposit error is fixed in the prose and tables, and the dated-table discipline is the right design. The fix is incomplete in the chapter's own executable check, which routes identifier-bearing raw files to the controlled-access deposit; the dated table omits several binding requirements and leaves four rows unverified; and the EU AI Act example is misclassified.
- Goals: persuasion partly (the opening vignette is hypothetical); novice access met; accuracy and currency partly; course and self-study met
- Strengths to keep: the dated 'as of' table with a Verified column; the repository decision flowchart; 'Hosting is not archiving'; the Paper A versus Paper B public-access exercise; the licensing section's separation of code, prose, and participant-data terms.

## Findings

### H-cases-01
File: analysis/report/23-penguins.qmd
Line: 121
Quote: The model was chosen before the coefficients were seen
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The arc table claims the model was pre-specified, but the chapter selects it from an exploratory plot of the same data ('The structure suggests the model', line 396 to 398), there is no SAP for this analysis, and the exercise 2 solution then says 'Report the comparison you pre-specified, not the one that came out better' (line 743) when no comparison was pre-specified. Line 670 recommends reporting both models.
Why it matters: This chapter is the stated model for the capstone. A student learns that 'chosen before the coefficients were seen' is satisfied by choosing after looking at a scatter plot, which is the analytic flexibility that 25d's QRP table (line 223) condemns.
Fix: Add a three-line pre-specification box before the scatter plot (model, primary comparison, sensitivity analyses), tag it, and change the arc row's 'Done when' to 'The model and its sensitivity analyses are written down and tagged before the plot or the fit'. Alternatively, label the penguins analysis explicitly exploratory and change line 743 to 'State which comparison you report, and why, before you see either'.

### H-cases-02
File: analysis/report/23-penguins.qmd
Line: 441
Quote: are real but an order of magnitude smaller.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.5
Problem: Fixed prose describes computed values that contradict it. The frozen output gives flipper spans of 6 mm by year against 27 mm by species (a ratio of about 4.5, not 10); only the mass spans (140 g against 1,380 g) differ by an order of magnitude. 'Real' is also asserted without any test of the year differences.
Why it matters: The chapter's own rule is that no number in the prose is typed; a qualitative claim about computed numbers is the same drift in a different form.
Fix: 'The between-year differences are several times smaller for flipper length and about ten times smaller for mass.' Drop 'real', or compute the ratio inline and phrase it from the computed value.

### H-cases-03
File: analysis/report/23-penguins.qmd
Line: 658
Quote: Resist over-modeling. The main-effects model fits well.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: The chapter's own computed results contradict the sentence: a quadratic term improves the fit with p = 0.00071 (diagnostics table, line 577), the interaction model's AIC gives the main-effects model a relative likelihood of 0.029 (line 664), and omitted sex shifts residuals by about 390 g (line 628). The opening also says the diagnostics show 'nothing alarming' (line 5 to 6).
Why it matters: A novice is told to resist larger models in the same paragraph that shows three pieces of evidence against the smaller one, which teaches dismissal of diagnostics.
Fix: Replace with 'The main-effects model is adequate for describing the within-species slope, but three checks point to a richer model: curvature, species-specific slopes, and sex. Report it with those checks, rather than adding terms until nothing is left.'

### H-cases-04
File: analysis/report/23-penguins.qmd
Line: 740
Quote: The `anova()` F-test and the AIC comparison answer the same question two ways, and they should agree.
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: AIC and a nested F-test (or likelihood-ratio test) use different criteria. For two added parameters, AIC prefers the larger model when the likelihood-ratio statistic exceeds 4, an implicit alpha of about 0.135, so the two can disagree routinely, and disagreement is not evidence that 'the choice is not doing any work' (line 742).
Why it matters: Students will read disagreement between two criteria as noise rather than as a difference in the question asked (testing versus prediction-oriented selection).
Fix: 'The F-test asks whether the extra slopes are distinguishable from zero at your alpha; AIC asks whether they improve expected out-of-sample fit enough to pay for two parameters, an implicit alpha near 0.14. They can disagree. Decide in advance which question you are answering.'

### H-cases-05
File: analysis/report/23-penguins.qmd
Line: 707
Quote: No such trial exists for 'assign a penguin a longer flipper'. The question is therefore descriptive
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: Target trials are hypothetical by definition; the reason flipper length has no causal effect to estimate is that 'a longer flipper' is not a well-defined intervention, not that no such trial exists. The DAG caption (lines 691 to 693) also asserts 'no arrow runs from one to the other', which is itself a strong causal claim (a null effect) that the chapter says the analysis cannot support.
Why it matters: This is the book's first causal-language lesson in the core path. A student will conclude that a causal question requires an existing or feasible trial, which would rule out most target-trial emulations the citation is meant to teach.
Fix: Replace with 'No target trial can be written for this question, because there is no well-defined intervention that assigns a penguin a longer flipper while holding the rest of the bird fixed. The question is therefore descriptive.' Change the DAG caption to 'The graph omits an arrow from flipper length to body mass because no intervention on flipper length alone is defined, not because the effect is known to be zero.'

### H-cases-06
File: analysis/report/23-penguins.qmd
Line: 165
Quote: One way to automate it is the in-house `zzcollab`
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.3
Problem: The only scaffolding code shown is zzcollab (zzc, make docker-build, make r); the community route is a cross-reference to @sec-zzcollab-assemble. The same applies to the paper render (line 905), the deposit README (line 1018), and the cheat sheet (lines 1072, 1079). Disclosure ('in-house') is present at point of use, which complies, but a reader without zzcollab has no runnable command in this chapter.
Why it matters: Decision 5 requires that a reader without the zz tools can follow every chapter. Here the reader must leave the chapter to find the commands.
Fix: Show the community commands first, in four lines: the rrtools or hand layout from @sec-zzcollab-assemble, renv::init(), docker build -t penguins ., and docker run with quarto render analysis/paper/paper.qmd; then the zzcollab equivalent as the alternative. Put both in the README table and cheat sheet.

### H-cases-07
File: analysis/report/23-penguins.qmd
Line: 950
Quote: uses: actions/checkout@v4
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.4
Problem: The case study's CI workflow pins every action by mutable tag and has no permissions block. 20-testing.qmd:1873 ('Pin actions by commit, not by tag') and its rules of thumb (line 2072 to 2074) make SHA pinning and a permissions block the book's standard, and line 940 says this workflow is the one in @sec-testing-ci.
Why it matters: The arc table presents this chapter as the checklist the capstone copies. The worked model contradicts the chapter that taught the step, so the capstone will inherit the insecure form. Whether v4 is still the current major of actions/checkout as of 2026-11-26 is unverified (route to K-web).
Fix: Replace the four uses lines with the SHA-pinned form used in 20-testing.qmd (for example uses: actions/checkout@<sha> # vX.Y.Z), add permissions: contents: read, and add one sentence pointing to @sec-ci-security.

### H-cases-08
File: analysis/report/23-penguins.qmd
Line: 1105
Quote: Multiple imputation is preferable when missingness may depend on the outcome
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The statement is correct only for missing covariates whose missingness depends on the observed outcome. For a missing outcome whose missingness depends on the outcome itself (the chapter's own example at lines 315 to 318, the heaviest birds unweighed), the data are missing not at random and standard multiple imputation is also biased.
Why it matters: The prerequisites answer sits beside an example of outcome-dependent missingness, so a student will apply multiple imputation to the case it does not fix.
Fix: 'Multiple imputation, with the outcome in the imputation model, is preferable when a covariate's missingness may depend on the observed outcome. If the outcome's missingness depends on the unobserved outcome itself, neither complete case nor standard imputation is unbiased; a sensitivity analysis is needed (@sec-missing).'

### H-cases-09
File: analysis/report/23-penguins.qmd
Line: 624
Quote: sex_gap <- round(diff(tapply(penguins_resid$resid,
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: sex_gap is a difference in mean residuals from a model that omits sex, pooled across species, but line 628 to 629 describes it as the male-female difference 'at the same flipper length and species'. Because males have longer flippers, part of the sex difference is already absorbed by the flipper slope, so the residual gap understates the adjusted sex difference, and pooling hides the species variation that the next sentence describes.
Why it matters: It is the same adjusted-versus-unadjusted confusion that the chapter's Check at line 785 to 797 warns against.
Fix: Either fit lm(body_mass_g ~ flipper_length_mm + species + sex) and report the sex coefficient as the adjusted difference, or describe sex_gap as 'the mean residual of males exceeds that of females by about ... g' without the 'same flipper length' clause.

### H-cases-10
File: analysis/report/23-penguins.qmd
Line: 1018
Quote: `make docker-build`, then `make docker-render REPORT=analysis/paper/paper.qmd`
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.3
Problem: The deposit README answers four questions but omits license and citation, which 25c-federal.qmd:446 to 453 says 'belong in the compendium's root'; and 'A reader given the DOI can rebuild the paper in two commands' (line 1025) assumes the zzcollab Makefile and network access to the base image and package repository at rebuild time, since the image itself is not archived.
Why it matters: The capstone copies this table; a deposit without LICENSE is 'browsable but not legally reusable' by the book's own account (25c:458 to 460).
Fix: Add two rows: 'License: MIT for code, CC BY for text (LICENSE)' and 'How to cite: CITATION.cff with the concept DOI'. Change line 1025 to 'A reader given the DOI can rebuild the paper in two commands, provided the base image and package snapshot remain available; archive the built image if they may not.'

### H-cases-11
File: analysis/report/23-penguins.qmd
Line: 210
Quote: vis_miss(penguins)
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.2
Problem: R 4.5.0 added a base datasets::penguins (installed R NEWS, 'New datasets penguins and penguins_raw'), and the chapter's chunks refer to an unqualified penguins that resolves to the palmerpenguins version only because library(palmerpenguins) is attached later. A student who runs a later chunk in a fresh session, or omits the library call, gets the base version; that its column names differ (for example body_mass rather than body_mass_g) is from memory and unverified.
Why it matters: The failure is an 'object not found' error on body_mass_g that a one-R-course student will not diagnose.
Fix: Use palmerpenguins::penguins in the first chunk (penguins <- palmerpenguins::penguins), as the test file at line 819 already does, and add one sentence noting that base R 4.5 and later ship a different penguins.

### H-cases-12
File: analysis/report/24-adni.qmd
Line: 445
Quote: build_cohort <- function(raw, horizon_days = 3 * 365.25,
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The conversion window ends at 1,095.75 days (line 461 to 462), but a month-36 visit on schedule falls at round(36 * 30.44) = 1,096 days in both the generator (line 349) and the fixture (line 1314), and later still when the visit is late. A dementia diagnosis first recorded at the month-36 visit therefore fails the converted_by_3y test while the participant passes outcome_observed (last_dx_days of at least 1,005.75), so the participant is classed as a non-converter. In the generator, with jitter uniform on -45 to 45 days, about 51 percent of month-36 visits fall after day 1,095.75. The tolerance argument handles early visits only. The same truncation enters km_risk (line 686) and the 'target' in exercise 1, so the four-way comparison cannot reveal it, and no fixture in exercise 5 covers a conversion at month 36.
Why it matters: The chapter's thesis is that quiet outcome misclassification lowers the risk a family hears. Its own model answer misclassifies the closing visit in the same direction, and the error would carry to real ADNIMERGE, where visit dates scatter around the nominal month.
Fix: Close the window on the visit, not a day count: count conversion at any visit with VISCODE at or before m36 (or use days_since_bl <= horizon_days + tolerance_days for the event as well as for observation), and add a fixture participant diagnosed at month 36 whose visit is 20 days late, asserting converted_by_3y is TRUE. In exercise 1, compute the target from the generator's t_convert (mean(t_convert <= 3) among MCI), which is the truth the exercise says is known.

### H-cases-13
File: analysis/report/24-adni.qmd
Line: 1243
Quote: Open; `docker pull` from the registry
Severity: major
Viewpoint: referee
Evidence: inferred
Prior: new
Section: 5.5
Problem: By the chapter's own account the ADNIMERGE package is the data (line 424 to 425 loads adnimerge from it). The chapter installs it into the project library and records it in renv.lock (lines 238 to 247), installs packages 'inside the container' and rebuilds the image (lines 222 to 225), and then publishes 'The built Docker image' openly. If the image build restores renv.lock with the tarball available, the public image contains the DUA-restricted data; if the tarball is absent, the public build fails for every reviewer. Neither case is discussed, and no .dockerignore or separate public image is mentioned. The exact behavior depends on a Dockerfile this chapter does not show, hence 'inferred'.
Why it matters: The chapter's Pitfall at lines 274 to 285 is about restricted rows leaving the enclave without an error. A public image is the largest such leak, and it would be a DUA violation by a student following the deposit table.
Fix: Add to the deposit table: 'Container registry: an image built without ADNIMERGE (install it at run time from the collaborator's own tarball, or keep it in a separate renv profile); private if it must contain the package'. Add a Verification: run requireNamespace('ADNIMERGE') inside the built image and fail the publish step if it returns TRUE. Mention .dockerignore for data/raw.

### H-cases-14
File: analysis/report/24-adni.qmd
Line: 133
Quote: Prior work [@grassi2019novel] has established age, education, APOE4 status, and baseline ADAS13 as reliable predictors.
Severity: major
Viewpoint: referee
Evidence: verified (https://www.frontiersin.org/articles/10.3389/fneur.2019.00756/full, accessed 2026-11-26)
Prior: new
Section: 5.5
Problem: The cited paper does not support the sentence. It does not use APOE4 as a predictor (APOE appears once, describing other studies); its single-feature pooled AUROC is 0.540 (95% CI 0.494 to 0.590) for years of education and 0.564 for age, so neither is a reliable predictor; and it reports an AUROC of 0.88 on held-out data from baseline sociodemographic, clinical, and neuropsychological measures alone. That contradicts the chapter's framing that 'modest means' 0.75 to 0.80 (line 130 to 132) and that the published range is 'far lower' than 0.96 (Check, lines 179 to 180). The paper also cites a cross-validated AUROC of 0.97 with APOE and EEG.
Why it matters: A referee checks the one citation that anchors the case study and finds it misreported. Students calibrating 'a plausible AUC' will treat 0.88 as leakage.
Fix: Rewrite as: 'Prior work on ADNI using only baseline clinical and neuropsychological measures reports held-out AUROCs up to about 0.88 [@grassi2019novel], with cognitive scores (ADAS, RAVLT, FAQ) the strongest single predictors and age and education weak ones.' Change the Check to 'well above the published range for baseline clinical measures (about 0.75 to 0.88)'. Cite a separate source for APOE4 if it stays in the sentence.

### H-cases-15
File: analysis/report/24-adni.qmd
Line: 941
Quote: dropout handled as in @sec-adni-cohort
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: Lines 522 to 524 say 'The SAP pre-specifies which approach is primary', but the SAP table never names the primary dropout method, and the model fitted at line 1034 to 1037 uses the exclusion cohort, which exercise 1 shows inflates three-year risk (35.4 against a target of 31.3 percent in the frozen output). The held-out test set is drawn from the same exclusion cohort, so the calibration slope, intercept, and plot (lines 1071 to 1131) cannot detect the inflation. 'Subgroups: None' (line 940) also sits uneasily beside 25d-ethics.qmd:1022 to 1028, which says overall validation leaves unanswered whether errors are borne equally, and beside TRIPOD+AI's fairness item (line 1231).
Why it matters: The opening promises that the number the family hears will not be quietly wrong. The primary model delivers a quietly high number, and the validation is structurally blind to it.
Fix: In the SAP table, write 'Dropout: primary, discrete-time logistic or Cox model with censoring at last visit; sensitivity, exclusion of unobserved outcomes, noting its upward bias'. If the logistic model on the excluded cohort stays primary for simplicity, add a sentence that its predicted risks overstate three-year risk for the enrolled population and that a holdout from the same cohort cannot show this. Move 'Performance by sex' into the pre-specified column.

### H-cases-16
File: analysis/report/24-adni.qmd
Line: 531
Quote: correct_pct <- round(100 * mean(analytic_cohort$converted_3y))
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.5
Problem: The Pitfall (lines 536 to 546) contrasts the naive 25 percent with 36 percent 'among participants whose outcome was observed', and the object is named correct_pct. Lines 512 to 517 and exercise 1 show the exclusion estimate is itself biased upward (target 31.3 percent), so the callout presents an 11-point understatement when the error against the truth is about 5.5 points.
Why it matters: The variable name and juxtaposition teach that exclusion is the correct answer, which the chapter itself refutes ten lines earlier.
Fix: Rename to excluded_pct and add: '(Exclusion overstates the risk in turn; the Kaplan-Meier estimate in exercise 1 is closer to the truth.)'

### H-cases-17
File: analysis/report/24-adni.qmd
Line: 246
Quote: looks for local sources (see `?renv::paths`, `RENV_PATHS_LOCAL`).
Severity: minor
Viewpoint: student
Evidence: verified (grep -n RENV_PATHS_CELLAR in the installed renv 1.3.1 NEWS.md: renv 0.15.0 renamed local sources to 'the package cellar', controlled by RENV_PATHS_CELLAR; RENV_PATHS_LOCAL 'remains supported for backwards compatibility')
Prior: new
Section: 5.4
Problem: The chapter names the legacy variable and the legacy concept. Current renv documentation and error messages use 'cellar' and RENV_PATHS_CELLAR.
Why it matters: A student searching the renv documentation for 'local sources' will find the cellar documentation under a different name.
Fix: 'They place it in the project's package cellar (renv/cellar, or the path in RENV_PATHS_CELLAR; see ?renv::paths).'

### H-cases-18
File: analysis/report/24-adni.qmd
Line: 520
Quote: Kaplan-Meier estimate for the three-year risk, and a Cox or
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.2
Problem: Kaplan-Meier, Cox and discrete-time models, censoring, elastic net, lambda (line 936), the Youden index (line 939), and the logit transform behind the calibration slope (line 1071) are used without definition; none of the first four is in F-glossary.qmd (grep returns 0 for 'kaplan', 'elastic net', 'youden', 'calibration slope'). The 'You'll need' list (lines 56 to 61) omits survival, gt, and png, which solutions call.
Why it matters: The stated reader has one R course and one undergraduate statistics background; the chapter defers modeling to a companion book but still requires these terms to follow its central argument about dropout.
Fix: Add a five-row definitions box at line 518 (censoring, Kaplan-Meier, Cox, discrete-time model, elastic net) with one sentence each, add glossary entries, and add survival, gt, and png to the package list.

### H-cases-19
File: analysis/report/24-adni.qmd
Line: 1294
Quote: **Habit 12: send structure, not data.**
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: Habit 12 in _habits.md is 'Every model output is a hypothesis until verified'; 'send structure, not data' is its second sentence. Elsewhere in my files the habits are cited by their titles (23:1047 to 1053, 25c:584 to 589).
Why it matters: Numbered habits are the book's spacing device; a retitled habit weakens retrieval.
Fix: '**Habit 12: every model output is a hypothesis until verified.** Send structure, not data: under a DUA ...'

### H-cases-20
File: analysis/report/24-adni.qmd
Line: 922
Quote: The SAP is written before the analytic cohort is opened (@sec-analysis-plan).
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.3
Problem: The chapter presents the SAP (line 919) after it has already built the cohort, produced Table 1 stratified by the outcome (lines 741 to 751), and plotted trajectories (line 786 onward). Read in order, the worked example opens the cohort, inspects outcome-stratified baselines, and then locks the plan.
Why it matters: The order of sections is the order a student will copy, and it contradicts Habit 5.
Fix: Move 'The pre-specified analysis plan' section to directly after 'Working under a data-use agreement', or add one sentence at line 724: 'In the project, the SAP of @sec-adni-sap is tagged before this script runs; the chapter presents it later for exposition only.'

### H-cases-21
File: analysis/report/24-adni.qmd
Line: 222
Quote: `zzcollab` has no modeling profile. Install the modeling packages
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.3
Problem: The instructions for adding glmnet and survival are given only as zzcollab make targets (make snapshot, make docker-build); the verification block at lines 1258 to 1265 is zzcollab-only, with the tool-neutral route deferred to @sec-zzcollab-audit. Disclosure ('in-house') is present at line 212.
Why it matters: A reader without zzcollab cannot complete the scaffolding step from this chapter (decision 5 compliance).
Fix: Lead with renv::install(c('glmnet', 'survival')), renv::snapshot(), and docker build; give the make targets as the zzcollab equivalent.

### H-cases-22
File: analysis/report/25d-ethics.qmd
Line: 378
Quote: the association is consistent with a causal effect but the design cannot establish one
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The row is for an observational design with 'no unmeasured confounding assumed', yet it tells the analyst to retreat to associational language. That is the euphemism the chapter's own 'Causal foundations' section rejects (lines 449 to 459: state the causal question and the assumptions, then report the estimate under them), the learning objective at lines 69 to 71, and the Check at lines 543 to 551. Habit 11 in _habits.md ('say is associated with unless the design licenses causes') has the same tension, which line 455 to 458 tries to reconcile in prose but the table does not reflect.
Why it matters: The causal-language guidance is the chapter's main professional deliverable; two incompatible rules in one chapter leave a student unable to write a target-trial emulation discussion, and a referee would flag it.
Fix: Rewrite the row as: 'Observational, causal question stated, assumptions explicit | Under the stated assumptions (no unmeasured confounding by ..., positivity, correct model), X reduced Y by delta; name the assumptions most likely to fail and how a violation would move the estimate.' Keep the third row for volunteer designs. Align Habit 11 in _habits.md: 'match the verb to the design and its stated assumptions'.

### H-cases-23
File: analysis/report/25d-ethics.qmd
Line: 365
Quote: adjusting for age, sex, smoking, and body-mass index.
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: Body-mass index is plausibly on the causal path from exercise to cancer (exercise lowers adiposity, which affects cancer risk), so adjusting for it estimates something closer to a direct effect and can bias the total effect. The chapter's DAG (lines 482 to 490) omits BMI and sex, the adjustment set the text reads off it (line 465 to 467) names only age and smoking, and the LLM prompt (line 428 to 429) carries the same adjustment set forward unexamined.
Why it matters: The DAG is introduced precisely to show that 'the adjustment set a design needs can be read off the graph'; the worked example then adjusts for a likely mediator without comment, which is the most common adjustment error a referee sees in this literature.
Fix: Add BMI to the DAG as a node on Exercise to BMI to Cancer, and add two sentences: 'Adjusting for BMI blocks part of the effect we want; for the total effect of exercise, leave it out of the adjustment set, or report both and say which question each answers.' Add sex to the DAG or drop it from the example.

### H-cases-24
File: analysis/report/25d-ethics.qmd
Line: 54
Quote: @sec-team-science for the registers of a claim
Severity: major
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.3
Problem: 25d-ethics is in the preface's one-quarter core (week 9, preface.qmd:243), but it names 03-team-science as a prerequisite and depends on it at three points: the 'three registers' that become tbl-ethics-verbs (line 372), the HF-HOME intake's immortal-time trap (lines 501 to 503), and the exercise 2 solution (line 532). 03-team-science is not in the core table (preface.qmd:233 to 244). The aggregation-harm row also points to @sec-apis (line 125), likewise not core.
Why it matters: The prompt asks whether any core chapter depends on a non-core chapter; this one does, and a one-quarter student meets undefined 'registers' and an unexplained intake example.
Fix: Inline a three-line definition of the registers before tbl-ethics-verbs and a two-sentence summary of the intake example (patient readmitted on day 3 counted as unvisited) at line 501, so that the cross-references become optional; or add 03-team-science to the core in place of a lighter chapter.

### H-cases-25
File: analysis/report/25d-ethics.qmd
Line: 377
Quote: Randomized, adequately powered, pre-specified
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: Power is not a condition for causal language. An underpowered randomized trial still licenses a causal interpretation of its estimate; what it lacks is precision. The row also suggests 'X reduced Y by delta' without the interval, which the chapter's overlap section (lines 775 to 777) says is the estimand to report.
Why it matters: It teaches students to conflate identification with precision, and it is the template sentence they will copy.
Fix: 'Randomized, analyzed as pre-specified | X reduced Y by delta (95% CI ...) in the trial population; if the interval is wide, say the trial cannot distinguish ... from ...'.

### H-cases-26
File: analysis/report/25d-ethics.qmd
Line: 946
Quote: Red versus green is illegible to roughly 8% of men
Severity: minor
Viewpoint: referee
Evidence: unverified
Prior: new
Section: 5.5
Problem: The commonly cited figure is about 8 percent of men of Northern European ancestry with some red-green color vision deficiency; prevalence is lower in other populations, and most affected readers have reduced discrimination rather than complete illegibility.
Why it matters: The chapter is about stating to whom an estimate transports; this sentence generalizes a population-specific prevalence.
Fix: 'Red versus green is hard to distinguish for about 1 in 12 men of Northern European ancestry, and fewer in other populations.'

### H-cases-27
File: analysis/report/25d-ethics.qmd
Line: 635
Quote: A language model asked to critique a described figure identifies a truncated baseline reliably.
Severity: minor
Viewpoint: PI
Evidence: inspected
Prior: new
Section: 5.4
Problem: An unsourced, undated capability claim about language models in a chapter that otherwise sources its claims; it will age within a model generation in either direction.
Why it matters: A skeptical PI will discount the chapter's evidence standard if it asserts tool capabilities from anecdote.
Fix: Delete the two sentences, or reframe as a procedure: 'If you ask a model to critique a figure, give it the axis limits and the encoding explicitly, and check its answer by rendering both versions, as above.'

### H-cases-28
File: analysis/report/25c-federal.qmd
Line: 634
Quote: destination = "Controlled access, de-identified release") |>
Severity: blocking
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The deposit manifest, the chapter's 'check that runs before anything leaves the institution' (lines 18 to 19), assigns every raw HF-HOME file to the controlled-access deposit, including demographics.csv, whose header carries mrn, first_name, last_name, dob, zip, and phone (inspected), and crf_export.csv with dob and discharge_date. The stopifnot() at lines 643 to 644 checks identifier columns only for files bound for Zenodo, and the prose at lines 652 to 653 says the participant-level files 'belong under controlled access with the de-identified release'. The manifest therefore approves raw identifier-bearing files for deposit in a repository that accepts only de-identified data. This is the same class of error as Part 6 Tier 1 row '25c:414-419' (PHI deposited in dbGaP and TCIA), recurring in the executable check after the prose was fixed.
Why it matters: A student who adapts the solution to a real trial will list the raw PHI files as the controlled-access deposit and see the assertion pass. Harm if acted on.
Fix: Build the manifest from the de-identified release files produced in @sec-deident-practice, not from raw_data/hfhome, and assert for every row leaving the institution: stopifnot(all(deposit$identifier_columns == '')). Change lines 652 to 653 to 'Their de-identified versions belong under controlled access; the raw files never leave the institution.'

### H-cases-29
File: analysis/report/25c-federal.qmd
Line: 225
Quote: high-risk AI system under Annex III (for example, one used in a clinical decision-support role).
Severity: major
Viewpoint: referee
Evidence: verified (https://artificialintelligenceact.eu/annex/3/ and https://artificialintelligenceact.eu/article/113/, accessed 2026-11-26; a secondary site that reproduces the Regulation, not EUR-Lex)
Prior: new
Section: 5.5
Problem: Annex III's health-related entries are life and health insurance risk pricing and emergency call classification, dispatch, and 'emergency healthcare patient triage systems' (point 5). Clinical decision-support software is ordinarily a medical device under the MDR and is high-risk through Article 6(1) and Annex I, which has a later application date than Annex III. The Article 113 page on the same site displays an amended text with Annex III obligations from 2 December 2027 and Annex I from 2 August 2028; I could not confirm on a primary source whether that amendment has been adopted (route to K-web).
Why it matters: A biostatistician building a clinical prediction pipeline would look up the wrong annex and the wrong compliance date.
Fix: 'particularly for any analysis pipeline that is part of a medical device (high-risk through Article 6(1) and Annex I) or that triages emergency patients (Annex III, point 5)'. State both application dates in the dated box once K-web confirms them on EUR-Lex.

### H-cases-30
File: analysis/report/25c-federal.qmd
Line: 325
Quote: Gene-expression or sequencing data | Usually not, for non-human studies | GEO, SRA | Open
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The row covers all sequencing data but answers only for non-human studies. Human sequence data are genomic data under the NIH Genomic Data Sharing (GDS) Policy and individual-level reads go to controlled access (dbGaP or the protected tier of SRA), not open SRA. The GDS Policy, which is the binding reason dbGaP exists for the genotype row above, is not named anywhere in the book (grep for 'Genomic Data Sharing' and 'GDS policy' returns nothing).
Why it matters: A student with human RNA-seq reads the row as 'GEO, SRA, Open'. Raw human reads are potentially identifying, so this is a disclosure risk if acted on.
Fix: Split the row: 'Gene expression or sequencing, non-human | No | GEO, SRA | Open' and 'Human sequence or genotype data | Yes, potentially identifying | dbGaP (with SRA protected data) under the NIH GDS Policy | Controlled; processed summary data in GEO only if non-identifying'. Add the GDS Policy to tbl-federal-asof.

### H-cases-31
File: analysis/report/25c-federal.qmd
Line: 115
Quote: Clinical trials registered and results reported on ClinicalTrials.gov
Severity: major
Viewpoint: referee
Evidence: unverified
Prior: new
Section: 5.4
Problem: The dated table that the chapter makes its central device is incomplete in ways a pharmaceutical referee would notice. (1) Registration and results reporting appear only as an NIH policy, without the statutory requirement (FDAAA section 801 and its rule at 42 CFR Part 11) that applies to applicable clinical trials whatever the funder; the book never names either (grep). (2) The NSF, multi-agency, and FDA rows have no effective date, and four of seven rows are unverified (lines 115 to 118); the FDA row omits the study-data-standards dates (studies starting after 17 December 2016 for NDAs, BLAs, and ANDAs; a year later for commercial INDs, from memory). (3) The NIH GDS Policy and Certificates of Confidentiality, both of which govern what may be shared, are absent. The blank cells were recorded in docs/voice-pass-concerns.md and persist at HEAD; the missing requirements are new.
Why it matters: A table with a Verified column signals completeness; a student will treat absent rows as not applicable.
Fix: Add rows for FDAAA 801 and 42 CFR Part 11 (applicable clinical trials, any funder), the NIH GDS Policy, and Certificates of Confidentiality (issued automatically to NIH-funded research collecting identifiable sensitive information); fill or delete the blank rows; have K-web verify each date. Add a caption note that 42 CFR Part 11 is unrelated to 21 CFR Part 11 (electronic records), which 19-cdisc discusses.

### H-cases-32
File: analysis/report/25c-federal.qmd
Line: 327
Quote: Code, data dictionary, summary tables | No | GitHub, archived to Zenodo | Open
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: Summary tables derived from participant data can disclose individuals through small cells (the HF-HOME race table in 25d's exercise 5 has groups of 24 and 27 patients split by arm and outcome). The row answers 'No' to PHI without any small-cell or output-disclosure check, although 02c's trusted-research-environment section covers output disclosure control.
Why it matters: Small-cell suppression is standard practice (many data providers set thresholds such as 11), and a student will deposit unchecked tables openly.
Fix: Change the cell to 'No, after a small-cell check (@sec-deident-practice)', and add a row to the deposit manifest exercise that flags any table cell below a stated threshold.

### H-cases-33
File: analysis/report/25c-federal.qmd
Line: 164
Quote: Each entry below was checked against a primary source on the date given.
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.6
Problem: The box then says the EU AI Act status rests on 'secondary sources' that 'disagreed' (lines 219 to 220) and that NOT-OD-23-149 'was not re-verified for this edition' (lines 207 to 208). In the main table, the OSTP row is marked Verified 2026-10-09 while its footnote says 'Checked against secondary sources' (line 126). The caption defines Verified as checked 'against its source'.
Why it matters: The chapter teaches that a Verified column is what makes a policy table trustworthy; using it loosely undermines the device.
Fix: Change line 164 to 'Each entry states how it was checked and when'; mark the OSTP row 'secondary, 2026-10-09' and the two unverified items 'not verified'.

### H-cases-34
File: analysis/report/25c-federal.qmd
Line: 467
Quote: It is also what most CRAN packages use
Severity: minor
Viewpoint: referee
Evidence: verified (https://cran.r-project.org/src/contrib/PACKAGES, accessed 2026-11-26: 25,888 packages; License fields containing 'MIT' 7,520, about 29 percent; containing 'GPL' 16,692, about 64 percent)
Prior: new
Section: 5.5
Problem: GPL-family licenses are the majority on CRAN; MIT is used by under a third of packages.
Why it matters: A false fact in a section whose purpose is to guide a legal choice.
Fix: 'It is one of the two most common licenses on CRAN, after the GPL family, and usethis::use_mit_license() writes it in one call.'

### H-cases-35
File: analysis/report/25c-federal.qmd
Line: 143
Quote: For a project funded by more than one agency, the most restrictive policy applies.
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: There is no single 'most restrictive policy'; each award's terms apply in full, and policies differ on different dimensions (embargo, data scope, plan length, repository), so the project must satisfy every requirement of every funder at once.
Why it matters: A student may pick one policy as governing and miss another funder's distinct requirement.
Fix: 'For a project funded by more than one agency, every funder's terms apply; meet each requirement of each policy, which usually means the strictest version of each element.'

### H-cases-36
File: analysis/report/25c-federal.qmd
Line: 558
Quote: `CITATION.cff` as part of the release checklist, in the same commit that bumps the version tag.
Severity: minor
Viewpoint: student
Evidence: inferred
Prior: new
Section: 5.5
Problem: A version-specific Zenodo DOI is minted only after the GitHub release is published from the tag, so it cannot be written into the tagged commit; line 527 to 528 says the DOI is 'filled in after the Zenodo release exists', which contradicts this Pitfall. The archived snapshot of a release can therefore never contain its own version DOI.
Why it matters: A student following both instructions will either delay the tag or move it after the DOI exists, which breaks the 'tag marks the commit the paper was rendered from' rule (23:1000).
Fix: 'Put the concept DOI (which resolves to the latest version) in CITATION.cff once; cite the version DOI in the paper. Bump version and date-released in the commit that is tagged.'

### H-cases-37
File: analysis/report/part-7.qmd
Line: 4
Quote: It belongs to the second quarter.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.3
Problem: The preface's one-quarter core places three of this part's five chapters (penguins, ethics, communicating) in weeks 9 and 10 of a single quarter (preface.qmd:243 to 244). The sentence is true only of the two-quarter sequence. Line 21 ('If the quiz ... is easy, skip to the next') also sits awkwardly beside 'The case studies are the least skippable chapters'.
Why it matters: A one-quarter instructor or self-studier reading the part page concludes the part is out of scope.
Fix: 'In the two-quarter sequence it belongs to the second quarter; the one-quarter core uses the penguins case study, the ethics chapter, and the communication chapter.' Change line 21 to 'For the ethics, communication, and federal chapters, the opening quiz tells you whether to skip; do not skip the case studies.'

## Notes for the lead

- **Open items that persist at HEAD (recorded in docs/voice-pass-concerns.md, not re-raised):** 23 exercise 1's solution is labeled soln-23-2 and exercise 2's soln-23-1 (23:408, 727); 23:781 'would come back lower' is still unshown; 24:144 ADNIMERGE size; 25c tbl-federal-asof blank cells (folded into H-cases-31); 25d exercise 6 hard-coded axis 20 to 24.5 percent (25d:1048, 1086). Two further label mismatches not in that file: 25d exercise 4's solution chunk is soln-25d-1 (25d:796) and 25c exercise 4's is soln-25c-3 (25c:613).
- **Prior Part 6 items checked and confirmed fixed in current source:** 24:360 two-year threshold (now tolerance-based, but see H-cases-12 for a new boundary defect); 24 vfold_cv(strata=) (now group_vfold_cv, 24:1008 to 1010); 24 ADNIMERGE 'public GitHub' (24:227 to 228 now says not on public GitHub); 24 theme = 'fda' (footnote at 24:834 to 838); 23 iris and eugenics (23:105 to 107); 23 na.omit (now drop_na with named columns); 23 effect language (23:676 to 717); 25d 'three times' (removed; Obermeyer at 25d:930 to 934 has no multiplier); 25c PHI in dbGaP and TCIA in prose and tables (fixed; see H-cases-28 for the executable check); 18-analysis-plan.qmd:1399 to 1400 names BioLINCC or Vivli (fix held in the moved DMSP); zztable1 missing-row correction 5 of plan 13.6 applied at 23:357 to 361 and 24:753 to 760.
- **Freeze-cache reads.** Values quoted in H-cases-02, 03, 15, 16, and the confirmations above were read from the tracked freeze JSON for 23, 24, 25c, and 25d with a python3 reader (no R executed). The cache was committed in 4545265, the same commit as the latest edit to all four sources, so it should match current source; it is evidence of what the last render printed, not a re-execution.
- **Route to K-web (unverified by me):** ICMJE January 2026 update and its 'Section V' numbering (25c:186 to 191); NOT-OD-25-132 dates and its six-application cap, which the chapter omits (25c:196 to 203); FDA January 2025 AI draft guidance status as of November 2026 (25c:169 to 180); EU AI Act Digital Omnibus adoption and the dates in H-cases-29; OSTP zero-embargo reconsideration (25c:126 to 128); NSF's current plan name and length (25c:116; PAPPG may now call it a Data Management and Sharing Plan); actions/checkout current major (23:950); ADNI4 omitted from 24:1393 ('ADNI 1, GO, 2, and 3'); ADNIMERGE2 status (24:233); the Deming epigraph's 'in print by 1978' (24:22 to 23); Slade 2023's 82.8 percent White (25d:900).
- **Aging phrases in my files:** 'as of this writing' (23:359, 24:756, 25c:177, 25c:221); 'As of October 2026' (24:233); 'October 2026' (23:189); 'As of 2026-10-11' box (25c:161); 'in 2026' (25c:127, 218); 'since 2024' (25c:167).
- **Persuasion inventory for A-open (my files):** OkCupid scrape, 25d:3, data ethics and data science, 2016, cited (Zimmer 2016), accurate as described, vivid; Obermeyer health-algorithm bias, 25d:930, health services and machine learning, 2019, cited, accurate, strong data-science bridge; Slade 2023 survey demographics, 25d:899, team science, 2023, cited, not verified by me; the ADNI family vignette (24:3) and the DMSP vignette (25c:3) are hypothetical, vivid but not verifiable cases. 23 has no real-world case; its stakes are pedagogical.
- **Framing (Section 2).** 23 and 25d serve a data-science reader well (penguins, scraping, algorithmic bias); 24 is a prediction study and could be signposted as the data-science bridge in Part 7's introduction. 25c is US-federal and biomedical throughout and offers nothing for an industry data-science engineer beyond licensing and CITATION.cff; a two-sentence bridge ('outside federal funding, the same repository and licensing logic applies to an employer's data governance') would help.
- **Cross-chapter.** Habit 11's wording in _habits.md (owned by J-cross) drives the inconsistency in H-cases-22; 23:717 and 25d:1033 to 1035 state it differently. The companion book cited at 24:110 to 111 (*Statistical Computing in the Age of AI*) is also cited in 00-intro, index, and G-instructor-guide; I did not check that it exists in public form.
- **Not checked:** the Einstein epigraph's provenance (23:24 to 26) beyond its own hedge; TRIPOD+AI's '27-item' count (24:1214); whether real ADNIMERGE month-36 EXAMDATEs straddle 1,095.75 days as often as the generator's (H-cases-12 relies on the generator and fixture arithmetic, which is exact).
