# Raw report F-repro
*2026-11-26 09:28 PST*

## Header
- Agent: F-repro
- Files read in full: analysis/report/part-4.qmd (16 lines), analysis/report/11-quarto.qmd (1302 lines), analysis/report/10b-targets.qmd (1111 lines), analysis/report/06-cloud.qmd (1521 lines), analysis/report/part-5.qmd (18 lines), analysis/report/18-analysis-plan.qmd (1620 lines)
- Files only inspected: REFACTOR-PLAN.md (sections named in the brief, plus Part 13 in full and greps for 06, 10b, 11, 18, zzrctsim); docs/voice-pass-concerns.md (in full); DEEP-REVIEW.md, REVIEW-CHECKLIST.md, STA199-ASSESSMENT.md, docs/review-white-paper.md (grep only); analysis/report/_habits.md; analysis/report/preface.qmd lines 215 to 255; analysis/report/_quarto.yml chapter list; analysis/report/E-lab-software.qmd (zzpower entry); renv.lock (grep); analysis/data/raw_data/hfhome/randomization.csv (first three lines); _freeze/18-analysis-plan and _freeze/06-cloud execute-results (grep of stored chunk output); the tracked PDF _book/Biostatistics-Practicum.pdf (pdftotext, grep)
- Code executed: No code executed
- Web sources opened: 8 (list in findings and notes; all accessed 2026-11-26)

## Chapter summaries

### part-4.qmd
- Verdict: A clear 100-word orientation that tells the student why the part exists. One sentence about chapter dependencies is wrong, and the part page does not warn that 06-cloud reaches forward into Part V.
- Goals: persuasion partly; novice access met; accuracy and currency partly; course and self-study met
- Strengths to keep: one-line purpose per chapter; the skip rule; the explicit link to Parts II and III.

### 11-quarto.qmd
- Verdict: One of the strongest chapters for this reader. It teaches inline computation, and then, through a real executed worked example, shows `freeze: auto` serving stale numbers. The earlier freeze defects (per-chunk claim, wrong default, the impossible exercise) are fixed. Remaining problems are the timeline of its HF-HOME interim report against the SAP chapter, a dated accessibility claim, and leftover numbering and quiz-answer inconsistencies.
- Goals: persuasion met; novice access met; accuracy and currency partly; course and self-study met
- Strengths to keep: the executed stale-render demonstration (quarto-worked-stale) and its Check; the render-debugging worked example that ends with a zero-status render still carrying `?@fig-risk`; the freeze/cache comparison table; the LLM prompt with a concrete failure mode (typed denominator inside an inline expression).

### 10b-targets.qmd
- Verdict: A well-built chapter. The pipeline is executed in a temporary directory, the Tuesday/Wednesday failure is staged and then fixed by `tar_outdated()`, and the hidden-file-dependency Pitfall is demonstrated with real output. The 2026-10 defects (CMD semantics, `tar_option_set(packages =)`, `tar_quarto()`) are fixed. Weaknesses are an overclaim about what an up-to-date pipeline guarantees, a loose genealogy ('successor to Make'), and no bridge to the cluster chapter that follows it.
- Goals: persuasion met; novice access met; accuracy and currency partly; course and self-study met
- Strengths to keep: the staged stale-Table-2 opening and its executed fix; the Check on value-identical upstream rebuilds; the Pitfall exercise with executed proof; the honest treatment of `tar_meta()` as an incomplete audit trail.

### 06-cloud.qmd
- Verdict: Practical and well-sequenced ('name the shortage first'). The job-array RNG streams, the guarded `combine_tasks()`, the budget alert, SSO and roles in place of keys, and the `trap` job script are what an entry-level analyst needs, and the October infrastructure defects are fixed. It has two substantive errors: the simulation-study section misreads its own MCSE output, and the data-governance Check misstates when a HIPAA BAA applies. The decision-22 zzrctsim feature was never written.
- Goals: persuasion met; novice access partly; accuracy and currency partly; course and self-study met
- Strengths to keep: the 169-of-200-files opening and the executed pitfall that reproduces it; per-task L'Ecuyer streams with a rerun check; the dated, computed price table; the 'test the failure path' Verification; the ADEMP and MCSE material (Gap 14) as a base.

### part-5.qmd
- Verdict: Short and accurate about scope and core status. Its one-line summary of chapter 18 promises more for a Git tag than the chapter itself concedes.
- Goals: persuasion met; novice access met; accuracy and currency partly; course and self-study met
- Strengths to keep: the 'rebuildable versus defensible' distinction, which is the best one-sentence motivation in my files.

### 18-analysis-plan.qmd
- Verdict: The Tier 1 defects are fixed. Power and attrition are now computed, the five E9(R1) attributes and five intercurrent-event strategies are stated correctly, the worked SAP labels its conditional odds ratio as non-estimand and estimates the marginal risk difference by standardization, and multiplicity is a fixed-sequence procedure. A pharma referee would still stop on four points: the sensitivity analysis is not anchored to the primary analysis; the chapter's model sentences still present a logistic regression as the full specification; the cluster-trial solution yields unusable cluster counts; and the advice to deposit the SAP at registration on ClinicalTrials.gov does not match the regulation. The HF-HOME timeline (SAP locked 2026-04-23 while randomization began 2024-02-01, and 11-quarto reports by-arm interim outcomes for 2025) also contradicts the chapter's own lesson.
- Goals: persuasion met (the COMPare opening is accurate and vivid); novice access partly; accuracy and currency partly; course and self-study partly (core chapter depends on non-core 02c)
- Strengths to keep: the COMPare opening (verified accurate); the executed forking-paths simulation and its Check; the estimand and strategy tables; the 'patients who got the visit' Pitfall built on real running-study data; the HC3-versus-pretest paragraph; the honest 'Locally, nothing' Check on what a Git tag proves; the DMSP element table with its 'checkable' test.

## Findings

### F-repro-01
File: analysis/report/18-analysis-plan.qmd
Line: 1217
Quote: risk difference is computed over all randomized
Severity: major
Viewpoint: referee
Evidence: verified (ICH E9(R1) Step 4 text, https://database.ich.org/sites/default/files/E9-R1_Step4_Guideline_2019_1203.pdf, accessed 2026-11-26, A.5.2.1: sensitivity analyses 'focused on the same estimand' investigate 'the assumptions that underpin the main estimator'; A.5.2.2: 'altering multiple aspects of the main analysis simultaneously can make it challenging to identify which assumptions ... are responsible'); the SAP text itself inspected
Prior: fix for Finding 25 incomplete
Section: 5.5
Problem: Prior context: Part 6 Tier 1 row '18:520-530, 288-292' and decision 20 rewrote the tipping-point rule as two-dimensional, but did not align it with the primary estimator. The primary analysis (SAP section 8, lines 1162 to 1177; section 11, lines 1194 to 1199) is a covariate-adjusted logistic model standardized by g-computation, with a percentile bootstrap CI, and is valid under MAR given arm and the adjustment covariates. The tipping-point sensitivity analysis (lines 1201 to 1228) instead imputes from each arm's beta posterior with no covariates, computes the unadjusted risk difference, and pools by Rubin's rules. Line 1207 then labels the anchor cell 'delta_U = delta_H = 1 is missing at random, MAR'. That cell is MAR given arm only, which is a different and stronger assumption than the primary analysis makes. Because estimator, assumption, and interval method all differ, the anchor cell need not reproduce the primary result. Lines 1223 to 1226 then promise to 'name every combination whose classification differs from that of the primary analysis'. A difference at delta = (1, 1) would then reflect the change of estimator, not any departure from MAR.
Why it matters: E9(R1) A.5.2 asks that a sensitivity analysis vary the assumptions of the main estimator while targeting the same estimand, and warns against changing several aspects at once. This grid changes the covariate model, the interval method, and the missing-data assumption together. A student copying this SAP will produce a tipping-point grid that does not pass through the primary estimate, and a regulatory reviewer will ask why.
Fix: In section 11, impute the unascertained outcomes from the section 8 outcome model (predicted risk given arm and covariates), multiply by delta on the odds or risk scale, then apply the same standardization to each completed dataset. State: 'At delta_U = delta_H = 1 the procedure reproduces the primary estimate (MAR given arm and covariates), up to Monte Carlo error.' Change the label at line 1207 accordingly. If the unadjusted version is kept for simplicity, say so explicitly and compare classifications with an unadjusted primary, not the adjusted one.

### F-repro-02
File: analysis/report/18-analysis-plan.qmd
Line: 820
Quote: deposit the locked SAP at the trial registry (ClinicalTrials.gov, ANZCTR, ISRCTN) at the time of registration.
Severity: major
Viewpoint: referee
Evidence: verified (https://www.law.cornell.edu/cfr/text/42/11.48, accessed 2026-11-26: paragraph (a)(5), within 'clinical trial results information', requires 'A copy of the protocol and the statistical analysis plan (if not included in the protocol), including all amendments'; NLM Results Database training slides, https://www.nlm.nih.gov/oet/ed/ct/prs_ttt/5_document/Document_Upload_Introduction.pdf, accessed 2026-11-26: 'Full Protocol and Statistical Analysis Plan (SAP) required with results information'). Whether the registration system accepts a voluntary SAP upload before results was not checked.
Prior: new
Section: 5.5
Problem: Under 42 CFR 11.48(a)(5), the protocol and SAP are required on ClinicalTrials.gov as part of results information, after the trial. The registration data elements are the outcome measures, not the SAP. The chapter's own prerequisites answer (lines 1596 to 1599) says this correctly ('submit the SAP to ClinicalTrials.gov with their results'), so the chapter contradicts itself. The argument at lines 864 to 866 ('The registry deposit is stronger still, since ClinicalTrials.gov records a submission date you cannot edit') and the repository comment at line 797 ('rendered version submitted to ClinicalTrials.gov') assume a SAP deposit at registration that the regulation does not require and that is not standard practice. A SAP uploaded with results timestamps nothing about pre-specification. The ANZCTR and ISRCTN mechanics were not checked.
Why it matters: The chapter's central mechanism for making pre-specification credible rests on a registration step that is not part of the required record. A pharma referee will mark the sentence as wrong as written.
Fix: Replace lines 819 to 822 with: 'For trials, the registry entry fixes the primary and secondary outcome measures at registration. On ClinicalTrials.gov the protocol and SAP themselves are uploaded with the results (42 CFR 11.48(a)(5)), so the upload does not date the SAP. To date the SAP before unblinding, deposit it with a time-stamped archive (OSF registration or a Zenodo DOI), or publish it as a SAP article in a journal such as Trials, and cite that record in the registry entry.' Adjust lines 864 to 869 so that the dated archive, not the ClinicalTrials.gov upload, is the external timestamp for the SAP.

### F-repro-03
File: analysis/report/18-analysis-plan.qmd
Line: 443
Quote: One that says 'multivariable logistic regression of 30-day readmission or death on randomized arm
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: fix for Finding 25 incomplete
Section: 5.5
Problem: Prior context: Part 6 Tier 1 '18:520-530' recorded 'conditional OR called marginal'. The fix was made in the worked SAP (lines 1167 to 1177) but not in the teaching examples. The chapter's model of an adequately specific SAP sentence ('Aim for the second', line 448) names a multivariable logistic regression and stops there. It never names the population-level summary or how the arm coefficient becomes it. The model methods paragraph at lines 686 to 690 ('The primary analysis was a multivariable logistic regression ... pre-specified') and the Check at line 744 ('You pre-specified a primary logistic regression') do the same. The chapter's own estimand table (line 240) and worked SAP (lines 1134 to 1136, 1167 to 1177) say the estimand is a marginal risk difference and that the logistic coefficient 'is not the estimand'. Its LLM prompt criterion (line 1286) requires that 'the population-level summary matches the estimator'. The exemplars fail that criterion.
Why it matters: Students copy the short exemplar, not the long SAP. They will learn that naming a model is a full specification, which is the conditional-versus-marginal error the plan recorded as Tier 1.
Fix: Rewrite the exemplar at 443 to 447 to end '... with the marginal risk difference (usual care minus home health) obtained by standardization over all randomized patients, 95% bootstrap CI, two-sided alpha 0.05'. Change the methods sentence at 686 to 'The primary estimate was a covariate-adjusted marginal risk difference, obtained by standardization from a logistic regression on randomized arm ...'. Change line 744 to 'a primary covariate-adjusted analysis'.

### F-repro-04
File: analysis/report/18-analysis-plan.qmd
Line: 632
Quote: ceiling(ceiling(total * deff) / m)
Severity: major
Viewpoint: referee
Evidence: verified (grep of stored chunk output in analysis/report/_freeze/18-analysis-plan/execute-results/html.json: clusters 55, 9, and 4 for small, medium, and large effects; the freeze directory and the .qmd were last changed in the same commit, 9fee260, per git log -1 on each)
Prior: new
Section: 5.5
Problem: Part 6 item '18:711 undefined n_cluster_adj' was fixed. This is a different defect in the rewritten solution. The exercise 2 solution computes the cluster count for both arms together, so its answers are 55 and 9 clusters. Neither can be split 1:1. For the large effect it reports 4 clusters, which is 2 practices per arm. With so few clusters, the design-effect formula, which rests on a normal approximation with many clusters, does not hold. A cluster trial with 2 clusters per arm cannot be analyzed at the nominal level. The prose (lines 644 to 649) warns that recruitment is by cluster but says nothing about the minimum number of clusters or the small-sample correction.
Why it matters: The worked key for a sample-size exercise gives numbers a referee would reject outright. The cumulative exercise 6 (line 1547) then tells the student to reuse this table in a SAP.
Fix: Compute clusters per arm, `clusters_per_arm = ceiling(per_arm * deff / m)`, and report twice that. Add one paragraph: 'With fewer than about 10 to 15 clusters per arm the normal approximation behind the design effect is unreliable. Add a cluster per arm, as Hayes and Moulton recommend, or plan a t-based analysis with cluster-level degrees of freedom. The large-effect row (2 per arm) is not a feasible cluster trial.' Cite the source for the rule of thumb (the citation was not checked by this reviewer).

### F-repro-05
File: analysis/report/18-analysis-plan.qmd
Line: 807
Quote: SAP locked at data access 2026-04-23
Severity: major
Viewpoint: referee
Evidence: inspected (randomization.csv first row dated 2024-02-01; SAP version line 1099 'locked 2026-04-23')
Prior: new
Section: 5.5
Problem: The chapter uses one tag for two events. Line 804 says 'Tag the moment of data lock'. Figure 'fig-sap-timeline' (lines 765 to 789) places the tag before 'Data lock and unblinding'. Rules of thumb item 1 (line 1529) says to tag 'before data access'. The tag message records 'locked at data access'. The worked SAP is dated 2026-04-23, more than two years after the running study's first randomization (2024-02-01). SAP section 3 (line 1140) calls HF-HOME open-label, so 'unblinding' (lines 784, 817 to 819) has no clear meaning, and by-arm outcome data accrue during the trial. The tag name also varies: `sap-v1.0` in the figure and the Check (lines 783, 851), `sap-v1.0-locked` in the code, the LLM prompt, and the cheat sheet (lines 718, 807, 1567).
Why it matters: The chapter's thesis is that a dated plan precedes the data. The running study shows a plan finalized long after enrollment, in an open-label trial, and the student cannot tell which event the tag is supposed to date.
Fix: Separate the two events. Tag `sap-v1.0` when the SAP is finalized, before first randomization, or at the latest before any comparative outcome data are seen, and date the worked SAP accordingly (for example 2024-01). Tag `data-lock` at database lock (2026-04-23). Add two sentences on open-label trials: the SAP must be final before anyone involved in the analysis sees outcome data by arm, and interim by-arm summaries go only to an independent data monitoring committee. Use one tag name throughout.

### F-repro-06
File: analysis/report/11-quarto.qmd
Line: 520
Quote: The interim extract holds the patients randomized by the end of March 2025.
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The worked example has the analyst render 'HF-HOME: 30-day outcomes by arm' (line 482) from an interim extract through March 2025, reporting the event risk in each arm (lines 493 to 496). The debugging example (lines 1022 to 1039) repeats this with 'Observed 30-day risk by arm'. In the running study's own timeline (18-analysis-plan.qmd lines 807 and 1099), the SAP is locked on 2026-04-23, a year after this interim, in an open-label trial. The book's investigator-side analyst is therefore looking at comparative outcome data before the plan is fixed, which is the situation chapter 18 says turns every later choice into a researcher degree of freedom.
Why it matters: A PI or referee who reads both chapters will see the running study break its own pre-specification rule. A student will learn that by-arm interim tables are routine.
Fix: Either make the interim report pooled (overall event risk and ascertainment, no arm split) and say why in one sentence ('by-arm interim results go only to the data monitoring committee, @sec-analysis-plan'), or move the interim date after the database lock fixed in F-repro-05. The freeze lesson works the same with a pooled number.

### F-repro-07
File: analysis/report/18-analysis-plan.qmd
Line: 54
Quote: @sec-deident-practice for the de-identified release a data-sharing
Severity: major
Viewpoint: student
Evidence: inspected (preface.qmd lines 233 to 249 list 02c, `@sec-deident-practice`, as outside the core)
Prior: new
Section: 5.3
Problem: Chapter 18 is a core chapter (week 8 of the preface's one-quarter path), but its prerequisites name the non-core 02c chapter. Its DMSP Verification (lines 1431 to 1432 and 1461 to 1462) depends on `@sec-deident-worked`, the 02c worked example. The Pitfall at line 332 also sends the reader to the non-core `@sec-team-science` for the immortal-time trap. A one-quarter student meets the DMSP release logic without the chapter that builds the release.
Why it matters: The prompt asks whether any core chapter depends on a non-core chapter. This one does, and on a compliance topic where a missing prerequisite causes real errors.
Fix: Either add 02c to the core (and drop or demote another chapter), or change line 54 to cite only `@sec-deident` (02b, core). Rewrite the Verification so that it needs only the Safe Harbor identifier list from 02b, with 02c named as optional further reading. Define immortal time in one sentence at line 332 instead of relying on the 03 reference.

### F-repro-08
File: analysis/report/18-analysis-plan.qmd
Line: 516
Quote: The in-house `zzpower` package is one further option.
Severity: minor
Viewpoint: PI
Evidence: inspected (REFACTOR-PLAN.md 13.6: zzpower verdict 'MENTION', and the rule that a tool failing the tested-and-trusted bar 'gets at most a sentence'; renv.lock records zzpower from GitHub)
Prior: new
Section: 5.2
Problem: The community tool is taught first and the GitHub and review status is disclosed, so decision 5 is met in form. However, zzpower appears in two executed chunks (lines 522 to 532, 593 to 608) and a paragraph describing its return structure (lines 585 to 591), which goes beyond the 13.6 verdict for a package whose tests 'exercise pwr, not zzpower'. 'In-house' does not tell the reader that the book's authors wrote it. Disclosure at the point of use is the settled requirement. A reader without zzpower gets an error in the exercise 2 solution chunk.
Why it matters: The skeptical PI reads two executed calls to the author's own package in the core SAP chapter as promotion. A self-study reader who copies the solution hits a missing-package error.
Fix: Cut the `sap-power-calc` chunk and the `soln-18-1-zzpower` chunk and paragraph. Keep one sentence: 'zzpower, a GitHub-only package written by this book's authors, offers a Shiny interface to the same calculations; it has not been externally reviewed, and its answers should be cross-checked against `stats` (Appendix E).' Alternatively, wrap both chunks in `eval: !expr requireNamespace('zzpower', quietly = TRUE)`, as 10b does for `targets`, and add the authorship clause.

### F-repro-09
File: analysis/report/06-cloud.qmd
Line: 671
Quote: consistent with an unbiased estimator at this precision.
Severity: blocking
Viewpoint: referee
Evidence: verified (pdftotext of the tracked analysis/report/_book/Biostatistics-Practicum.pdf, extracted lines 33663 to 33664: 'the estimated bias is 0.0066 (Monte Carlo standard error 0.0024), consistent with an unbiased estimator at this precision'; the same values in analysis/report/_freeze/06-cloud/execute-results/html.json, whose last commit, 9fee260, is also the last commit of 06-cloud.qmd)
Prior: new
Section: 5.5
Problem: The stored output reports an estimated bias of 0.0066 with an MCSE of 0.0024, which is about 2.75 MCSEs from zero. The fixed prose says this is 'consistent with an unbiased estimator'. Six lines later (lines 676 to 678) the chapter states the rule 'A value several MCSEs away from 0.95 would be evidence of a real problem with the method, not simulation noise'. Applied to bias, that rule would flag the difference of two sample proportions, which is exactly unbiased. The chapter's interpretation contradicts its own output, and the rule it teaches would misfire on this very example. The verdict is typed prose over computed numbers (Habit 10 in spirit).
Why it matters: This is the only worked MCSE interpretation in the book. A student will learn to read a 2.75-MCSE deviation as noise in one place and as a defect in another, with no principle to reconcile them.
Fix: Compute the ratio inline (`bias_hat / mcse_bias`) and write the interpretation conditionally. Better, use the result: 'The estimate is 2.7 MCSEs from zero, yet this estimator is exactly unbiased (E[p1_hat - p2_hat] = p1 - p2). With several performance measures per scenario, and several scenarios, deviations of this size arise by chance. Judge a method against MCSEs with that multiplicity in mind, and confirm a suspected bias with a fresh seed and more replicates before calling it real.' Revise the 'several MCSEs' rule at 676 to match.

### F-repro-10
File: analysis/report/06-cloud.qmd
Line: 1087
Quote: re-identification risk is why the DUA and the BAA exist at all.
Severity: blocking
Viewpoint: referee
Evidence: verified for the premise (https://www.law.cornell.edu/cfr/text/45/164.514, accessed 2026-11-26, paragraph (a): information that meets the standard 'is not individually identifiable health information', so it is not PHI). That the BAA requirement attaches only to PHI is the reviewer's reading of the business-associate definition in 45 CFR 160.103, which was not opened (unverified). The HHS cloud-computing guidance page returned HTTP 403.
Prior: new
Section: 5.5
Problem: The Check asks about data 'de-identified under Safe Harbor' (line 1065). Its second reason (lines 1078 to 1083) says HIPAA requires a Business Associate Agreement for a cloud provider handling PHI. That is true, but Safe Harbor de-identified data are not PHI, so the BAA requirement does not apply to the scenario posed. The third reason then attributes the BAA to residual re-identification risk. A BAA governs a covered entity's or business associate's disclosure of PHI to a vendor. It has nothing to do with de-identified data. The correct answer is that the DUA, the IRB protocol, and institutional policy may still forbid the cloud, and that HIPAA applies only if the data are in fact still PHI (for example, if dates or a re-identification code remain).
Why it matters: A student, or a compliance officer reading over the student's shoulder, will take away a wrong account of when a BAA is needed. That account would either block legitimate work or, inverted, suggest that a BAA covers de-identified data handling.
Fix: Replace the second and third paragraphs with: 'The second is regulatory, and it turns on whether the data are still PHI. Data de-identified under Safe Harbor are not PHI, and HIPAA's Business Associate Agreement requirement does not apply to them. If any identifier remains (a full date, a ZIP code, a code derived from the MRN), the data are PHI, and a cloud provider can hold them only under a BAA that covers your institution's account. The third is residual risk: de-identified is not anonymous, which is one reason DUAs restrict where data go even after de-identification.' Have the compliance second reader (house rule 14) confirm.

### F-repro-11
File: analysis/report/06-cloud.qmd
Line: 625
Quote: The loop below is deliberately plain. It uses base R and no package beyond what every R installation ships.
Severity: minor
Viewpoint: PI
Evidence: verified (grep -rl -i zzrctsim over the repository, --include='*.qmd' '*.md' '*.R' '*.yml' '*.py': only REFACTOR-PLAN.md and docs/review-1/raw/BRIEF.md; git log -S zzrctsim: only e584ec8 and e77336d, both plan commits)
Prior: new
Section: 5.3
Problem: Prior context: new (decision 22 recorded but not implemented). Special duty. Decision 22 (REFACTOR-PLAN.md line 2768) and 13.6 (lines 3166, 3223 to 3228) call for the Gap 14 section to present a hand-written ADEMP loop first, report MCSE with a helper, cross-check against `rsimsum`, and then show zzrctsim as a tested alternative. The section exists (lines 539 to 746) with the hand loop and MCSE formulas, but zzrctsim appears nowhere in the book source. `rsimsum`, the community tool the plan names as the comparator, is also never mentioned, so the section has no community tool for the 'community tool first' rule to apply to. The plan's own precondition, the rsimsum cross-check of zzrctsim's MCSE formulas, is not recorded as done. The plan still lists the feature as decided.
Why it matters: The book has not breached decision 5. Rather, the plan and the book disagree on a recorded decision, and a self-study reader is not pointed to the standard package for simulation-study summaries.
Fix: Add two sentences after line 692: 'For more than a few measures, `rsimsum` [cite] computes these performance measures and their MCSEs from a long-format results table, and `simhelpers` is an alternative.' Then either implement the zzrctsim paragraph (150 to 300 words, after rsimsum, with authorship disclosed and the agreement shown as computed output) once the cross-check is done, or record in REFACTOR-PLAN.md that decision 22's zzrctsim half is withdrawn or deferred.

### F-repro-12
File: analysis/report/06-cloud.qmd
Line: 574
Quote: estimand is the test's rejection probability
Severity: minor
Viewpoint: referee
Evidence: unverified (from the reviewer's knowledge of Morris, White, and Crowther 2019; the paper was not reopened)
Prior: new
Section: 5.5
Problem: The ADEMP sketch makes the rejection probability the estimand and the empirical rejection rate the performance measure, which conflates E and P. Morris et al. name the E element 'estimands and other targets'. For a study of a test, the target is the null hypothesis, or the risk difference the test concerns, and power is the performance measure. The definition at line 558 gives only 'Estimands'.
Why it matters: ADEMP's value is keeping estimand and performance measure distinct, and this is the book's only worked ADEMP sketch.
Fix: Line 558: '**E**stimands and other targets'. Lines 573 to 576: 'The target is the null hypothesis of no difference in 30-day risk (the estimand behind it is the risk difference, 0.05 under the alternative); the method is `prop.test()`; the performance measure is power, estimated by the empirical rejection rate with its MCSE.'

### F-repro-13
File: analysis/report/06-cloud.qmd
Line: 585
Quote: coverage, from a finite number of replicates,
Severity: minor
Viewpoint: student
Evidence: verified (pdftotext of analysis/report/_book/Biostatistics-Practicum.pdf, line 33555 of the extracted text: 'erage, from a finite number of replicates, r‘nsim’‘. Like any estimate from')
Prior: new
Section: 5.6
Problem: Prior context: new (listed open in docs/voice-pass-concerns.md, section 2; still present). The inline markup that follows this phrase is malformed, and the published PDF prints a stray 'r', 'nsim' in curly quotes, and a stray backtick at the point where the symbol n_sim is first defined.
Why it matters: The symbol is used in every MCSE formula that follows. A novice cannot tell what was meant.
Fix: Replace the malformed span with '$n_{\text{sim}}$'.

### F-repro-14
File: analysis/report/06-cloud.qmd
Line: 1026
Quote: my-analysis-image:v1.0
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.2
Problem: The launch walkthrough installs Docker, clones the repository, and runs `my-analysis-image:v1.0`, but never builds or pulls that image. A fresh instance does not have it, so `docker run` fails with an image-not-found or pull-access error. The worked example (lines 1361 to 1364) hides the same step inside an unshown `bootstrap.sh`, which is the script most likely to fail.
Why it matters: A student following the steps exactly hits an error at the last command, and the chapter gives no recovery path.
Fix: Insert `docker build -t my-analysis-image:v1.0 .` after `cd project`, or `docker pull ghcr.io/you/analysis:v1.0` to match the cluster example at line 298. Show `bootstrap.sh` in full (about 15 lines, with `set -euo pipefail` and the `trap`), since it is the part of the worked example that carries the chapter's lessons.

### F-repro-15
File: analysis/report/06-cloud.qmd
Line: 722
Quote: Using `sim_one_trial()` above, increase `n_sim` to 10,000
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: Prior context: new for 06; for 11 and 10b, listed open in docs/voice-pass-concerns.md section 5 and still present. Exercise numbering is broken in three of my files. In 06 the simulation-study exercise is numbered 1 (line 722), after exercises 1 to 3 (lines 208, 487, 492), so there are two exercise 1s. In 11-quarto.qmd exercise 10 (line 856) precedes exercise 6 (line 954). In 10b-targets.qmd the cumulative exercises 7 and 8 (lines 1053, 1059) reuse the numbers of exercises 7 (line 909) and 8 (line 1021).
Why it matters: Instructors assign by number, and the PDF answers filter and the Instructor Guide refer to exercise numbers.
Fix: Renumber sequentially: 06 line 722 becomes 4 and later exercises shift; 11 line 856 becomes 6 and later ones shift; 10b lines 1053 and 1059 become 9 and 10. Add a pre-render check that exercise numbers in each chapter increase strictly.

### F-repro-16
File: analysis/report/06-cloud.qmd
Line: 3
Quote: A doctoral student submitted a simulation study to the university
Severity: minor
Viewpoint: PI
Evidence: inspected
Prior: new
Section: 5.1
Problem: The opening is written as a reported incident ('A doctoral student ... By morning ... 169 files'), with specific counts but no source. The 10b and 11 openings are clearly hypothetical scenarios ('Suppose', 'You re-ran'). This one reads as fact.
Why it matters: A skeptical PI who asks 'whose student?' finds nothing. Unsourced specifics weaken the book's otherwise careful evidence discipline.
Fix: Mark it as a composite in one clause ('A composite of cases the authors have seen: a doctoral student ...'), or recast it in the second person, as 10b does.

### F-repro-17
File: analysis/report/11-quarto.qmd
Line: 820
Quote: LaTeX-based PDF (the engine `quarto render --to pdf` uses by default) does not do that without extra configuration.
Severity: minor
Viewpoint: referee
Evidence: verified (https://opensource.posit.co/blog/2026-03-05_pdf-accessibility-and-standards/, accessed 2026-11-26: 'This feature is new in the upcoming Quarto 1.9 release'; 'Currently LaTeX supports the newer UA-2 standard, and Typst supports the older UA-1 standard'). Whether Quarto 1.9 has since been released was not checked.
Prior: new
Section: 5.4
Problem: The accessibility section treats tagged PDF as out of reach in Quarto's LaTeX pipeline and never names the option that produces it. As of March 2026, Quarto 1.9 adds `pdf-standard` (for example `ua-2` under LaTeX, `ua-1` under Typst), with veraPDF validation. The chapter also never mentions Typst as a PDF format (grep of 11-quarto.qmd for 'typst' returns nothing).
Why it matters: The accessibility advice ('prefer HTML') stays sound, but a student who must deliver an accessible PDF to a journal or regulator is not told the one line that does it. The section will read as dated.
Fix: After line 822, add: 'Since Quarto 1.9, `pdf-standard: ua-2` under `format: pdf` asks LaTeX for a tagged PDF/UA-2 file and validates it with veraPDF; under `format: typst`, `ua-1` is available. Check the current Quarto PDF documentation for support status.' Put the version in the dated tooling appendix (house rule 9).

### F-repro-18
File: analysis/report/11-quarto.qmd
Line: 1295
Quote: Commit `_freeze/` to Git so collaborators benefit from it.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: Prior context: new (listed open in docs/voice-pass-concerns.md section 4; still present). The quiz answer gives an unqualified instruction. The body (line 376, 'Commonly'; lines 386 to 393 on merge conflicts and unseeded chunks) and the worked example show that committed freeze output can be stale.
Why it matters: A student who reads only the answer commits `_freeze/` and inherits the very staleness the chapter teaches against.
Fix: 'Committing `_freeze/` lets collaborators and CI reuse results, at the cost of merge conflicts and of serving stale results after a data change; render the affected document after any data update.'

### F-repro-19
File: analysis/report/10b-targets.qmd
Line: 1094
Quote: and it guarantees that nothing stale survives.
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The quiz answer, and the body at lines 130 to 132 ('When `targets` reports that a target is up to date, the target reflects the current code and data'), make an unconditional guarantee. The chapter's own Pitfall (lines 518 to 528) and executed exercise 3 show the opposite for files read inside functions, globals, and options. Line 539 adds the environment. Answer 3 (lines 1108 to 1111) states the qualification, so the chapter contradicts itself within the same answer key.
Why it matters: 'Guarantee' is the word a student will repeat to a PI, and the Pitfall shows it is false under a common coding habit.
Fix: Line 1094: 'and, for every dependency it can see, nothing stale survives.' Lines 130 to 132: '... the target reflects the current code and data that `targets` tracks: functions, other targets, and files declared with `format = "file"`.'

### F-repro-20
File: analysis/report/10b-targets.qmd
Line: 128
Quote: It is the R successor to GNU Make, designed around R objects rather than files.
Severity: minor
Viewpoint: referee
Evidence: unverified (reviewer knowledge that the targets manual describes the package as a Make-like pipeline tool and the successor to drake; the manual was not reopened)
Prior: new
Section: 5.5
Problem: 'Successor' implies lineage. `targets` is Make-like and is the successor to the `drake` package, not to Make.
Why it matters: It is a small inaccuracy, but the chapter later compares Make and targets in detail (lines 934 to 948), and the genealogy should be right.
Fix: 'It is a Make-like pipeline tool for R, the successor to the `drake` package, designed around R objects rather than files.'

### F-repro-21
File: analysis/report/10b-targets.qmd
Line: 955
Quote: It needs far less hand-written batch-script boilerplate than @sec-cloud shows for a bare job array.
Severity: minor
Viewpoint: student
Evidence: unverified (existence and current API of `crew` and `crew.cluster` for SLURM dispatch from `targets` not checked on the web)
Prior: new
Section: 5.3
Problem: The chapter credits Snakemake with scheduler integration but never says that `targets` itself can run targets in parallel on local workers or SLURM through `crew` (`tar_option_set(controller = ...)`). The next chapter, 06-cloud, builds a hand-written job array and never mentions `targets`. The two adjacent Part IV chapters therefore teach two disconnected ways to run a simulation, and the part page (part-4.qmd line 10) presents them as a sequence.
Why it matters: A student who has just learned `targets` will rewrite the job array by hand, losing the staleness tracking the previous chapter argued for.
Fix: Add a short paragraph to 10b after line 960: 'Within `targets`, `tar_option_set(controller = crew::crew_controller_local(workers = 4))` runs independent targets in parallel; the `crew.cluster` package dispatches them to SLURM.' Add one sentence to 06 at line 482: 'If the simulation already lives in a `targets` pipeline, a `crew` controller replaces the hand-written array (@sec-targets).' Verify the current API before printing.

### F-repro-22
File: analysis/report/part-4.qmd
Line: 16
Quote: The last two chapters depend on the first but not on each other.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.3
Problem: 06-cloud does not depend on 11-quarto. Its prerequisites (06-cloud.qmd lines 53 to 55) are the shell and Docker chapters. It does depend forward on Part V: its simulation is defined by the HF-HOME SAP (06-cloud.qmd line 356, `@sec-analysis-plan-worked`), and cumulative exercise 7 (line 1437) uses `@sec-analysis-plan`. Chapter 18 in turn points back to 06's simulation section (18-analysis-plan.qmd line 667).
Why it matters: A self-study reader planning a path, or an instructor dropping 06, gets the dependency wrong in both directions.
Fix: 'The targets chapter builds on the Quarto chapter. The cloud chapter stands on its own (it needs the shell and Docker) and uses the HF-HOME design from @sec-analysis-plan, which a reader can take on trust or read first.'

### F-repro-23
File: analysis/report/part-5.qmd
Line: 12
Quote: a Git tag to show that the plan preceded the data.
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The part page promises what chapter 18's own Check denies. 18-analysis-plan.qmd lines 856 to 860 say a local tag proves 'what, not when', and that timing comes from a pushed tag and an external, dated record.
Why it matters: A referee reads the part page first, and the overclaim undercuts the chapter's careful position.
Fix: '... and pushes a Git tag, with an external dated record, so that a reader can check that the plan preceded the data.'

### F-repro-24
File: analysis/report/18-analysis-plan.qmd
Line: 124
Quote: together inflate the false-positive rate from 5% to about 60%.
Severity: minor
Viewpoint: student
Evidence: verified (grep of stored output in analysis/report/_freeze/18-analysis-plan/execute-results/html.json: false_positive 0.042 at 0 choices, 0.241 at 4 choices; freeze directory and .qmd last changed together in 9fee260)
Prior: new
Section: 5.6
Problem: The chapter cites Simmons et al.'s 60% for four degrees of freedom and then runs its own four-choice simulation, which gives 4% rising to 24%. The text never reconciles the two. Simmons et al. included optional stopping and different forks, which this simulation does not.
Why it matters: A careful student sees 60% and 24% for 'four choices' and concludes that one figure is wrong.
Fix: After the inline result at lines 201 to 204, add: 'Simmons et al. reach about 60% because their four choices include optional stopping (adding participants after peeking) and dropping a condition, which inflate the rate more than the milder forks simulated here. The size of the inflation depends on the forks; its direction does not.'

### F-repro-25
File: analysis/report/18-analysis-plan.qmd
Line: 391
Quote: downloadable SAP skeleton with these sections will accompany the book.
Severity: minor
Viewpoint: student
Evidence: inspected (G-instructor-guide.qmd line 929: 'SAP skeleton is planned')
Prior: new
Section: 5.4
Problem: The chapter promises a resource that does not exist, in future tense, in reader-facing prose.
Why it matters: Self-study readers look for it, and the promise ages badly.
Fix: Delete the sentence, or publish the skeleton (a .qmd with the 13 section headings of tbl-sap-sections and the Gamble item numbers as comments) in the companion repository and link it.

### F-repro-26
File: analysis/report/18-analysis-plan.qmd
Line: 1303
Quote: application, two years before the first dataset exists
Severity: minor
Viewpoint: PI
Evidence: inspected
Prior: new
Section: 5.5
Problem: Prior context: new (listed open in docs/voice-pass-concerns.md section 4; still present). The sentence reads as a general NIH rule, but it fits only one project timeline. Some awards generate data within months.
Why it matters: A PI will spot the overgeneralization in a section about precise, checkable statements.
Fix: '... is due with the grant application, often long before the first dataset exists (for HF-HOME, two years) ...'.

### F-repro-27
File: analysis/report/18-analysis-plan.qmd
Line: 207
Quote: It is the only instrument that distinguishes the two situations
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: Prior context: new (listed open in docs/voice-pass-concerns.md section 4; still present). The 'two situations' have no antecedent in the paragraph or the simulation above it.
Why it matters: The sentence states the chapter's thesis, and a novice cannot parse it.
Fix: 'It is the only instrument that distinguishes, after the fact, an analysis chosen before the data were seen from one chosen because of them.'

## Notes for the lead

- **Method.** No book code was executed and nothing was rendered. Read-only commands only: grep, sed, head, wc, git log, and pdftotext on the tracked PDF and on downloaded source PDFs, with output written to the session scratchpad. Every Quote field was checked by a small Python script (run with `python3 -I`, scratchpad only) against the cited file within plus or minus three lines of the cited line. All 27 matched and all are 25 words or fewer. Web sources opened (accessed 2026-11-26): Europe PMC record for doi 10.1186/s13063-019-3173-2; PMC6374909; Gamble et al. 2017 PDF (White Rose eprints); 42 CFR 11.48 and 45 CFR 164.514 (law.cornell.edu); the ICH E9(R1) Step 4 PDF (database.ich.org); the NLM document-upload training PDF; the Posit/Quarto PDF accessibility post of 2026-03-05.
- **E9(R1) correctness of chapter 18 (special duty), verified against the Step 4 text.** The intercurrent-event definition quoted at lines 247 to 250 matches the glossary verbatim. The terminal-event limitation of the treatment-policy strategy (lines 267 to 268, 362 to 363) matches A.3.2. The five strategies and the five attributes (treatment, population, variable, intercurrent events, population-level summary; A.3.3) are correctly named, and the table's section numbers (A.3 estimands, A.5.2 sensitivity) are correct. The substantive E9(R1) problem is the sensitivity analysis alignment (F-repro-01). Strategy illustrations and the per-protocol Check (lines 368 to 382) are sound.

- **zzrctsim (special duty).** It is absent from all book source and partials. The repository has it only in REFACTOR-PLAN.md and the brief, and `git log -S zzrctsim` finds only the two plan commits (e584ec8, e77336d). The Gap 14 section itself was implemented in 06-cloud.qmd (ADEMP, MCSE formulas, hand loop, lines 539 to 746) without zzrctsim and without `rsimsum`. Decision 22 is therefore half-implemented (zzlongplot status is J-cross's to confirm). See F-repro-11.
- **Prior Tier 1 and Part 6 items for my files, current status (inspected).** 18: power (1,094 evaluable, 1,216 randomized per arm, power at 750 = 0.64 in stored output), attrition applied (71 enrolled from 64), the conditional OR labeled and standardization specified, five estimand attributes, fixed-sequence multiplicity, HC3 in place of a pretest, `n_cluster_adj` removed: all fixed. 11: `freeze` scope and default correct; exercise 4 rewritten; no literal `&#96;` in the PDF (pdftotext count 0). 10b: CMD semantics, `tar_option_set(packages =)`, `tar_quarto()` present. 06: `pip install awscli` warned against, SSM AMI path, shebang first with `trap`, t3.medium caveat, SSO and instance roles. None reopened.
- **Verified accurate.** 18's COMPare figures (67 trials, 58 with discrepancies, mean 5.4 added outcomes, 23 of 58 letters published, so 'most ... went unpublished' holds) against the Europe PMC abstract of doi 10.1186/s13063-019-3173-2. The Gamble et al. item numbers in tbl-sap-sections (7, 8, 9 to 15, 16 to 18, 20, 22, 26, 27, 28) match the checklist in the JAMA 2017 PDF. The checklist has 55 items, consistent with the search-result summary of the paper.
- **Cross-chapter, for E-data2 and I-close.** 18's SAP section 11 says the tipping point is done 'as 17 demonstrates'. If F-repro-01 is accepted, check that 17's demonstration and 25b's memo use the same estimator as the primary analysis. 18's estimand table and 10b exercise 4 both use the 'usual care minus home health' sign convention; 25b should match.
- **Cross-chapter, for J-cross.** The core path puts 10-zzcollab (week 4, compendium with a Quarto paper) four weeks before 11-quarto (week 8). I did not read 10 to confirm how much Quarto it assumes. 14b-functions appears in neither the core list nor the 'outside the core' list in preface.qmd lines 233 to 249 (inspected).
- **HF-HOME timeline (F-repro-05, F-repro-06).** The fix touches 18, 11, and probably 25b and the HF-HOME README (SAP date). Whoever reconciles should pick one SAP-finalization date before first randomization (2024-02-01) and one data-lock date.
- **Not checked.** Whether Quarto 1.9 is released as of 2026-11-26. Whether `whirl` is on CRAN (10b line 844 says both logrx and whirl are). AWS prices (06 table, checked 2026-10-10 per the source) and current free-tier eligible types. The `crew.cluster` API. ANZCTR and ISRCTN SAP-upload mechanics. Any NIH DMS Plan format changes taking effect in 2026 (18 lines 1326 to 1335). I suggest K-web confirm the last item.
- **Agent safety and LLM prompts in my files** are consistent with the governance rule ('structure, not data'). The 06 prompt explicitly forbids keys and resource creation. No findings there.
