# Raw report D-data1
*2026-11-26 09:26 PST*

## Header
- Agent: D-data1
- Files read in full: part-3.qmd (28 lines), 12b-acquisition.qmd (671 lines), 12c-apis.qmd (662 lines), 13-wrangling.qmd (923 lines), 14-types.qmd (1198 lines), 14b-functions.qmd (1253 lines)
- Files only inspected: preface.qmd (lines 215 to 256, core path); _quarto.yml (chapter order); 09-docker.qmd (grep for base image); analysis/data/raw_data/hfhome/README.md (grep for randomization timing); renv.lock (grep for package versions); references.bib (six entries); frozen outputs of 12b, 13, and 14 (read with jq to confirm what the inline R and chunks print; not cited as locations); REFACTOR-PLAN.md (required sections plus grep); DEEP-REVIEW.md, REVIEW-CHECKLIST.md, STA199-ASSESSMENT.md, docs/review-white-paper.md (grep); docs/voice-pass-concerns.md (read in full)
- Code executed: No code executed
- Web sources opened: 3 (listed in findings D-data1-12, D-data1-15, D-data1-18)

## Chapter summaries

### part-3.qmd
- Verdict: A clear, short map of the part. It lists @sec-functions as a first-quarter chapter, but the preface's course plan does not place that chapter anywhere (D-data1-01). It also says the part 'closes the first quarter', which holds only for the two-quarter sequence, not for the one-quarter core.
- Goals: persuasion n/a; novice access met; accuracy and currency partly; course and self-study partly
- Strengths to keep: one line per chapter that says what the reader can do; optional chapters (15b) are marked as optional.

### 12b-acquisition.qmd
- Verdict: The strongest chapter in this group, and among the best in the book for the stated reader. The opening computes its own failure from the running study (882 identifiers lose their zeros under read.csv(); 117 were already stripped). The import checklist is concrete, and the claims about readers are measured and dated in a footnote. The only defect of substance is the claim that a container falls back to the C locale, which the book's own rocker base image does not do.
- Goals: persuasion met (opening); novice access met; accuracy and currency met, except D-data1-15; course and self-study met
- Strengths to keep: the computed difference between the default and specified reads (acq-diffs); the BOM comparison across reader and locale, with versions stated 'as run for this edition'; @tbl-import-checklist (pathology, symptom, detection, fix, assertion); check_import() as an assertion artifact; the fix for Part 6 item 12b:485-486 (as.numeric of an empty string) now appears correctly in 12c:191.

### 12c-apis.qmd
- Verdict: Sound on its central claim (freeze what you receive, then render offline) and on scraping ethics; the support-group exercise and the prompt-injection warning stand out. It is weaker on the mechanics a student will actually use. The REDCap example is followed by a generic pagination lesson that does not describe REDCap, and REDCapR, the community tool, is never named. Directory conventions also disagree within the chapter.
- Goals: persuasion met; novice access partly; accuracy and currency partly; course and self-study met
- Strengths to keep: the 'event versus function' framing of acquisition scripts; the executed freeze in miniature, with md5 and README; the fake_api() exercise, in which structural checks pass and only the total check fails; the scraping decision exercise with a model answer.

### 13-wrangling.qmd
- Verdict: Decision 13 held. There is no generic verb tour; a footnote points to R4DS 2e chapters 3 and 5 and maps the verbs to pandas in one sentence. The chapter is entirely the clinical-judgment layer: missing codes tabulated by site, a codebook-driven sex recode, a per-site date parse, pivot duplicates as data queries, and an exclusion flow table. One statistical rationale in the worked example contradicts itself (D-data1-23).
- Goals: persuasion met (the computed Site D mean of 115.8 against 123.7 to 124.3); novice access partly (lambda syntax and tidy evaluation arrive unexplained, D-data1-25); accuracy and currency partly; course and self-study met
- Strengths to keep: the opening's computed spurious site effect; the 'assertion, not a filter' rule for range checks; the flow table with removed counts; age_group derived beside age, with the Harrell citation; the agentic LLM prompt with a search-the-diff check.

### 14-types.qmd
- Verdict: Decision 13 held: each section starts from an HF-HOME problem and points to R4DS 2e for the tour. The examples are correct and computed. The Part 6 fixes (factor joins match labels; as.Date(45405) is 2094; the DST example now starts March 7 and the frozen output shows 12:00 against 13:00 PDT) are present in the current source. The remaining defects are minor: solution labels and one phrase that will age.
- Goals: persuasion met (first-number dose parse: digoxin 125 mcg read as 125 mg); novice access met; accuracy and currency met; course and self-study met
- Strengths to keep: the dose regex table; the explanation of the 03-FEB-2024 misread (a month token skipped, the year split); the ambiguous() counter; the period-versus-duration DST demonstration; the confounding-by-indication note in the exercise 8 solution.

### 14b-functions.qmd
- Verdict: The Phase K Gap 2 chapter is well motivated: a NULL-returning function and a shrinking for loop give a slide with 1 number instead of 5. It teaches closures, map(), possibly(), and rlang conditions on HF-HOME data. It also carries most of the open voice-pass concerns unfixed: the sapply() claim, the exercise 2 explanation, exercise 6's count, recover and .Rprofile, `data =` in abort(), and the 'three packages' card. Its debugging transcripts predate purrr 1.0, the epigraph is misattributed, and the chapter depends on Part 5 chapters (testing, CI) that a Part 3 reader has not reached.
- Goals: persuasion met; novice access partly; accuracy and currency not met (see D-data1-03, -04, -06, -12); course and self-study partly (the chapter appears in neither preface list)
- Strengths to keep: the opening bug, computed rather than narrated; @tbl-functions-iteration-compare, once its sapply() row is corrected; the class-based tryCatch() demonstration with a data payload; the fixture test that keeps an NA row so that it tests na.rm.

## Findings

### D-data1-01
File: analysis/report/part-3.qmd
Line: 15
Quote: @sec-functions turns a repeated cleaning step into a tested function, and shows how to find the cause when one misbehaves.
Severity: major
Viewpoint: PI
Evidence: inspected
Prior: new
Section: 5.3
Problem: Part 3 lists @sec-functions as a first-quarter chapter. The preface's course plan (preface.qmd:233 to 254) omits it from both the twenty-chapter core table and the 'Outside the core' list, which names @sec-apis and @sec-types but not @sec-functions. An instructor planning from the preface therefore has no placement for this chapter. The chapter was added in Phase K after decision 16 fixed the core, and the preface was never updated. The part-3 bullet also says the chapter turns 'a repeated cleaning step' into a function, but the chapter's running example is a per-site event rate (an analysis step) and a stratum validator.
Why it matters: Self-study readers and instructors use the preface table as the syllabus, so a 45-minute chapter that is absent from it will be skipped or assigned inconsistently. Debugging is the skill that the agentic-coding chapters assume.
Fix: Add @sec-functions to the 'Outside the core' sentence in preface.qmd, or swap it into the core in place of a less essential chapter, with the instructor guide updated to match. Reword the part-3 bullet: '@sec-functions turns a repeated computation into a tested function, and shows how to find the cause when one misbehaves.'

### D-data1-02
File: analysis/report/14b-functions.qmd
Line: 90
Quote: @sec-testing-unit for the `tinytest` assertions the last section connects to.
Severity: major
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.2
Problem: The chapter card lists as a prerequisite a section of 20-testing, which is in Part 5, two parts later. The chapter also points forward to @sec-testing-why (212), @sec-testing-smells (970), @sec-testing-correctness (1112), @sec-testing-ci and @sec-ci-anatomy (1183 to 1186). Cumulative exercise 9 'uses @sec-testing-ci' and asks for a GitHub Actions workflow. House rule 7 defines a cumulative exercise as one that reuses an *earlier* chapter.
Why it matters: A Part 3 reader who follows the card is sent to a chapter they have not read. Exercise 9 cannot be done at this point in the sequence, and in the one-quarter core testing is week 9.
Fix: Remove @sec-testing-unit from 'You'll need'. Add a five-line primer before functions-testing-unit: 'tinytest's expect_equal(), expect_error(), and expect_silent() each check one claim and print a pass or fail; @sec-testing builds on them.' Move exercise 9 to 20-testing as a cumulative exercise that uses @sec-functions. Keep the other forward pointers but phrase them as 'later, @sec-testing-smells'.

### D-data1-03
File: analysis/report/14b-functions.qmd
Line: 548
Quote: Can shrink the same way inside its own loop
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: sapply() is a wrapper around lapply(), which always returns a list of length(x). A NULL result is kept as a NULL element, and it then blocks simplification. sapply() never shrinks its result. The chapter's own prose (536 to 542) describes this correctly, and the table row contradicts it. The error recurs in rule of thumb 3 (1164 to 1168, 'map() over for or sapply() when the length ... matters') and in the cheat sheet (1206, 'A for loop or sapply() silently shrinking'). This was raised in docs/voice-pass-concerns.md and remains in the current source.
Why it matters: The table is the chapter's summary artifact, and a student will memorize a false rule about base R. A referee will read it as a sign that the chapter's comparisons were not run.
Fix: Change the cell to 'Always equals length(x) (it calls lapply())'. Make the sapply() contrast with map() solely about return type. In rule 3 and the cheat sheet, write 'a for loop silently shrinking, or sapply() changing type'.

### D-data1-04
File: analysis/report/14b-functions.qmd
Line: 370
Quote: The promise is never forced on the first call, because `site_name` matches and `return(default)` is never reached.
Severity: major
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.5
Problem: Both calls in the solution (365 to 366) use 'nonexistent site', so on the first call the site does not match: return(default) is reached, and the promise is forced and succeeds because default = NA_real_ was supplied. The explanation describes a call that the code does not make. The exercise prompt (350) is also self-referential: 'returns event_rate_or()'s usual computation'. Both were raised in docs/voice-pass-concerns.md and remain.
Why it matters: Lazy evaluation is the concept being taught, and a novice who checks the explanation against the code will either find the contradiction and lose trust or absorb a wrong model of when promises are forced.
Fix: Replace with: 'On the first call the site has no rows, so return(default) is reached; default was supplied, so the promise evaluates to NA. On the second call the same line is reached with no value and no default expression, and R raises the error. An unsupplied argument is an error only when it is needed; call event_rate_or(hf_events, "Site A") without default and it succeeds.' In the prompt, write 'returns the site's mean event rate'.

### D-data1-05
File: analysis/report/14b-functions.qmd
Line: 875
Quote: find why `clean_sbp()` below returns `-99` for one value instead of `NA`.
Severity: minor
Viewpoint: student
Evidence: inferred
Prior: new
Section: 5.5
Problem: clean_sbp(c("120", "-99 ", "-99")) leaves x unchanged because no trimmed value equals "-99 ". as.numeric() then converts both "-99 " and "-99" to -99, since as.numeric() ignores surrounding whitespace. The function returns -99 for two values, not one. The point was flagged in voice-pass concerns and is unchanged. The setup chunk is eval: false, so the render never shows the output.
Why it matters: A student who runs the code sees two -99 values and cannot reconcile them with the exercise.
Fix: Write 'returns -99 instead of NA for both missing codes'. Make the setup chunk executable with error: false so that the output is shown.

### D-data1-06
File: analysis/report/14b-functions.qmd
Line: 725
Quote: Error in site_event_rate_strict(data = hf_events, dots[[1L]][[2L]]) :
Severity: major
Viewpoint: student
Evidence: inspected (renv.lock pins purrr 1.2.2; the transcript is display-only) and inferred (error format)
Prior: new
Section: 5.4
Problem: The traceback() and recover transcripts (723 to 732, 803 to 819) show purrr's error format from before 1.0, with `.f(.x[[i]], ...)` frames. Since purrr 1.0, an error inside map() is rethrown as 'Error in `map()`: In index: 2. Caused by error in `.f()`:', and the stack differs. The lockfile pins purrr 1.2.2. The chapter also claims (617 to 619) that a for loop 'would have told you only that something ... failed', yet the strict function's message names 'site b', and current map() names the index. Voice-pass concerns flagged the stale format.
Why it matters: The section exists so that students can read real tracebacks, and the first one they produce will not match the book. The 'Read each transcript as what you would see' promise (699 to 701) is then false.
Fix: Regenerate both transcripts in an interactive session against the locked versions, label them 'Transcript captured with R 4.6.1 and purrr 1.2.2 on <date>', and add one sentence: 'purrr reports the failing index (In index: 2); read it first.' Revise 617 to 619 so that the advantage of possibly() is continuing past failures, not locating them.

### D-data1-07
File: analysis/report/14b-functions.qmd
Line: 825
Quote: it stays armed for the rest of the session and surprises the next person who sees your `.Rprofile`.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.5
Problem: options(error = recover) set at the console affects only the session. It is never written to .Rprofile, so the sentence implies a mechanism that does not exist. The point was flagged in voice-pass concerns and is unchanged.
Why it matters: It plants a wrong model of where options persist, and options persistence is exactly what the renv and Docker chapters rely on.
Fix: 'Otherwise it stays armed for the rest of the session. If you put it in .Rprofile, it is armed for every session, including your collaborators' sessions, so do not.'

### D-data1-08
File: analysis/report/14b-functions.qmd
Line: 1214
Quote: `rlang::abort(msg, class = "...", data = ...)`
Severity: minor
Viewpoint: student
Evidence: inspected (the chapter's own call at 933 to 938 passes bad_values = bad through dots)
Prior: new
Section: 5.5
Problem: abort() has no `data` argument. Named fields go through `...`, as the chapter's own check_stratum() does with bad_values. The cheat sheet suggests a parameter name, and a student will then look for e$data rather than e$bad_values. The objective at 114 to 115 ('a data payload') reinforces the same reading. The point was flagged in voice-pass concerns and is unchanged.
Why it matters: The cheat sheet is the part a student copies.
Fix: `rlang::abort(msg, class = "...", field = value)`, with the note 'any named argument becomes a field of the condition'.

### D-data1-09
File: analysis/report/14b-functions.qmd
Line: 1066
Quote: leaving `"condition"` out of the class vector breaks `tryCatch()` entirely, and silently, until someone tries to catch it.
Severity: minor
Viewpoint: referee
Evidence: inferred
Prior: new
Section: 5.5
Problem: If the object passed to stop() does not inherit from 'condition', stop() treats it as message text and raises an ordinary simpleError. The handler for hf_bad_stratum then does not match, and the error propagates loudly with a garbled message. The failure is a misclassified error, not a silent one.
Why it matters: The chapter's thesis is the distinction between silent and loud failures, so mislabeling this case undercuts it.
Fix: 'leaving "condition" out of the class vector makes stop() treat the object as text: you get a generic error with a garbled message, and no handler for hf_bad_stratum fires.'

### D-data1-10
File: analysis/report/14b-functions.qmd
Line: 1077
Quote: vector of mismatched labels, and, below, with a four-row fixture
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: The fixture at 1090 to 1093 has three rows.
Why it matters: A small inconsistency, but in a passage that teaches precision about fixtures.
Fix: 'three-row fixture'.

### D-data1-11
File: analysis/report/14b-functions.qmd
Line: 99
Quote: and calls `tinytest` with its namespace. All three packages are
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: The card lists dplyr, purrr, and rlang, and then says tinytest is called with its namespace. The code attaches it with library(tinytest) at 1088, and also uses readr through `readr::` without listing it. 'All three' is ambiguous because four packages are in play. The point was flagged in voice-pass concerns and is unchanged.
Why it matters: Chapter cards are how a self-study reader prepares an environment.
Fix: List library(dplyr), library(purrr), library(rlang), and library(tinytest), and add 'readr is called with its namespace. All four are in the book's renv.lock.'

### D-data1-12
File: analysis/report/14b-functions.qmd
Line: 60
Quote: [Brian W. Kernighan and Rob Pike]{.smallcaps}, *The Practice of Programming* (1999)
Severity: minor
Viewpoint: referee
Evidence: verified (https://en.wikiquote.org/wiki/Brian_Kernighan, accessed 2026-11-26: the source is The Elements of Programming Style, 2nd edition, chapter 2, and the original begins 'Everyone knows that debugging is twice as hard as writing a program in the first place')
Prior: new
Section: 5.5
Problem: The epigraph is a popular paraphrase of a line from Kernighan and Plauger, *The Elements of Programming Style* (2nd ed., 1978). It is attributed here to a different book with a different coauthor, and the paraphrase is presented in italics as a quotation.
Why it matters: A misattributed epigraph opens a chapter that teaches verification. The book's other epigraphs are accurate (Doyle 1891, Jowett's Cratylus, Wickham 2014).
Fix: Quote the original: 'Everyone knows that debugging is twice as hard as writing a program in the first place. So if you're as clever as you can be when you write it, how will you ever debug it?' Attribute it to Brian W. Kernighan and P. J. Plauger, *The Elements of Programming Style*, 2nd ed. (1978), confirming the second sentence against the book.

### D-data1-13
File: analysis/report/14b-functions.qmd
Line: 318
Quote: A function that reaches the end of its body with nothing left to evaluate also returns `NULL`, invisibly.
Severity: minor
Viewpoint: referee
Evidence: inferred
Prior: new
Section: 5.5
Problem: A function with an empty body, function() {}, returns NULL *visibly*, since {} evaluates to a visible NULL. Invisibility comes from a final if() with a false condition (correctly stated at 341) or a final assignment, which returns the assigned value, not NULL.
Why it matters: It is a minor overstatement in a section about precisely what a function returns.
Fix: 'A function whose last expression is an if with no else returns an invisible NULL when the condition is false; one whose last line is an assignment returns the assigned value invisibly.'

### D-data1-14
File: analysis/report/14b-functions.qmd
Line: 180
Quote: site_data <- filter(data, site == site_name)
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.3
Problem: The chapter teaches writing functions around dplyr verbs but never mentions data masking. Inside filter(), `site_name` is looked up first among the columns of `data`, so any table that has a column called site_name silently filters on that column. The same idiom recurs at 239, 267, 361, 398, 562, and 747. The tools for this (`{{ }}` and `.data[[ ]]`) are taught in 13-wrangling:564 to 606, before functions themselves are taught, while the chapter on functions omits them, as well as `.env$`.
Why it matters: This is the most common bug in student-written dplyr wrappers, and it fits the chapter's own category of a plausible wrong number with no error. The current split teaches tidy evaluation out of order.
Fix: Move 13-wrangling's 'Writing your own verbs' section into 14b, after 'Scoping and closures', and add three lines: 'Inside filter(), a bare name is looked up in the data first. Write filter(data, site == .env$site_name) when you mean the argument.' Leave a one-sentence pointer in 13.

### D-data1-15
File: analysis/report/12b-acquisition.qmd
Line: 397
Quote: R falls back to the C (POSIX) locale in a container or on a server where no locale has been set.
Severity: minor
Viewpoint: student
Evidence: verified (https://raw.githubusercontent.com/rocker-org/rocker-versioned2/master/dockerfiles/r-ver_devel.Dockerfile, accessed 2026-11-26: 'ENV LANG=en_US.UTF-8'; the 4.4.0 tag file was not retrieved)
Prior: new
Section: 5.5
Problem: The rocker/r-ver images, which the book's canonical Dockerfile uses (09-docker.qmd:262), set LANG to en_US.UTF-8. In the book's own container, read.csv() therefore removes the BOM. The quiz (101 to 103), the following sentence ('The same script works on your laptop and fails in the container', 401 to 402), and prerequisite answer 3 (665 to 669) present a container as the typical C-locale case.
Why it matters: A student who tests the claim in the book's container will not reproduce it. The real hazards are minimal images such as debian, ubuntu, or r-base without LANG; cron or Slurm jobs with an empty environment; and CI runners.
Fix: 'R falls back to the C (POSIX) locale wherever LANG is unset: a minimal base image (rocker images set it; plain debian does not), a cron or batch-scheduler job, some CI runners.' Keep the assertion, which is the right defense in every case.

### D-data1-16
File: analysis/report/12c-apis.qmd
Line: 411
Quote: janitor::clean_names()
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.2
Problem: Executed chunks use packages that the chapter cards do not list. 12c uses janitor (411), and its httr2 code is display-only and absent from the card's library() block; httr2 is also absent from renv.lock (grep found no entry). 12b uses withr (389), and its prose recommends skimr (509).
Why it matters: A self-study reader who installs only what the card lists hits 'there is no package called janitor'. A reader who wants to run the httr2 example has no package for it in the locked environment.
Fix: Add janitor and httr2 to 12c's card, and withr to 12b's card, with 'called with ::'. Add httr2 to renv.lock or state on the card that the httr2 code is display-only and needs install.packages('httr2').

### D-data1-17
File: analysis/report/12c-apis.qmd
Line: 231
Quote: An interface will not hand you a million rows at once. It hands you the first thousand and a pointer to the next page.
Severity: major
Viewpoint: student
Evidence: verified (https://ouhscbbmc.github.io/REDCapR/reference/redcap_read.html, accessed 2026-11-26: REDCapR splits record IDs into batches itself to limit server memory and load) and inferred (that the REDCap export-records endpoint has no page parameter)
Prior: new
Section: 5.5
Problem: The chapter's worked interface is REDCap (123 to 133, 498 to 512). The pagination lesson that follows describes a page or next_page protocol that REDCap's record export does not use: it returns everything requested in one response, and large projects are read in record-ID batches. REDCapR, the established community client that does this batching, is never mentioned anywhere in the book (grep for REDCapR returned nothing), and the chapter's fetch_redcap() (502) is an undefined helper. This is also a compliance gap with the settled rule to teach the community tool first.
Why it matters: A student will write page = loops against REDCap, find no pagination, and conclude the chapter is wrong, or will hand-roll what REDCapR already does and tests.
Fix: Open the interface section with REDCapR::redcap_read(redcap_uri, token, batch_size = 500) as the REDCap route, and say that it batches by record ID. Move the pagination lesson to a named API that pages, for example openFDA's skip and limit or ClinicalTrials.gov v2's pageToken (confirm both against current documentation), and reword: 'Many interfaces do not hand you everything at once.'

### D-data1-18
File: analysis/report/12c-apis.qmd
Line: 104
Quote: Most clinical data now reach the statistician through an interface rather than a file.
Severity: minor
Viewpoint: PI
Evidence: unverified
Prior: new
Section: 5.4
Problem: The statement is an unsourced empirical claim with an aging 'now'. It sits awkwardly beside 12b, whose whole chapter (and the running study) treats a CRF *export file* as the normal arrival. In student and consulting practice, many REDCap and EHR extracts still arrive as exported files.
Why it matters: A skeptical PI will read it as overstatement. The argument for freezing does not need it, since an interface's results change between calls whatever its market share.
Fix: 'Clinical data increasingly reach the statistician through an interface: REDCap, ...' Alternatively, cut the sentence and begin with 'REDCap exposes an interface; so do ...'.

### D-data1-19
File: analysis/report/12c-apis.qmd
Line: 506
Quote: write_rds(raw, glue::glue("data/raw/redcap_{stamp}.rds"))
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: Three directory conventions appear across adjacent chapters. 12c's acquisition script writes to data/raw/ (506, 510, 521). Its cumulative exercise (607) and 13-wrangling (706, 758) use the compendium's analysis/data/raw_data/. The chapters' own code reads ../data/raw_data/hfhome. The raw-data rule depends on everyone agreeing where raw data live.
Why it matters: Novices copy paths literally, and a mismatch defeats the 'one dated file' pattern.
Fix: Use analysis/data/raw_data/ throughout 12c (506, 510, 521), matching @sec-rrtools-layout.

### D-data1-20
File: analysis/report/12c-apis.qmd
Line: 148
Quote: ships a `.Renviron.example` that names the variable without its value:
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: The sentence introduces a block that is the opposite file: it is headed '# .Renviron (never committed)' and contains a value. The example file is described but never shown.
Why it matters: A student may commit the block as .Renviron.example with a real token pasted in.
Fix: Show two blocks: '# .Renviron.example (committed)' with 'REDCAP_TOKEN=' and '# .Renviron (gitignored)' with the placeholder value. Add the command 'usethis::edit_r_environ("project")'.

### D-data1-21
File: analysis/report/12c-apis.qmd
Line: 559
Quote: Protected health information cannot go in a repository
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The statement is overbroad. PHI may be held in institution-approved, access-controlled version control (for example an internal GitLab inside a secure enclave) under an IRB and data-use agreement. What is prohibited is a public repository or any service the institution has not approved for PHI. Prerequisite answer 1 (643) repeats the absolute form.
Why it matters: Pharma and academic readers work in exactly such enclaves, and an absolute rule they know to be false weakens the rules that are true.
Fix: 'Protected health information cannot go in a public repository, or in any repository your institution has not approved for PHI (@sec-deident, @sec-federal).'

### D-data1-22
File: analysis/report/13-wrangling.qmd
Line: 796
Quote: Excluding patients by a post-randomization measurement would break the comparison that randomization created.
Severity: major
Viewpoint: referee
Evidence: inspected (HF-HOME codebook README.md:77, 'Randomization date; equal to the index discharge date'; README.md:88 to 89 define sbp_discharge and weight_kg at discharge)
Prior: new (related to the Part 6 item on baseline-covariate imputation in 17)
Section: 5.5
Problem: The worked example says that the subset with complete discharge vital signs is what 'a covariate-adjusted sensitivity analysis would use' (714 to 715), which treats discharge SBP and weight as baseline covariates. The Check answer then calls them a 'post-randomization measurement' whose use as an exclusion would break randomization. Both cannot hold. If the vitals are baseline (day 0, the randomization date), excluding patients with a missing value does not break the randomized comparison, because missingness of a pre-randomization variable cannot depend on arm. The costs are precision and generalizability, and standard practice is simple imputation of baseline covariates (White and Thompson 2005). If the vitals are post-randomization, adjusting for them is itself improper.
Why it matters: The reviewer-response answer is exactly the kind of sentence a student will reuse, and as written it teaches a wrong reason for a right decision. A pharma referee will catch it.
Fix: Rewrite the answer: 'The trial is analyzed as randomized, so every randomized patient is in the primary analysis. Discharge vitals are measured at randomization; dropping patients who lack one would not bias the arm comparison, but it would discard about N patients and change the population the estimate describes. A covariate-adjusted analysis should impute a missing baseline covariate (for example, the overall mean) rather than drop the patient; see @sec-missing.' Align 714 to 715 with this.

### D-data1-23
File: analysis/report/13-wrangling.qmd
Line: 350
Quote: @sec-types takes up why ambiguous formats misparse and how to detect it.
Severity: minor
Viewpoint: student
Evidence: inspected (the frozen output shows the example printed as 03-FEB-2024 becoming 2024-03-20)
Prior: new
Section: 5.6
Problem: The misread value shown is Site D's 03-FEB-2024, which is not ambiguous because its month is text. 14-types:743 correctly says that Site D's failure 'comes from a format the orders did not describe well', and keeps 'ambiguous' for Site C. The pointer in 13 mislabels the mechanism. In addition, the inline R at 348 to 350 indexes lazy_wrong[1] without a guard: if the lazy parse ever produced no errors, the sentence would render 'NA becomes NA' (flagged in voice-pass concerns; still open).
Why it matters: Students conflate 'ambiguous' (03/04) with 'misparsed' (03-FEB-2024). The two have different defenses.
Fix: '@sec-types shows why a multi-order parse misreads even an unambiguous value like this one, and how to count the values at risk.' Add stopifnot(length(lazy_wrong) > 0) to the hidden chunk wrangling-dates-lazy.

### D-data1-24
File: analysis/report/13-wrangling.qmd
Line: 330
Quote: \(x) parse_site_date(x, site)
Severity: minor
Viewpoint: student
Evidence: verified (command: grep -rn -iE 'anonymous function|lambda|...' over analysis/report/*.qmd returned no explanation of the syntax, only unrelated statistical uses of lambda)
Prior: new
Section: 5.2
Problem: The R 4.1 anonymous-function shorthand `\(x)` first appears here, in a core chapter, and recurs in 13 (359, 662), 12b (557), and 14 (1009). It is never explained anywhere in the book. The same chapter also uses across(), .by =, and tidy evaluation, and says the verbs 'take an afternoon to learn' (112). A student with one R course, possibly taught with base R or %>%, meets several new syntaxes at once.
Why it matters: The book's stated reader can lose the thread at the first unexplained syntax, especially in core chapter 6 of the one-quarter path.
Fix: Add a footnote at first use: '`\(x) f(x, site)` is R's shorthand, since 4.1, for `function(x) f(x, site)`: a small unnamed function applied to each column by across().' Add `\(x)` to the glossary.

### D-data1-25
File: analysis/report/14-types.qmd
Line: 941
Quote: #| label: soln-14-5
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: The solution to exercise 7 is labeled soln-14-5, and the solution to exercise 5 is labeled soln-14-5a (895). The labels drive the PDF answers filter and any cross-reference. The point was flagged in voice-pass concerns and is still open.
Why it matters: Answer keys can be misnumbered in the PDF, and an instructor matching labels will be confused.
Fix: Relabel soln-14-5a to soln-14-5 and the current soln-14-5 to soln-14-7.

### D-data1-26
File: analysis/report/14-types.qmd
Line: 827
Quote: `as.Date(45405)` is a valid date seventy years from now
Severity: minor
Viewpoint: referee
Evidence: inspected (the frozen output prints 2094-04-25)
Prior: new
Section: 5.4
Problem: 'Seventy years from now' is anchored to an unstated present (it is 68 years from 2026), and it will drift. The answer at 962 repeats 'seventy years out'. The cheat sheet's 'Dates seventy years off' (1158) is correct and durable, because the two origins differ by 70 years.
Why it matters: It is a small aging phrase in a book that is meant to resist aging.
Fix: '`as.Date(45405)` is 25 April 2094, a valid date seventy years after the intended one.' Apply the same change at 962.

## Notes for the lead

- Decision 13 (R4DS overlap) held in 13 and 14: no generic verb tours, R4DS 2e pointers with correct chapter numbers (3, 5, 7, 14 to 17), and pandas reduced to one footnote sentence (13:121 to 123), which is also the only bridge to a data science reader in these files. 14b is new Gap 2 material that overlaps R4DS chapters 25 and 26 and Advanced R chapters 6 to 8, but it is framed on HF-HOME bugs, so I judge the overlap acceptable.
- Part 6 items in my files, checked in the current source: 12b:485-486 (as.numeric of an empty string) fixed, now 12c:191; 13:164-174 (tidy-table column) not present in current form; 14:520-523 DST fixed (start is March 7, and the frozen output shows 12:00 against 13:00 PDT); 14:286-291 factor joins fixed (14:304); 14:116 as.Date 2094 fixed; the binomial-intercept item no longer applies (the section now compares coefficients); 14 LLM prompt 1 (parse_date_time warning) fixed (14:789 to 811).
- Open items in docs/voice-pass-concerns.md for 14b and 14 remain unfixed in the current source despite c0f0356: sapply, exercise 2, exercise 6, recover and .Rprofile, `data =` in abort(), the card's package count, the pre-1.0 purrr transcripts, the 'condition' class claim, and the 14 solution labels. One voice-pass item I could not settle: whether tinytest::expect_silent() fails on a message (the claim is at 14b:1148). I did not open the tinytest documentation, so it is unverified and not raised as a finding; please check it.
- Core consistency: 12b and 13 (core) point to @sec-apis and @sec-types (non-core) only for elaboration, not as dependencies, so this is acceptable. 14b depends forward on 20-testing (D-data1-02). part-3:4 ('It closes the first quarter') is true of the two-quarter plan but not of the one-quarter core, which continues into Quarto and the SAP in weeks 8 and 9. J-cross may want to reconcile this.
- Author tools: no `zz*` package is mentioned in my six files (grep). The community-tool gap I found is REDCapR (D-data1-17), which is not an author-tool issue.
- Cross-chapter: 15b-databases.qmd:104 ('Clinical data rarely arrive as a file') agrees with 12c:104 and disagrees with 12b's premise; E-data2 owns 15b.
- I relied on the tracked _freeze/ JSON (read with jq, not cited) to confirm computed numbers: 882 and 117 identifiers, 15 site spellings, 150 misread discharge dates of which 141 fall in the enrollment period, and the 125 and 112 date-of-birth misreads. These are consistent with the prose.
