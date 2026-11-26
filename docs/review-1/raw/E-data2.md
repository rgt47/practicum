# Raw report E-data2
*2026-11-26 09:28 PST*

## Header
- Agent: E-data2
- Files read in full: 15-joins.qmd (860 lines), 15b-databases.qmd (1043 lines), 16-graphics.qmd (1191 lines), 17-missing.qmd (1424 lines), 02c-deident-practice.qmd (1068 lines)
- Files only inspected: REFACTOR-PLAN.md (sections named in BRIEF, Finding 25, Part 13.6), docs/voice-pass-concerns.md (lines 80 to 320), R/hfhome.R (lines 95 to 294, generator), 18-analysis-plan.qmd (lines 1180 to 1224, SAP section 11), preface.qmd (lines 215 to 258, core path), 13-wrangling.qmd (grep), _habits.md (grep), _freeze/16-graphics/execute-results/html.json (grep for printed values), installed ggplot2 4.0.3 NEWS.md, installed dplyr two-table vignette
- Code executed: No code executed (read-only grep of frozen output and installed package documentation only)
- Web sources opened: 4 (r4ds.hadley.nz; resources.equator-network.org CONSORT checklist; w3.org/TR/WCAG22; one web search on CONSORT 2025 item numbers), all accessed 2026-11-26

## Chapter summaries

### 15-joins.qmd
- Verdict: A focused, well-built chapter whose central device (predict the row count, declare `relationship =` and `unmatched =`, run the anti-join both ways) is correct and well drilled. One Pitfall states dplyr's warning rule wrongly for the chapter's own visits table, and the chapter depends on the non-core types chapter.
- Goals: persuasion partly; novice access met; accuracy and currency partly; course and self-study partly
- Strengths to keep: the opening two-failure framing; the join checklist table (lines 728 to 740); the Check at 518 to 543 showing a matching row count proves nothing; the worked example now passes its own assertion (Part 6 item 15:483-520 is fixed); the agentic LLM prompt with diff-search check (742 to 773)

### 15b-databases.qmd
- Verdict: Strong professional content (parameterized queries, credentials, the dated extract with checksum, `collect()` as a boundary) that a data science reader will value. The centerpiece 'two errors that nearly cancel' argument is arithmetically wrong, and the first SQL is a large step for a reader with no SQL.
- Goals: persuasion met; novice access partly; accuracy and currency partly; course and self-study met
- Strengths to keep: the injection demonstration (640 to 660) with real output; `NULL` denominator Pitfall (244 to 253); the extract provenance pattern (827 to 910); the security Check on private repositories (199 to 212)

### 16-graphics.qmd
- Verdict: The best-motivated data chapter: the bar-versus-points opening, the scale-versus-coord Pitfall, attrition under a mean line, and the `layer_data()` check are exactly the judgment layer the book promises. The accessibility section, added in Phase K, makes three numeric contrast claims, all three wrong, two of them contradicted by the chapter's own printed output.
- Goals: persuasion met; novice access partly; accuracy and currency not met (accessibility section); course and self-study met
- Strengths to keep: the opening and Before/After figure; Layer 3 'who is still being measured' (395 to 424); Exercise 2 (`layer_data()` as a figure unit test); the figure checklist (964 to 977); zzlongplot is presented after the community tool, with validation evidence and disclosure at point of use (compliant with decision 22)

### 17-missing.qmd
- Verdict: Finding 25 is substantively fixed: the mechanism table now turns on whether missingness depends on the outcome given covariates, the 5 percent rule and 'bounded by fraction lost' are gone, the simulation no longer reseeds inside replicates (563 to 565), and the CONSORT and STROBE item numbers are now correct for the 2010 and 2007 versions. Remaining problems are at the trial end of the chapter: a wrong statement about hypothetical estimands, an imputation model for the tipping point that does not condition on the variable the chapter says drives missingness, and a reporting table that cites the superseded CONSORT 2010.
- Goals: persuasion met; novice access partly (8,700 words billed as 30 minutes); accuracy and currency partly; course and self-study partly
- Strengths to keep: the opening computed from HF-HOME; @tbl-missing-mechanisms with its three qualifications; the three-mechanism simulation with a build-stopping verification; the White and Thompson (2005) exception for baseline covariates in trials; the MMRM example on `fev_data`; the two-dimensional tipping point with missing patients kept in the denominator

### 02c-deident-practice.qmd
- Verdict: An unusually concrete chapter: the Safe Harbor and Expert Determination releases are separated, the 90+ birth-year leak and the restricted ZIP3 list are handled correctly, and k-anonymity is computed rather than asserted. Two problems matter for compliance: fixed, published seeds make the 'random' crosswalk and offsets regenerable, and the synthetic-data section reads an inconclusive trial as 'consistent with the protective effect' of 'home-health visits'.
- Goals: persuasion met; novice access met; accuracy and currency partly; course and self-study met
- Strengths to keep: the opening uniqueness count; the Pitfall on 90+ and birth year; the free-text dictionary exercise; the single-offset exercise; the Five Safes table; small-cell suppression with the complementary-suppression Pitfall

## Findings

### E-data2-01
File: analysis/report/16-graphics.qmd
Line: 823
Quote: Both arm colors clear 3:1 against the white panel background
Severity: blocking
Viewpoint: referee
Evidence: verified (grep -o -E 'Usual care +Home health[^"]{0,40}' analysis/report/_freeze/16-graphics/execute-results/html.json, output: Usual care Home health \n#>        2.25        5.19)
Prior: new
Section: 5.5
Problem: The chunk directly above (graphics-contrast, line 820) prints a contrast ratio of 2.25 for the Okabe-Ito orange `#E69F00` against white and 5.19 for the blue. The prose then says both clear the 3:1 graphical-object minimum of WCAG 1.4.11. The usual-care color fails. The figure checklist (line 973) and the accessibility section build on this claim, so the house palette is certified as accessible on a false premise.
Why it matters: A student reads a number and a sentence that contradict each other, in the section whose whole message is 'check by computation, not by eye'. A referee or accessibility reviewer will catch it immediately.
Fix: Replace lines 823 to 825 with: 'The blue clears 3:1 against the white panel background; the Okabe-Ito orange does not (about 2.3:1). Orange points and lines therefore need a second cue: the dodge position already separates the arms, and a darker outline or a shape per arm makes the marks themselves meet the minimum.' Add `stopifnot()` assertions on the computed ratios so the prose cannot drift from the output again, and add a `shape = arm` mapping (or `#D55E00`, vermillion, about 4:1) to the worked example. Update the Theme row of @tbl-figure-checklist accordingly.

### E-data2-02
File: analysis/report/16-graphics.qmd
Line: 859
Quote: The ratio is a little above 3:1, so the bars themselves are legible
Severity: major
Viewpoint: student
Evidence: verified (grep -o -E 'grey65.{0,160}' analysis/report/_freeze/16-graphics/execute-results/html.json, output: [1] 2.434354 followed by this sentence)
Prior: new
Section: 5.5
Problem: The solution's own printed output is 2.43, below 3:1, and the prose says 'a little above 3:1'. The Check at lines 837 to 838 also says `contrast_ratio("grey80", "white")` 'is about 1.3'; applying the chapter's own formula by hand gives about 1.6 (grey80 is 204/255; relative luminance about 0.60; (1.05)/(0.65) = 1.6). That second value is inferred by hand computation, not executed.
Why it matters: The exercise's intended lesson (a legible bar can still mislead) is inverted: the bar is not legible by the chapter's own standard, which actually strengthens the chapter's case against panel A. A student checking their answer against the key is told the wrong thing.
Fix: Rewrite the solution: 'The ratio is about 2.4, below 3:1, so the gray bars fail the graphical-object minimum as well as misrepresenting the data. Passing the check would not have rescued them.' Change 'about 1.3' at line 838 to 'about 1.6', or better, execute that chunk so the number is computed.

### E-data2-03
File: analysis/report/17-missing.qmd
Line: 948
Quote: The same unrecorded value is not missing at all for a *hypothetical* estimand
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: Under a hypothetical strategy (ICH E9(R1)) the value of interest for a patient who stopped treatment is the outcome had they continued. That value is never observed for this patient and must be estimated, typically under MAR given pre-event data (which is what the MMRM paragraph at 971 to 974 then says). The post-discontinuation value is irrelevant, but the target value is missing. Saying it is 'not missing at all' tells the student that the hypothetical strategy removes the missing-data problem, when it changes which data are missing and what assumption fills them.
Why it matters: This is the sentence that connects the estimand framework to missing data for the student, and it is the one a pharmaceutical referee will mark first. It also contradicts the chapter's own MMRM paragraph.
Fix: Replace lines 948 to 950 with: 'For a *hypothetical* estimand, which asks what would have happened had everyone stayed on treatment, the recorded value after stopping is not the one wanted; the wanted value is never observed for this patient, and the analysis must predict it from the data before the intercurrent event, usually under MAR.'

### E-data2-04
File: analysis/report/17-missing.qmd
Line: 432
Quote: That rules out MCAR in the strict sense and is consistent with MAR given area.
Severity: major
Viewpoint: referee
Evidence: inspected (17:1110-1121, 1149-1150, 1196-1201; 18-analysis-plan.qmd:1192-1208; R/hfhome.R:135, 150-160, 173-175)
Prior: new
Section: 5.5
Problem: The chapter argues that missingness is driven by residence (area) and is plausibly MAR given area, and at lines 669 to 672 states the rule 'Include in the imputation model every variable that predicts missingness'. The worked tipping-point analysis then imputes from each arm's overall risk (lines 1110 to 1121), so its delta = 1 cell is MAR given arm only, and the caption calls it 'MAR' (1149 to 1150). The verification at 1196 to 1201 confirms this cell reproduces the unadjusted complete-case contrast. SAP section 11 in 18 likewise labels the arm-only cell 'missing at random'. The analysis is unbiased in this draw only because the generator makes out-of-state status independent of risk (hfhome.R line 135 against the linear predictor at 151 to 156), a fact the student cannot see.
Why it matters: The chapter teaches the student to condition on what predicts missingness and then does not, in the analysis that is the payoff of the chapter. The LLM prompt at 1072 to 1073 demands that a SAP 'Name the primary assumption and the variables it conditions on'; the worked example would fail its own criterion.
Fix: Impute within arm by area strata (draw each arm-by-area cell's risk from its own beta posterior, multiply by delta, and aggregate over all randomized patients), and caption the (1, 1) cell 'MAR given arm and area'. Alternatively keep arm-only imputation and state the stronger assumption explicitly: 'The (1, 1) cell assumes missingness independent of the outcome given arm; that holds if area does not predict the outcome, which the observed patients can be checked for' and add that check (event risk by area among the ascertained). Make the same change in 18 section 11 so the two chapters agree.

### E-data2-05
File: analysis/report/15-joins.qmd
Line: 319
Quote: Suppose each visit key is unique, and a patient appears twice in `demographics`
Severity: major
Viewpoint: student
Evidence: inspected (dplyr installed vignette doc/two-table.html lines 544 to 548: the warning fires when 'Row 1 of `x` matches multiple rows in `y`' and 'Row 1 of `y` matches multiple rows in `x`')
Prior: new
Section: 5.5
Problem: The Pitfall says `left_join(visits, demographics)` with a duplicated demographics patient multiplies rows 'without a warning'. The join key is `patient_id`, not `visit_id`, and in the chapter's own `visits` fixture `patient_id` repeats (P001 and P002 have two visits each, line 291). A duplicated P001 in `demographics` makes the key repeat on both sides, so dplyr does warn about a many-to-many relationship. The silent case is a patient with a single visit, as in the Exercise 2 solution (lines 342 to 353), which is correct.
Why it matters: The student is taught a wrong rule about when dplyr warns, in a chapter whose point is knowing exactly what each check catches. On their own data the student will see a warning the book said would not appear, or will trust silence where the rule does not apply.
Fix: Rewrite the Pitfall: 'dplyr warns only when some key repeats on both sides. If `patient_id` is unique in `visits` (one row per patient) and duplicated in `demographics`, the join quietly returns an extra row for that patient. With several visits per patient, the same duplicate triggers the many-to-many warning instead. Either way, only `relationship = "many-to-one"` turns it into an error.'

### E-data2-06
File: analysis/report/15b-databases.qmd
Line: 483
Quote: One row lost and one row gained leave a count that is off by one.
Severity: major
Viewpoint: student
Evidence: inspected (lines 455-456, 467-479, 517-526)
Prior: new
Section: 5.5
Problem: The section 'Two errors that nearly cancel' (heading line 458) and the Pitfall at 495 to 503 claim the orphan patient 2433 is a lost row that partly offsets the duplicated row. But the expected count is the number of randomized patients, and 2433 'was never randomized' (line 455 to 456), so dropping it removes nothing from the comparison. The count is high by one because of the duplicate alone; the verification at 517 to 526 confirms this, since removing only the duplicate makes the count exact. One lost and one gained would cancel, not leave the count off by one (also flagged as open in docs/voice-pass-concerns.md, section 4). The reason given for dropping 2433 ('whose visit is not in `visits`', line 482) also differs from the reason at line 455.
Why it matters: This is the chapter's main demonstration of why counts alone mislead. As written the arithmetic is wrong, and an attentive student will conclude the argument is wrong rather than the example.
Fix: Rebuild the example so the two errors really interact: plant a randomized patient with no discharge NT-proBNP (a genuine lost row) beside the duplicate, so that the counts cancel exactly and `nrow()` passes; then show that the uniqueness audit and the anti-join from `randomization` to the result catch both. If the data are kept, retitle the section 'A duplicate the count catches and an orphan it cannot see' and rewrite line 482 to 484: 'The inner join kept the duplicated row for patient `0373`, so the count is one too high. The orphan `2433` never enters the count at all, since it was never randomized; only the anti-join finds it.'

### E-data2-07
File: analysis/report/02c-deident-practice.qmd
Line: 860
Quote: home-health visits, consistent with the protective effect the trial was built to find.
Severity: major
Viewpoint: referee
Evidence: inspected (REFACTOR-PLAN.md decision 18; 17-missing.qmd:1175; 02c:845-846)
Prior: new
Section: 5.5
Problem: Two errors in one sentence. First, `arm` is randomized assignment, not 'home-health visits' received; the plan's Tier 1 register already flagged as-treated language for HF-HOME (Part 6, row 18). Second, decision 18 records that the canonical HF-HOME result is inconclusive (risk difference 2.6 points, 95% CI -1.0 to 6.0), and 17:1175 says so. Fixed prose interprets a computed odds ratio, with no interval, as 'consistent with the protective effect'. The same wording recurs in Exercise 5 (line 948). Also open in docs/voice-pass-concerns.md, section 6.
Why it matters: The book teaches 'match the verb to the design' (Habit 11) and computed numbers (Habit 10); here a de-identification chapter quietly reports a positive trial result that the book's own SAP and capstone call inconclusive.
Fix: Replace with: 'The real data give an odds ratio of `r round(or_real, 2)` for assignment to home health (95% CI ...), computed inline with `confint()`. The naive synthesis gives ...'. Change 'for home-health visits' to 'for assignment to home health' at 859 and 948, and drop the interpretive clause.

### E-data2-08
File: analysis/report/02c-deident-practice.qmd
Line: 179
Quote: set.seed(20260423)
Severity: major
Viewpoint: referee
Evidence: inspected (02c:179-181, 272-275, 206-207, 996; R/hfhome.R:101, 106-107)
Prior: new
Section: 5.5
Problem: The Safe Harbor crosswalk is a permutation drawn with a fixed seed that is printed in the book, and the Cumulative exercise (line 996) requires a committed script whose output is byte-for-byte reproducible, which forces the seed into the script. Anyone with the published seed and the row order of the raw file can regenerate the mapping from `subject_id` to raw row position. In HF-HOME, `patient_id` is sequential in discharge-date order (hfhome.R lines 101, 106 to 107), so `subject_id` then reveals each patient's approximate discharge date, the very enrollment-order leak the chapter warns of at 206 to 207, and a date element Safe Harbor removes. 45 CFR 164.514(c)(2) also requires that the mechanism for re-identification not be disclosed. The per-patient date offsets (seed 20260424, line 272) are similarly regenerable from public code.
Why it matters: The chapter teaches the student to keep the salt out of the repository (line 258 to 260) and then puts an equivalent secret, the seed, in it. A student following the cumulative exercise would commit a re-identification key.
Fix: Treat the crosswalk and offsets like the salt: draw them once from an unseeded or secret-seeded source (for example `set.seed(as.integer(Sys.getenv("HFHOME_RELEASE_SEED")))`), save them outside the project as protected inputs, and have the release script read them. Reproducibility then comes from the stored crosswalk, not from a public seed. Add a Pitfall: 'A seed in a public script is not random to anyone who reads the script.' Revise the cumulative exercise's solution (998 to 1010) to match.

### E-data2-09
File: analysis/report/17-missing.qmd
Line: 1309
Quote: CONSORT 2010 [@schulz2010consort]
Severity: major
Viewpoint: referee
Evidence: verified (https://resources.equator-network.org/reporting-guidelines/consort/consort-checklist.html, accessed 2026-11-26: CONSORT 2025 item 21c 'How missing data were handled in the analysis'; 22b losses and exclusions; 22a and 26 numbers analysed)
Prior: new (Part 13 Gap 1 updated CONSORT in 25b, 18, 21, and 19 but not in 17)
Section: 5.4
Problem: The reporting table, dated 'as of 2026-10', still gives CONSORT 2010 items 13b and 16 and only footnotes that CONSORT 2025 renumbers. CONSORT 2025 (published 2025) is the current version and adds a dedicated missing-data item, 21c, which is exactly what this table exists to point to. Cumulative exercise 6 (line 1348) also asks for 'CONSORT 13b counts'.
Why it matters: A student copying the table into a 2026 manuscript cites the wrong item numbers and misses the one item specifically about missing data.
Fix: Replace the CONSORT rows with CONSORT 2025: 21c (how missing data were handled in the analysis), 22b (losses and exclusions after randomisation, by group, with reasons), and 26 (number included in each analysis and number with available data at the outcome time point), citing the 2025 statement as 25b does. Keep the STROBE rows. Change 'CONSORT 13b counts' in exercise 6 to '22b'.

### E-data2-10
File: analysis/report/15-joins.qmd
Line: 49
Quote: and @sec-types for column types.
Severity: major
Viewpoint: student
Evidence: inspected (preface.qmd:233-252)
Prior: new
Section: 5.3
Problem: 15-joins is a core chapter (week 6), and its 'You'll need' names @sec-types, which the preface lists outside the core (line 247). 16-graphics (core, week 7) asks the student to write a function and use `imap()` and `walk2()` (lines 558 to 615), taught in the functions chapter, which the preface lists in neither the core nor the non-core list. 17-missing (core, week 7) sends the student forward to @sec-analysis-plan-estimands (line 953) and builds cumulative exercise 6 on @sec-analysis-plan, which the core schedules in week 8.
Why it matters: The prompt asks whether any core chapter depends on a non-core one. Here three do, and a one-quarter student meets estimands, purrr, and leading-zero types without the chapters that teach them.
Fix: In 15, change the prerequisite to 'the leading-zero Pitfall below' and add one sentence on reading IDs as character (already at 457 to 458), dropping the dependency. In 16, add a two-line aside defining `imap()` and `walk2()` at line 560, or mark exercise 4 'needs the functions chapter'. In 17, add a three-sentence definition of 'estimand' and 'intercurrent event' at line 945 so the forward reference is optional, and mark exercise 6 'after @sec-analysis-plan'.

### E-data2-11
File: analysis/report/16-graphics.qmd
Line: 380
Quote: `coord_trans(y = "log10")` they see raw values
Severity: minor
Viewpoint: student
Evidence: verified (grep -n -i 'coord_trans' /Library/Frameworks/R.framework/Versions/4.6/Resources/library/ggplot2/NEWS.md, line 129 under '# ggplot2 4.0.0': '`coord_trans()` was renamed to `coord_transform()`')
Prior: new (open in docs/voice-pass-concerns.md, section 2)
Section: 5.4
Problem: ggplot2 4.0.0 renamed `coord_trans()` to `coord_transform()`. The Pitfall (380) and the LLM prompt (1042) use the old name. The same release renamed `theme_set()` to `set_theme()` and `layer_data()` to `get_layer_data()` (old names kept for compatibility); the chapter teaches the old names in the setup, Exercise 2, and the cheat sheet (lines 1150, 1151).
Why it matters: A student on current ggplot2 will meet the new names in the documentation and a deprecation path for the old one.
Fix: Use `coord_transform(y = "log10")` at 380 and 1042, with a footnote: 'called `coord_trans()` before ggplot2 4.0'. Add one footnote noting `set_theme()` and `get_layer_data()` as the 4.0 names.

### E-data2-12
File: analysis/report/16-graphics.qmd
Line: 802
Quote: minimums for level AA conformance [@w3c2018wcag21]
Severity: minor
Viewpoint: referee
Evidence: verified (https://www.w3.org/TR/WCAG22/, accessed 2026-11-26: W3C Recommendation, dated 12 December 2024, includes 1.4.3 at 4.5:1 and 1.4.11 at 3:1)
Prior: new
Section: 5.4
Problem: The chapter cites WCAG 2.1 (2018). WCAG 2.2 is the current W3C Recommendation; the two success criteria cited are unchanged, so the advice holds but the citation is a version behind (also at 1165).
Why it matters: Institutional accessibility policies now reference 2.2; a reader checking the citation finds a superseded version.
Fix: Cite WCAG 2.2 and add 'unchanged from 2.1' after the criteria numbers.

### E-data2-13
File: analysis/report/15-joins.qmd
Line: 835
Quote: [@wickham2023r4ds] Chapters 19 and 20, the `dplyr` two-table
Severity: minor
Viewpoint: student
Evidence: verified (https://r4ds.hadley.nz/, accessed 2026-11-26: chapter 19 Joins, chapter 20 Spreadsheets)
Prior: new
Section: 5.5
Problem: R4DS 2e chapter 20 is 'Spreadsheets', not joins. Line 101 correctly cites chapter 19 alone. (The other R4DS chapter citations in my files are correct: 15b ch. 21 Databases; 16 chs. 1, 9, 11.)
Why it matters: A pointer that sends the reader to the wrong chapter costs trust in the 'see R4DS for the generic tour' arrangement that decision 13 relies on.
Fix: 'Chapter 19, the `dplyr` two-table verbs.'

### E-data2-14
File: analysis/report/02c-deident-practice.qmd
Line: 608
Quote: Each 'safe' is a separate control, and a breach of any one undoes the protection the other four provide.
Severity: minor
Viewpoint: referee
Evidence: inspected (internal contradiction with 02c:622-629 and 748-750); origin claim unverified
Prior: new
Section: 5.5
Problem: The sentence contradicts the chapter's own argument. Lines 622 to 629 say the other four safes allow data too sensitive for open release to be analyzed, and the Check answer (748 to 750) calls safe data 'the one safe that protects the data even when one of the other four fails'. In the framework the safes are jointly balanced: weakness in one is compensated by strength in others. Line 607 also says the framework was 'first set out by' Desai, Ritchie, and Welpton (2016); Ritchie's own accounts date it to work at the UK Office for National Statistics in the early 2000s (unverified; not checked on the web).
Why it matters: The reader is given two incompatible models of how TRE controls combine, and the wrong one is stated first.
Fix: 'Each safe is a separate control. They are set together: a less de-identified dataset can be made usable by stronger settings, people, and output checks, and no single safe is sufficient on its own.' Change 'first set out by' to 'set out in a widely cited form by', pending a check of the origin.

### E-data2-15
File: analysis/report/02c-deident-practice.qmd
Line: 907
Quote: It is a mathematically provable bound on how much that result could possibly have changed
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new (open in docs/voice-pass-concerns.md, section 3)
Section: 5.5
Problem: Differential privacy bounds the change in the probability distribution of the mechanism's output (the probability of any output changes by at most a factor of e to the epsilon), not the change in 'that result'. A noisy result can change a great deal between neighboring datasets; what is bounded is how much more likely one output is than another.
Why it matters: The misstatement invites the student to read epsilon as an accuracy bound, the most common misunderstanding of the concept.
Fix: 'It bounds how much the probability of any particular output can change when one record is added or removed: no output becomes more than e to the epsilon times more or less likely.'

### E-data2-16
File: analysis/report/02c-deident-practice.qmd
Line: 670
Quote: A federated analysis cannot as easily do anything that needs a joint distribution across sites, such as an interaction between site and a patient-level covariate.
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: A site-by-covariate interaction is the easiest federated quantity: each site fits its own slope locally and returns it. What is harder is a pooled patient-level model, and even that is routinely fitted by exchanging gradients or score and information summaries iteratively (distributed regression, DataSHIELD-style systems), never row-level data. The paragraph understates what federated analysis does and gives the wrong example.
Why it matters: Data science readers in particular will know federated model fitting; the claim undercuts the section's credibility with them.
Fix: 'A single pass of counts handles rates and fixed-effect pooling. A pooled regression needs several rounds, in which each site returns its score and information for the current coefficients; established systems do this without moving rows. Anything that needs rows from two sites together, such as matching patients across sites, does not federate.'

### E-data2-17
File: analysis/report/02c-deident-practice.qmd
Line: 1029
Quote: Assert no dates remain
Severity: minor
Viewpoint: referee
Evidence: inspected (02c:223, 1029)
Prior: new
Section: 5.5
Problem: The Safe Harbor assertion `!any(vapply(d, inherits, logical(1), "Date"))` passes a `POSIXct` date-time column and any date stored as character (for example an unparsed `"2025-03-04"`), which are the common forms in raw extracts. It is presented in the cheat sheet as the guard against 'A date surviving Safe Harbor'.
Why it matters: It is a structural check that can pass on a wrong release, the failure the chapter itself warns about at 504 to 513.
Fix: Check `inherits(x, c("Date", "POSIXt"))` and add a pattern check over character columns, for example `!any(purrr::map_lgl(d, \(x) is.character(x) && any(grepl("^\\d{4}-\\d{2}-\\d{2}", x))))`.

### E-data2-18
File: analysis/report/02c-deident-practice.qmd
Line: 270
Quote: salt <- Sys.getenv("HFHOME_SALT", "demo-salt-not-for-real-data")
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: A student who copies the chunk into a real release script and forgets to set `HFHOME_SALT` gets a published salt with no error, which makes every link key regenerable from a list of MRNs. The LLM prompt's Check (line 376) tells the reader to search for a string literal assigned to the salt, and the book's own chunk would fail that check.
Why it matters: A silent fallback is the 'plausible number' failure the book names as Habit 8.
Fix: Show the production form and keep the fallback only for the book: `salt <- Sys.getenv("HFHOME_SALT"); if (!nzchar(salt)) stop("HFHOME_SALT is not set")`, with a note that the rendered book sets the variable in its build.

### E-data2-19
File: analysis/report/02c-deident-practice.qmd
Line: 244
Quote: Harbor removes 'any date element, including the year' that would
Severity: minor
Viewpoint: referee
Evidence: inspected (quotation compared from memory with 45 CFR 164.514(b)(2)(i)(C); wording not re-fetched)
Prior: new
Section: 5.5
Problem: The single-quoted phrase is presented as the regulation's words but is a paraphrase; the regulation reads 'all elements of dates (including year) indicative of such age'. The same quotation recurs in the prerequisites answer (line 1052 to 1053). The prerequisites answer 2 (line 1057) is also logically garbled: 'shared by at least one record, which is to say that at least one patient is alone' is a non sequitur, since every value is shared by at least one record.
Why it matters: Students copy quotations into compliance documents.
Fix: Quote the regulation exactly or drop the quotation marks. Rewrite answer 2: '1-anonymous means the smallest cell holds one record: at least one patient is alone on age, sex, and ZIP prefix.'

### E-data2-20
File: analysis/report/17-missing.qmd
Line: 852
Quote: `lambda` gives the proportion of total variance attributable to it.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (open in docs/voice-pass-concerns.md, section 3)
Section: 5.5
Problem: The definitions of `fmi` and `lambda` are nearly identical, so the student cannot tell them apart, and 'Values above 0.5' does not say which. Strictly, lambda is (1 + 1/M)B/T, and fmi adds a degrees-of-freedom adjustment. Line 839 also calls the (1 + 1/M) factor 'a finite-sample correction'; it corrects for a finite number of imputations M, not a finite sample.
Why it matters: These are the two diagnostics the chapter asks the student to read, and the Check at 936 to 938 builds on fmi.
Fix: '`lambda` is the share of the total variance T that comes from between-imputation variation, (1 + 1/M)B/T. `fmi` adjusts lambda for the degrees of freedom; with large M the two nearly agree. Values of either above 0.5 ...' and at 839: 'corrects for using a finite number of imputations'.

### E-data2-21
File: analysis/report/17-missing.qmd
Line: 666
Quote: Imputation without `w` is close to unbiased here only because `y`, which is nearly `w`, is in the imputation model.
Severity: minor
Viewpoint: referee
Evidence: inspected (17:649-650)
Prior: new
Section: 5.5
Problem: Exercise 2 is meant to demonstrate the fourth row of @tbl-missing-mechanisms ('Unbiased, auxiliary in imputation model', implying biased without it). Because `w = y + noise`, missingness is MAR given `y`, so MI without `w` is unbiased, as the solution admits; the exercise never shows the case the table row warns about.
Why it matters: The row that motivates the rule 'include every variable that predicts missingness' is the one row the chapter does not demonstrate.
Fix: Make the auxiliary carry information about `x` that `y` and `z` do not, for example `w <- x + y + rnorm(n, sd = 0.5)`, so that MI without `w` is biased and MI with `w` recovers, and update the solution text and the predictions.

### E-data2-22
File: analysis/report/17-missing.qmd
Line: 1175
Quote: Under MAR (the cell at 1, 1) the result is inconclusive, as it is in
Severity: minor
Viewpoint: PI
Evidence: inspected (17:1194-1201; 17:746-747; 16:413-414; 16:664-666)
Prior: new
Section: 5.6
Problem: Several prose claims about simulated or computed output are typed rather than asserted: the MAR cell being inconclusive (1175; the verification checks only the estimate and the benefit cells), mean imputation having 'the *widest*' standard errors (746 to 747 and the prerequisites answer at 1410 to 1412), patients who missed day 30 starting 'only slightly higher' (16:413 to 414), and the colour-distance conclusions (16:664 to 666). E-data2-01 and -02 show this pattern already producing false statements.
Why it matters: Habit 10 ('Every number in the prose is computed') is the book's own rule, and these are the places it is not applied.
Fix: Add one `stopifnot()` per claim to the existing Verification chunks, for example `grid$conclusion[grid$delta_usual == 1 & grid$delta_home == 1] == "Inconclusive"` and a check that the mean-imputation SE is the largest in each mechanism.

### E-data2-23
File: analysis/report/17-missing.qmd
Line: 1295
Quote: [^lod]: The in-house `zzmesoimpute` package provides a common
Severity: minor
Viewpoint: PI
Evidence: inspected (REFACTOR-PLAN.md Part 13.6 row zzmesoimpute: 'MENTION (methods)', beside 'survreg, NADA2')
Prior: new
Section: 5.6
Problem: The limit-of-detection paragraph names three methods but no community implementation; the only package named is the in-house one. Decision 5 and Part 13.6 require the community tool first (`survival::survreg` for censored maximum likelihood, `NADA2` for regression on order statistics), with the lab tool beside it and its validation status.
Why it matters: Settled author-tool compliance: a reader without the `zz*` tools must be able to follow, and the footnote gives them nothing to install.
Fix: 'Censored maximum likelihood is available in `survival::survreg()` with a left-censored `Surv()` outcome, and regression on order statistics in `NADA2`. The in-house `zzmesoimpute` package (@sec-lab-software; GitHub only, one maintainer) wraps these for multiplexed immunoassay data; its censored MLE agreed with `survreg` within 0.002 over 500 simulated datasets.'

### E-data2-24
File: analysis/report/17-missing.qmd
Line: 1215
Quote: Vary $\delta$ over $(-1, 1)$ in steps of 0.25
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (open in docs/voice-pass-concerns.md, section 5)
Section: 5.6
Problem: The open interval contradicts `seq(-1, 1, by = 0.25)` in the solution. More substantively, the exercise applies delta to a covariate that was deleted completely at random (line 1237), immediately after a section that teaches delta adjustment for missing outcomes in trials; nothing tells the student that a covariate delta is an MNAR-covariate sensitivity analysis, a different question. The figure alt text (1227 to 1229) also describes a curve shape that is not computed or asserted.
Why it matters: The student practices the technique on a case unlike the one just taught and cannot tell why.
Fix: Use '[-1, 1]'. Either move the exercise to a missing trial outcome with an active-arm shift, or add one sentence: 'Here delta asks how far the imputed covariate values would have to differ from MAR predictions before the coefficient changes sign.' Make the alt text generic or compute it.

### E-data2-25
File: analysis/report/17-missing.qmd
Line: 1026
Quote: imputed <- impute(draws_obj,
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.2
Problem: The display-only `rbmi` sketch stops at `impute()`; the `analyse()` and `pool()` steps that produce an estimate are missing, and `dat` and `dat_ice` are never constructed from `fev_data`. A reader cannot get from the sketch to a reference-based estimate.
Why it matters: Reference-based imputation is the method the chapter says regulators often expect for treatment-policy estimands; a half pipeline is hard to finish from documentation alone.
Fix: Add `ana_obj <- analyse(imputed, ancova, vars = ...)` and `pool(ana_obj)`, and two lines building `dat_ice` (one row per patient with `USUBJID`, `AVISIT` of the first missing visit, and `strategy = "JR"`).

### E-data2-26
File: analysis/report/17-missing.qmd
Line: 89
Quote: **Reading time.** About 30 minutes.
Severity: minor
Viewpoint: student
Evidence: verified (wc -w analysis/report/17-missing.qmd: 8703 words; 16-graphics 7382; 02c 6314)
Prior: new
Section: 5.3
Problem: At 8,700 words including code, with Rubin's rules, MMRM, reference-based imputation, and a two-dimensional tipping point, 17 cannot be read with understanding in 30 minutes; 16 (7,400 words) and 02c (6,300) claim 30 and 25 minutes. Chapter 17 shares week 7 of the core with 16, about 16,000 words together.
Why it matters: Self-study readers and instructors plan time from these numbers; a week-7 student is set up to fall behind.
Fix: State reading time as about 60 minutes for 17 and 45 for 16, and mark 'Reference-based multiple imputation' and 'Going further' as optional on a first reading.

### E-data2-27
File: analysis/report/15-joins.qmd
Line: 437
Quote: mutate(age_group = "50-70") |>
Severity: minor
Viewpoint: student
Evidence: inspected (15:286, 426-439)
Prior: new
Section: 5.6
Problem: The composite-key example assigns every patient to '50-70', including P002 aged 71 (line 286), so the join attaches the wrong reference range, and nothing in the text says the value is a placeholder. The worked example later derives `age_group` with `cut()` (line 678) in labels that do not match the reference table.
Why it matters: A student copies a hard-coded join key in the chapter about keys that silently mismatch.
Fix: Derive the band: `mutate(age_group = if_else(between(age, 50, 70), "50-70", NA_character_))`, and add a sentence noting that P002 then gets no reference range, which a right-hand `NA` count (checklist row 7) reveals.

### E-data2-28
File: analysis/report/15-joins.qmd
Line: 10
Quote: failure shrinks the denominator, and the second corrupts the
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: Duplicated rows do more than corrupt standard errors: they reweight the duplicated patients, so point estimates are biased too. The opening's summary understates the second failure.
Why it matters: A student may think duplication is only a precision problem.
Fix: '... and the second gives some patients extra weight, biasing the estimate and understating its standard error.'

### E-data2-29
File: analysis/report/16-graphics.qmd
Line: 847
Quote: Compute the contrast ratio of `"grey65"`, the fill used for
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (open in docs/voice-pass-concerns.md, section 5)
Section: 5.6
Problem: Two exercises are numbered 6 (847 and cumulative 1085); exercise 6's solution chunk is labeled `soln-16-7` (855) and the cumulative one `soln-16-6`. In 15, exercise 3's solution is `soln-15-4` (499) and exercise 4's is `soln-15-3` (585). In 17, exercise 5's solution is `fig-soln-17-4` (1221). In 16, `@fig-bar-vs-points` and `@fig-trajectory` sit inside backticks at 736, 740, and 848, so they print as literal code, not links.
Why it matters: The PDF answers filter and instructors key on these numbers; a student cannot follow a printed cross-reference.
Fix: Renumber the 16 graphics-section exercise to 6 and the cumulative ones to 7 and 8; swap the 15 labels; relabel 17's to `fig-soln-17-5`; remove the backticks around the cross-references at 736, 740, and 848 (or write 'the bar-versus-points figure').

### E-data2-30
File: analysis/report/15b-databases.qmd
Line: 112
Quote: teach the subset of SQL (Structured Query Language) and of the R
Severity: minor
Viewpoint: student
Evidence: inspected (15b:222-242, 338, 573-615)
Prior: new
Section: 5.2
Problem: The first SQL the novice sees (224 to 234) combines table aliases, an inner join, `GROUP BY`, four aggregates, and `NULL` semantics in one statement; the clause order is explained only afterwards. Window functions appear as a single table row (338) and are then required in exercise 4. The prompt's reader has no SQL.
Why it matters: The chapter is optional, but the readers who most need it (whose data live in a warehouse) are the ones who have not written SQL.
Fix: Precede the first query with two one-clause queries (`SELECT arm, COUNT(*) FROM randomization GROUP BY arm`; then add the join with aliases explained), and give exercise 4 a worked `ROW_NUMBER() OVER (PARTITION BY ... ORDER BY ...)` example first.

### E-data2-31
File: analysis/report/15b-databases.qmd
Line: 835
Quote: (@sec-apis). Run the query once, deliberately, and write the result
Severity: minor
Viewpoint: student
Evidence: inspected (15b:51, 835, 908)
Prior: new (open in docs/voice-pass-concerns.md, section 4)
Section: 5.6
Problem: The raw-data rule is attributed to @sec-apis here and at 908 but to @sec-acquisition in the chapter card (line 51). @sec-apis is outside the core. Hard-coded counts also remain: '163 unascertained outcomes' (246), '2,432' in the 16 figure caption (16:172), and 'Site A enrolled 701 patients' (02c:733), all open in the same concerns file.
Why it matters: Inconsistent pointers and typed numbers are what Habit 10 forbids.
Fix: Cite @sec-acquisition throughout; compute 163, 2,432, and 701 inline.

## Notes for the lead

- Finding 25 history for 17: verified fixed by inspection. The mechanism table (205 to 217), the 'no percentage threshold' text (525 to 530), the simulation without an inner seed (563 to 565) and with a build-stopping sign check, White and Thompson (2005) for baseline covariates (718 to 723), the NRC (2010) wording on LOCF (729 to 732), active-arm delta with `post` (1036 to 1052), the two-dimensional tipping point with missing patients in the denominator (1116 to 1129), and correct CONSORT 2010 and STROBE item numbers (1307 to 1312) are all present. 23 and 24 still need checking by their owner for the 'complete case is bad at 30 percent' LLM prompt (Part 6).
- Cross-chapter: E-data2-04 also applies to 18-analysis-plan.qmd lines 1192 to 1208 (owner F-repro): SAP section 11 calls the arm-only delta = 1 cell 'missing at random' while its primary estimator assumes independence given arm and the adjustment covariates, two different MAR assumptions, and neither conditions on out-of-state residence, which the generator makes the sole driver of missingness.
- Cross-chapter: E-data2-07 conflicts with decision 18 and with 17:1175 and the 25b memo (inconclusive result). Ask H-cases and I-close to grep their chapters for 'protective' and for 'home-health visits' used for the randomized arm.
- E-data2-08 (published seed for the crosswalk) may also apply to 02b-deidentification (owner B-tool1) if it uses a seeded crosswalk.
- 16-graphics is fully compliant with decision 22 for zzlongplot (community tool first, disclosure and validation evidence at point of use). 17's zzmesoimpute footnote is not (E-data2-23).
- Not verified: the ggplot2 4.0 deprecation of `%+%` stated in the 16 footnote at 503 to 504 (no entry found in the installed NEWS.md by grep; the `+ data` form evidently works, since the book renders); the Barnard-Rubin 'slightly conservative' claim at 17:840 to 841; the attribution of the two-dimensional tipping-point display to NRC (2010) at 17:1059; Harrell's checklist 'rules it out altogether' (17:733 to 734); the existence of `synthpop::disclosure()` (02c:897); the Five Safes origin date (E-data2-14).
- Framing: 15b's title ('for Biostatisticians') and opening address biostatisticians only, though its content (warehouses, injection, DuckDB and Parquet, extracts) is the most data-science-relevant in my files; a one-line bridge in the opening would bring that reader in. 16 and 15 mention Python (`plotnine`, `pandas`) in footnotes, the only bridges in my files.
- Strengths worth noting book-wide: these chapters execute nearly all code against one running study, and their Verification chunks are real assertions; the failures found here are almost all in prose that sits beside a computed value rather than in the code.
