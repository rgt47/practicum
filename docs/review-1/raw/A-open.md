# Raw report A-open
*2026-11-26 09:25 PST*

## Header
- Agent: A-open
- Files read in full: half-title.qmd (3 lines), copyright.qmd (28 lines), index.qmd (45 lines), contents.qmd (161 lines), preface.qmd (275 lines), conventions.qmd (109 lines), 00-intro.qmd (363 lines), part-1.qmd (21 lines), 01-why.qmd (804 lines), 03-team-science.qmd (1170 lines)
- Files only inspected: _habits.md (full, 26 lines), _quarto.yml (appendix list), references.bib (entries cited in my files), REFACTOR-PLAN.md (lines 132 to 210, 895 to 1015, 1100 to 1129, 1425 to 1459, 1616 to 1684, 2037 to 2143, 2200 to 2229, 2486 to 2641, 2728 to 2857, 2989 to 3393), docs/voice-pass-concerns.md (full), docs/review-white-paper.md (lines 15 to 114); grep of DEEP-REVIEW.md, REVIEW-CHECKLIST.md, STA199-ASSESSMENT.md for my file prefixes; grep of every chapter for sec-team-science, sec-rrtools, and 'judgment' headings
- Code executed: No code executed
- Web sources opened: 3 (list in findings); a further 4 web searches whose results were read but whose pages were not opened are labeled unverified

## Chapter summaries

### half-title.qmd
- Verdict: The subtitle names biostatisticians as the only reader. It is the first framing signal the data science reader sees.
- Goals: persuasion n/a; novice access n/a; accuracy and currency met; course and self-study n/a
- Strengths to keep: brevity.

### copyright.qmd
- Verdict: Correct license statement (the CC BY-NC-ND conflict recorded in voice-pass-concerns is resolved). The citation URL disagrees with the site URL, and 'First draft: Spring 2026' disagrees with the preface's 'Summer 2026'.
- Goals: persuasion n/a; novice access n/a; accuracy and currency partly; course and self-study n/a
- Strengths to keep: the clear citation form and license statement.

### index.qmd
- Verdict: The HTML landing page is a topic list and a license; it makes no case, names no reader, and misdescribes the case studies as clinical-trial case studies. For a reader who did not ask to be convinced, this page is where persuasion should start.
- Goals: persuasion not met; novice access met; accuracy and currency partly; course and self-study partly
- Strengths to keep: the license section; the pointer to Contents.

### contents.qmd
- Verdict: Generated one-line summaries are clear and useful for a self-study reader. Appendix list and chapter numbering are consistent with `_quarto.yml`.
- Goals: persuasion n/a; novice access met; accuracy and currency met; course and self-study met
- Strengths to keep: the one-line summary per chapter.

### preface.qmd
- Verdict: The argument ('Why now') is the right one, but it is made to a curriculum committee with policy assertions rather than to a student with cases, two of its factual claims are overstated, and one citation does not support its number. The core-path table is clear but omits a chapter that core chapters depend on.
- Goals: persuasion partly; novice access met; accuracy and currency partly; course and self-study partly
- Strengths to keep: the three silent failures paragraph (129-135); the limits paragraph pointing to ethics (142-149); the core-path table; the honest statement that chapters depend on one another (205-213).

### conventions.qmd
- Verdict: Clear, short, and now implemented in the chapters I read (Verification, Pitfall, LLM prompt, Check all used). The 'five kinds' claim ignores three other recurring callouts.
- Goals: persuasion n/a; novice access met; accuracy and currency met; course and self-study met
- Strengths to keep: one meaning per callout type; the folded-solution rule for print.

### 00-intro.qmd
- Verdict: A well-organized orientation (parts table, dependency map, habits, getting help, chapter pattern), but it opens with a definition, contains no motivating case, and its prerequisites contradict the preface and the stated reader.
- Goals: persuasion not met; novice access partly; accuracy and currency partly; course and self-study met
- Strengths to keep: @tbl-intro-parts; @fig-book-map; the numbered habits; 'Getting help' with reprex and the no-PHI rule (246-283).

### part-1.qmd
- Verdict: Short and accurate. It says the part is light on code and supplies reasons, which is the right promise.
- Goals: persuasion partly; novice access met; accuracy and currency met; course and self-study met
- Strengths to keep: brevity; the skip-ahead advice.

### 01-why.qmd
- Verdict: The strongest chapter in my set: it opens on a case, executes a break-it-then-fix-it example, gives a failure table with the check for each failure, and assigns a real replication exercise. Its persuasion rests on two old cases, one of which is told without the misconduct finding that a skeptical PI is likely to know, and on unsourced claims about how often analyses fail.
- Goals: persuasion partly; novice access met; accuracy and currency partly; course and self-study met
- Strengths to keep: the opening paragraph's structure; @tbl-why-kinds; @tbl-why-failures; the seed worked example with an assertion; the agent-audit LLM prompt; exercise 4 (audit a script); the replication exercise; 'Reproducibility is not correctness'.

### 03-team-science.qmd
- Verdict: Excellent professional content (intake, red flags, SOW, disagreement tiers, ICMJE versus CRediT, portfolio, roles matrix), statistically careful (the immortal-time opening, the prediction-interval arithmetic). It is placed outside the one-quarter core although three core chapters list it as a prerequisite, and two numeric claims are misattributed or inconsistent.
- Goals: persuasion met; novice access met; accuracy and currency partly; course and self-study partly
- Strengths to keep: the Dr. X opening; the intake document with red flags; @tbl-team-science-tiers; @tbl-team-science-authorship; the second-email exercise and its six-sentence reply; 'Estimate, then double'; the roles matrix.

## Findings

### A-open-01
File: analysis/report/index.qmd
Line: 8
Quote: The book covers the practical workflow that surrounds statistical modeling: reproducibility, Git infrastructure, Docker, Quarto reporting, tidyverse data wrangling, and clinical-trial case studies.
Severity: major
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.1
Problem: The HTML landing page, the first page a web reader sees, is a topic list. It names no reader, states no problem, and gives no reason to continue. It also misdescribes the content: the case studies are Palmer penguins and ADNI (an observational cohort), not clinical trials; the clinical trial (HF-HOME) is the running study. It omits AI-assisted coding, testing, CDISC, and team science, which are the book's distinctive topics.
Why it matters: The author's first goal is to convince a reader who did not ask to be convinced. On the web edition, this page decides whether that reader opens the preface.
Fix: Replace lines 8-16 with a three-part opening of about 120 words: (1) one concrete failure in two sentences, for example 'A spreadsheet range that omitted five countries changed a published growth estimate from -0.1 to 2.2 percent, and it took a graduate student with the file to find it'; (2) the reader, named broadly ('for master's students in biostatistics and data science, and for analysts in their first job'); (3) the promise, 'By the end you can hand a stranger a project that rebuilds every number with one command, and you can check what a coding agent writes.' Then the topic list, corrected to 'a running clinical trial (HF-HOME), two worked case studies, and a capstone'.

### A-open-02
File: analysis/report/preface.qmd
Line: 5
Quote: Most biostatistics graduate curricula teach statistical theory thoroughly. They teach practical data-analysis skill casually.
Severity: major
Viewpoint: PI
Evidence: inspected
Prior: fix for Finding 11 incomplete
Section: 5.1
Problem: The preface opens with a critique of curricula, addressed to the people who design them, and reaches no concrete case at all; its only examples are policy statements (42-50) and three hypothetical failures (129-135). Finding 11 recorded that 'the best hook in the book ... sits in the preface' and that openings should state a problem; the preface still opens with an argument about credit hours. The phrase 'casually' and 'the degree least prepared them for' (20-21) read as criticism of the faculty who will decide whether the student spends time on this book.
Why it matters: The skeptical PI is often a member of the curriculum committee being criticized. The student reader, meanwhile, gets no vivid reason before line 129.
Fix: Open the preface with the three silent failures, made concrete in one HF-HOME sentence each (move 129-135 to the top), followed by one real case in two sentences (the Duke paragraph of 01-why, condensed). Recast lines 5-22 as a neutral observation: 'Graduate programs examine what can be examined, and the practice of analysis is hard to examine. It is therefore learned by apprenticeship. This book makes the apprenticeship explicit.' Delete 'casually' and 'Unfortunately'.

### A-open-03
File: analysis/report/01-why.qmd
Line: 102
Quote: Published analyses nonetheless fail this bar often, when someone outside the original team tries to rerun them from the materials provided.
Severity: major
Viewpoint: PI
Evidence: inspected
Prior: fix for Finding 30 incomplete
Section: 5.1
Problem: The central empirical claim of the opening ('often') carries no citation and no number. The whole opening contains only two documented cases (Duke 2006 to 2010; Reinhart and Rogoff 2010 to 2013), both more than a decade old, both outside clinical trials, and neither from data science, machine learning, or public health operations. No case is a success. Finding 30 added these two cases; the inventory remains thin for a reader who must be persuaded and narrow for the data science reader.
Why it matters: A skeptical PI reads 'often' as rhetoric. A data science reader sees no failure from their own field. Two old cases invite the reply 'that was then, and that was fraud or economics'.
Fix: Support line 102 with a rate, for example the large-scale rerun of R code deposited in Harvard Dataverse (Trisovic et al. 2022, Scientific Data, which reported that most R files failed to run cleanly; unverified, confirm the figure) and the Science code-policy audit (Stodden, Seiler, and Ma 2018, PNAS; unverified). Extend @tbl-why-cases to five or six rows that span fields and include one success, chosen from the K-web case bank. Candidates (all unverified here): Excel's automatic conversion of gene names in supplementary files (Ziemann, Eren, and El-Osta 2016, Genome Biology); the 2020 loss of about 16,000 COVID-19 case records in England when an Excel XLS template hit its row limit; the Surgisphere retractions of 2020 (Lancet and NEJM), a data-provenance failure; the platform-dependent file ordering in a published chemistry script (Bhandari Neupane et al. 2019, Organic Letters), an environment-leg failure; data leakage across hundreds of machine-learning papers (Kapoor and Narayanan 2023, Patterns); and, as a success, the FDA R Consortium submission pilots, in which a regulator rebuilt an R analysis from the submitted package.

### A-open-04
File: analysis/report/01-why.qmd
Line: 12
Quote: None of these errors stopped any code from running, and each produced a signature that looked like a finding.
Severity: blocking
Viewpoint: referee
Evidence: verified (https://pmc.ncbi.nlm.nih.gov/articles/PMC5019530, accessed 2026-11-26: Federal Register notice of 9 November 2015, ORI finding of research misconduct against Potti, including reversing responder status for 24 of 133 subjects, listing the Nature Medicine 2006 paper)
Prior: new
Section: 5.5
Problem: The opening case is told as a story of honest analytic errors. The Office of Research Integrity later found that the lead investigator engaged in research misconduct, including altering data sets to improve predictor accuracy, in the very paper this paragraph describes. The chapter then states at 377-378 that irreproducible failures are 'almost never fraud', directly after using a case that was found to involve falsification. Separately, the paragraph implies that forensic reconstruction stopped the trials ('Months of forensic reconstruction did', 15-17); my understanding is that an internal review allowed the trials to resume and that they were halted only after a falsified credential was reported in 2010 (unverified; check against iom2012omics).
Why it matters: The Duke story is well known among senior biostatisticians. A PI who knows it will discount the opening paragraph, and with it the chapter. The omission also hides the case's strongest lesson for this book: published, reproducible evidence of error was not enough to stop the trials until something unrelated surfaced, which is an argument for making the code and data available from the start.
Fix: Add two sentences after line 15: 'A federal investigation later found that some of the data had been altered, and the lead investigator was found to have committed research misconduct [cite the 2015 Federal Register notice]. The errors Baggerly and Coombes documented were visible from the published data years earlier, but without the original code and data they could be disputed rather than settled.' At 377-378, change 'almost never fraud' to 'rarely fraud, and a compendium protects you in either case: it makes honest errors findable and makes fabrication harder to hide.' Correct the halting sequence once checked against the IOM report.

### A-open-05
File: analysis/report/preface.qmd
Line: 81
Quote: Until recently, the tools this book teaches changed from year to year.
Severity: major
Viewpoint: PI
Evidence: inspected
Prior: new
Section: 5.1
Problem: This is the book's only answer to objection (c), and it is an assertion that the book itself contradicts: the appendix 'Tooling as of October 2026' (H-tooling), Positron alongside RStudio, and coding agents that change monthly all show continuing churn. 'Until recently' is also an aging phrase. The argument chooses the weak ground (tools are now stable) instead of the strong ground (concepts outlast tools).
Why it matters: The PI who has watched Sweave, knitr, R Markdown, and Quarto in turn will not accept 'finally settled'. The time-is-wasted objection is the one most likely to cost the student permission.
Fix: Replace lines 81-92 with a durability argument and a small table: 'The tools will change; the ideas they implement have not. Version control predates Git; dependency-aware builds date to make in 1976; lockfiles and containers implement one idea, record the environment. This book's twelve habits (@sec-habits) are stated without reference to any tool, and each chapter teaches the current tool for a habit.' Table columns: habit, what it requires, current tool, previous tool. Move 'Quarto matured...' to H-tooling.

### A-open-06
File: analysis/report/01-why.qmd
Line: 571
Quote: The cost is highest at the start of a project, and the savings recur at every event.
Severity: major
Viewpoint: PI
Evidence: inspected
Prior: new
Section: 5.1
Problem: The answer to objection (a) is stated without a cost. The book never says how much time the habits take to learn or to apply, and the durations in @tbl-why-cost (563-567: 'A week', 'Half an hour', 'A month') are unsourced. No row is about a thesis, which is the PI's actual concern for this reader.
Why it matters: The PI's objection is quantitative ('time away from the thesis'). A reply without a number does not answer it.
Fix: Add after line 572: 'For a thesis student, the minimum set (a Git repository, a lockfile, one script that runs with Rscript, and a Quarto report) takes about two working days to learn from Chapters 6, 7, 9, and 23, and adds minutes per week thereafter. [Label as the authors' estimate.]' Add two rows to @tbl-why-cost: 'A committee member asks for the analysis rerun without one outlier' and 'A thesis chapter becomes a paper eighteen months later', each with a without and with entry. Label every duration in the table as illustrative.

### A-open-07
File: analysis/report/01-why.qmd
Line: 556
Quote: Most arguments for reproducibility are framed in terms of scientific virtue.
Severity: major
Viewpoint: PI
Evidence: inspected
Prior: new
Section: 5.1
Problem: Objection (b), 'I have published for twenty years without Docker or Git', is not answered anywhere in the opening files. The self-interest argument here addresses the analyst, not the PI's record or the PI's interest in supervising the student.
Why it matters: It is the most common form of the objection, and the student needs a respectful reply to it.
Fix: Add a short subsection 'If your supervisor has never needed this' after line 572: 'Your supervisor's results were protected by their own care and memory. Those do not transfer to a student, and they leave with the person. Three things have also changed: funders now require data sharing plans (@sec-federal), several journals review code before publication [cite one current journal policy, verified], and coding agents now write code faster than anyone can read it. The tools in this book do not replace your supervisor's judgment; they let your supervisor check your work in minutes instead of trusting it.' End with the last sentence as the line the student can say.

### A-open-08
File: analysis/report/00-intro.qmd
Line: 344
Quote: Large language models, and the coding agents built on them, increase analyst productivity. They do not replace analyst judgment.
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.1
Problem: An empirical claim stated as settled, with no citation; the evidence on productivity is mixed (for example, a 2025 randomized study of experienced open-source developers reported slower completion with AI tools; unverified, K-web to confirm). The preface's version (58-79) is also uncited and dated ('By 2026'). The strongest reply to objection (d) is absent from the opening: agents need the infrastructure this book teaches.
Why it matters: Objection (d) is the newest and the one a student is most likely to hear. A reply that rests on an unsourced productivity claim is easy to dismiss.
Fix: Replace the sentence with: 'Whether these tools make an analyst faster is still being measured, and the early studies disagree. What is not in dispute is that an agent can only be checked in a project that it can rebuild, test, and roll back. A pinned environment, tests, and version control are what turn an agent's edit from something you must trust into something you can verify; the agent does not remove the need for this book's tools, it raises it.' Point to the agent-audit prompt at 01-why:479-510 as the demonstration.

### A-open-09
File: analysis/report/01-why.qmd
Line: 70
Quote: State the cost-benefit case for reproducibility to a skeptical
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.1
Problem: The objective (70-72) asks for the case 'in terms of events from your own work', and exercise 5 (586-600) requires the student to cite 'events from the group's own recent history'. A first-year master's student has no such history and no standing to cite the group's failures to its PI. The book gives no ready language for the conversation the prompt identifies as decisive.
Why it matters: The student's personal benefit and the means of persuading the supervisor are what the author asked the opening to deliver.
Fix: Allow the cases of this chapter as the evidence ('events from your own work, or from the cases in this chapter'). Add a callout 'Talking to your supervisor' with four two-sentence replies, one per objection (a) to (d), drawn from A-open-05 to A-open-08, and a one-line request ('May I spend two days putting this analysis in a repository with a lockfile, so you can rerun it yourself?').

### A-open-10
File: analysis/report/half-title.qmd
Line: 3
Quote: Reproducible analysis workflows for biostatisticians.
Severity: major
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.1
Problem: The framing tension is open (prompt Section 2). Every audience statement in the opening names biostatistics only: here, copyright:9, index:4-6, preface:5 and 19-20, 00-intro:173-178 and 354-363. Data science students and entry-level data science engineers, part of the recorded audience, are never addressed, and no motivating case comes from their work.
Why it matters: A data science reader concludes in the first page that the book is not for them, although most of Parts II to V is discipline-neutral.
Fix: Keep the focus and add bridges. (1) Subtitle: 'Reproducible analysis workflows for biostatistics and health data science'. (2) In 00-intro 'Who this book is for', add: 'If you are coming from data science rather than biostatistics, Parts II to V apply to you unchanged; the clinical running study supplies context, not prerequisites. Part VI (CDISC, SAS) is optional for you, and @sec-databases and @sec-cloud may matter more.' (3) Add at least two non-clinical cases to @tbl-why-cases (A-open-03). (4) Mention 'data science' once in index.qmd and in the preface's first section.

### A-open-11
File: analysis/report/00-intro.qmd
Line: 186
Quote: master's level (linear and generalized linear
Severity: major
Viewpoint: student
Evidence: inspected
Prior: fix for Finding 30 incomplete
Section: 5.2
Problem: The introduction requires familiarity with statistical methods at the master's level, including generalized linear models and survival (185-187). Its prerequisites contradict the preface (182-187: 'An undergraduate statistics background' and 'Basic R familiarity') and the recorded reader (first-year MS, one R course, no terminal habit). 00-intro also requires 'R proficiency at the level of R for Data Science' (182-184) and 'Comfort with the command line' (188-189), while @sec-shell is optional and written for readers new to the terminal (preface:251-252). Finding 30 recorded the stats contradiction; it is still present.
Why it matters: A first-year student reading the introduction concludes they are unqualified, or a self-study reader skips the shell chapter because the book assumed the command line.
Fix: Replace 00-intro lines 180-189 with the preface's list, verbatim, and delete the preface's version (keep one source). State: 'You do not need master's-level methods; where a chapter uses a model you have not met, it says what the model estimates. You do not need the command line; @sec-shell teaches it.'

### A-open-12
File: analysis/report/preface.qmd
Line: 47
Quote: Since January 2023, every NIH application has carried a Data Management and Sharing Plan that becomes a term of the award.
Severity: major
Viewpoint: referee
Evidence: verified (https://grants.nih.gov/grants/guide/notice-files/NOT-OD-21-013.html, accessed 2026-11-26: the policy 'applies to all research, funded or conducted in whole or in part by NIH, that results in the generation of scientific data'; effective 25 January 2023)
Prior: fix for Finding 30 incomplete
Section: 5.5
Problem: Overstated scope: the policy covers research that generates scientific data, not every application (training, conference, and construction awards are outside it). 01-why:574-577 states it correctly, so the two chapters disagree. The paragraph also equates sharing mandates with reproducibility ('funders made reproducibility a formal requirement', 41-42; 'NIH/NSF reproducibility requirements', 170-171), the conflation Finding 30 recorded. Line 50-53 ('A graduate entering the field now will be asked, in their first year, to name a repository...') is an unsupported generalization.
Why it matters: A referee or grants officer will spot the overstatement in the first two pages and discount what follows. Sharing data and making an analysis rerunnable are related but different obligations; the book's own @tbl-why-kinds depends on keeping terms precise.
Fix: 'Since 25 January 2023, NIH has required a Data Management and Sharing Plan for research that generates scientific data, and the approved plan becomes a term of the award.' Replace 'made reproducibility a formal requirement' with 'made sharing the data and code behind a result a formal requirement, which a reproducible analysis makes easy to meet'. At 170, 'NIH and NSF data-sharing and public-access requirements'. At 50-53, 'may be asked, early in a funded project, to...'.

### A-open-13
File: analysis/report/preface.qmd
Line: 49
Quote: The FDA has required CDISC-conformant submissions since 2016.
Severity: minor
Viewpoint: referee
Evidence: unverified (search results only, not opened: FDA materials state the requirement applies to studies starting after 17 December 2016 for NDA, BLA, and ANDA, and after 17 December 2017 for commercial IND)
Prior: new
Section: 5.5
Problem: Imprecise: the requirement attaches to study start dates and submission types, and the binding instrument names the FDA Data Standards Catalog, not CDISC as such. Recorded as open in voice-pass-concerns.
Why it matters: The pharma referee will check this sentence; @sec-cdisc presumably states it precisely, so the preface should match.
Fix: 'For studies that began after 17 December 2016, the FDA requires study data in the standards listed in its Data Standards Catalog (in practice CDISC SDTM, ADaM, and SEND) for new drug, biologics, and generic drug applications.' Confirm against the FDA guidance before printing, and make @sec-cdisc's wording identical.

### A-open-14
File: analysis/report/preface.qmd
Line: 137
Quote: The work of a statistician consists of ten or fifteen simultaneous projects
Severity: major
Viewpoint: referee
Evidence: verified (https://pmc.ncbi.nlm.nih.gov/articles/PMC10685263/, accessed 2026-11-26: the paper defines time and project management as 'managing multiple projects simultaneously' but reports no count of projects)
Prior: new
Section: 5.5
Problem: The cited source contains no project count. 03-team-science:780 gives a different, uncited range ('five to fifteen'), and 03:839 and 03:1093 say 'fifteen'. The neighboring claim at 03:783-785 (time and project management second only to coding for respondents with five years or less) is correct per the same source (verified, 77.2 versus 89.9 percent 'absolutely essential'), which resolves the open item in voice-pass-concerns for 03:784.
Why it matters: A citation that does not support its number is the kind of error a referee generalizes from.
Fix: Preface 137-139: 'A collaborative statistician usually carries several projects at once, and early-career statisticians rate managing them as the most essential skill after coding [@slade2023team].' At 03:780, 'You will carry several active projects at once (often more than five)' and label any number as the authors' experience. Make 03:839 and 1093 agree.

### A-open-15
File: analysis/report/preface.qmd
Line: 246
Quote: Outside the core, and suited to the second quarter or to independent reading: @sec-team-science, @sec-apis, @sec-types,
Severity: major
Viewpoint: student
Evidence: inspected (grep of sec-team-science across chapters; chapter cards read at 02b-deidentification:49-58, 25d-ethics:50-55, 25b-communicating:51)
Prior: new
Section: 5.3
Problem: @sec-team-science is outside the one-quarter core, but three core chapters list it under 'You'll need': 02b-deidentification:53, 25b-communicating:51, and 25d-ethics:54. 18-analysis-plan:332 relies on 'the immortal-time trap of @sec-team-science', and 03 is where HF-HOME's origin, the three registers of a claim, and the intake are taught (03:14-16, 583-591). A core student meets HF-HOME and the registers without their introduction.
Why it matters: The core path is the course most adopters will teach. A core chapter that depends on a non-core chapter breaks the path the preface promises is self-contained.
Fix: Designate a 'core excerpt' of 03 in the preface table, week 1: the chapter opening, @sec-team-science-intake, and @tbl-team-science-verbs (about 15 minutes of reading), and change the cards of 02b, 25b, and 25d to cite those sections rather than the whole chapter. This keeps the core at twenty chapters without moving anything. Adding all of 03 to the core would require dropping another core chapter; @sec-git-teams is not a candidate, because 20-testing:55 lists it under 'You'll need' (inspected). Recommend the excerpt also include the portfolio section (03:776-859), which is the best answer in the book to objection (a).

### A-open-16
File: analysis/report/00-intro.qmd
Line: 87
Quote: Eight appendices follow.
Severity: minor
Viewpoint: student
Evidence: inspected (`_quarto.yml` lines 115-126 list nine lettered appendices plus credits and colophon)
Prior: new
Section: 5.6
Problem: Nine appendices are built; the paragraph lists eight and omits 'Interactive Deliverables' (K-interactive-deliverables). This is the same defect, a stale appendix count in this paragraph, that the September review (docs/review-white-paper.md, Finding 1) recorded and fixed once; a later appendix made it stale again.
Why it matters: A count that is wrong teaches the reader not to trust orientation text; it will recur at every appendix change.
Fix: Remove the count: 'The appendices are listed below.' Add 'and a guide to interactive deliverables such as Shiny apps (@sec-interactive)' (use the actual anchor).

### A-open-17
File: analysis/report/preface.qmd
Line: 157
Quote: section on what the tool cannot decide for you.
Severity: minor
Viewpoint: student
Evidence: inspected for 03-team-science (read in full; no such section) and 01-why (has 'Where judgment enters'); inferred for other chapters from a heading grep for 'judg', 'cannot', 'decide', and 'limit' in 08-renv, 09-docker, 13-wrangling, 15-joins, 20-testing, which found no such section (a differently titled section could exist)
Prior: fix for Finding 13 incomplete
Section: 5.6
Problem: The preface says every chapter contains such a section (156-157). The promise is not kept as stated. Similarly, preface:77-79 and 163-165 say every chapter 'closes' or 'ends' with LLM prompts, whereas conventions:92-97 and 00-intro:312-315 place prompts beside the task inside sections (as in 01 and 03). Finding 13 recorded that the preface misdescribed the chapter pattern.
Why it matters: A reader who looks for the promised section and does not find it discounts the preface's other claims.
Fix: 'Every chapter names the decisions its tools cannot make for you.' and 'LLM prompt callouts sit beside the tasks they help with, each with the check that verifies what the model returns.'

### A-open-18
File: analysis/report/preface.qmd
Line: 167
Quote: ADNI MCI prediction) are carried end-to-end, from project
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: fix for Finding 14 incomplete
Section: 5.3
Problem: The preface never mentions HF-HOME, the running study used from 01-why onward, nor the capstone; it presents the two late case studies as the book's thread. Finding 14 recorded the same mismatch.
Why it matters: A self-study reader does not learn that one study carries the book, which is its strongest pedagogical device.
Fix: Replace the bullet with: '**One running study.** HF-HOME, a simulated multi-site trial of home health visits after heart-failure discharge, runs from the first chapter to a capstone that deposits it. Two further case studies (Palmer penguins; ADNI, real data under a use agreement) show the workflow on other data.'

### A-open-19
File: analysis/report/01-why.qmd
Line: 630
Quote: The weighting was a question of correctness, and it only became visible once the analysis could be rebuilt.
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: By the chapter's own taxonomy (@tbl-why-kinds, 112-116), a disputed weighting choice is inferential reproducibility (analyst choices), not correctness. Rogoff and Reinhart defended the weighting as a legitimate choice (their published response, seen in search results, unverified), and the chapter itself calls it 'analyst choices' at 191-192.
Why it matters: The section's point is that reproducibility and correctness differ; mislabeling the example blurs the distinction it teaches.
Fix: 'The weighting was a disputed choice, an inferential question, and it could be argued about only once the analysis could be rebuilt. The omitted countries were simply an error.'

### A-open-20
File: analysis/report/01-why.qmd
Line: 131
Quote: This book uses the NASEM words.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.2
Problem: Immediately after, the book says 'This book is about methods reproducibility' (133) and uses Goodman's 'methods', 'results', and 'inferential' throughout the chapter (149-153, 726-727, answers 786-792). The novice is told one vocabulary and shown another.
Why it matters: Terminology is the chapter's first learning objective.
Fix: 'This book uses Goodman's three kinds when the distinction matters, and otherwise the NASEM pair: reproducible (same data and code) and replicable (new data).'

### A-open-21
File: analysis/report/01-why.qmd
Line: 657
Quote: That is why the book puts @sec-ethics last rather than treating the infrastructure as the goal.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: The ethics chapter is chapter 32 of 35 in the single book, is in week 9 of the core, and is early in Volume 3; 00-intro:82-85 says a print volume may place it earlier. Recorded open in voice-pass-concerns.
Why it matters: Contradictory claims about structure confuse a reader using the book map.
Fix: 'That is why the book treats @sec-ethics as the culmination of the infrastructure rather than as part of it.'

### A-open-22
File: analysis/report/01-why.qmd
Line: 202
Quote: Cases like these led Congress to direct the National Science Foundation to commission the NASEM report
Severity: minor
Viewpoint: referee
Evidence: unverified
Prior: new
Section: 5.5
Problem: The report was mandated by statute (the American Innovation and Competitiveness Act of 2017, from memory, unverified); attributing the mandate to these cases is an inference the citation does not make.
Why it matters: A causal claim about policy history needs its source.
Fix: 'Concern about such failures led Congress, in 2017, to direct the National Science Foundation to commission the NASEM report' with the statute cited, or drop 'Cases like these led' and state only the mandate.

### A-open-23
File: analysis/report/03-team-science.qmd
Line: 942
Quote: With documented justification
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The roles matrix lets the PI unlock a locked record with only 'documented justification', while the data manager needs 'PI or sponsor sign-off'. The chapter's own principle (950-958) is that people with a stake in the result must not be able to change the record; the PI has the largest stake.
Why it matters: Students will reuse this matrix in real studies (exercise 9 asks them to).
Fix: Change the PI cell to 'No; authorizes an unlock that the data manager performs, with the reason logged', and the data manager cell to 'With PI or sponsor authorization, logged'.

### A-open-24
File: analysis/report/03-team-science.qmd
Line: 263
Quote: That decision turned the project into HF-HOME, the randomized trial whose statistical analysis plan (SAP) is the worked example of
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: The narrative jumps from an abstract due next month to a multi-site randomized trial in one sentence, and does not say what happened to the EHR cohort analysis whose deliverables the intake document has just scheduled (226-235). A novice may infer that confounding concerns routinely turn a retrospective request into a trial.
Why it matters: The bridge to the running study should be credible to a PI.
Fix: 'The cohort analysis went ahead as an association, labeled as such. Its second red flag also told Dr. X what the cohort could not deliver, and a year later the same question became HF-HOME, a randomized trial funded to answer it.'

### A-open-25
File: analysis/report/03-team-science.qmd
Line: 579
Quote: Match the verb to the evidence
Severity: minor
Viewpoint: student
Evidence: inspected (_habits.md item 11: 'Lead with the answer, and match the verb to the design.')
Prior: new
Section: 5.6
Problem: Habit 11 is quoted with 'evidence' here and 'design' at 1088 and in _habits.md. Recorded open in voice-pass-concerns.
Why it matters: The habits are numbered so that wording is stable.
Fix: '**Match the verb to the design** (Habit 11).'

### A-open-26
File: analysis/report/03-team-science.qmd
Line: 1058
Quote: For a new two-site trial, draft a roles matrix like
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: Exercise 9 precedes cumulative exercises 7 and 8 (1097, 1116). Recorded open in voice-pass-concerns.
Why it matters: Instructors assign by number.
Fix: Renumber the data-management exercise 7 and the cumulative exercises 8 and 9.

### A-open-27
File: analysis/report/03-team-science.qmd
Line: 22
Quote: The best thing about being a statistician is that you get to play in everyone's backyard.
Severity: minor
Viewpoint: referee
Evidence: unverified (search results, not opened, attribute it to Tukey's 'Sunset Salvo', The American Statistician, 1986; one obituary paraphrases it)
Prior: new
Section: 5.5
Problem: The attribution 'quoted in his New York Times obituary (2000)' is not confirmed; secondary sources point to a 1986 article, and wording varies.
Why it matters: A misattributed epigraph in a chapter on professional standards invites a referee's correction.
Fix: Confirm against Tukey (1986) 'Sunset salvo', The American Statistician 40(1), and cite that if the sentence appears there; otherwise attribute as 'widely attributed' with no source.

### A-open-28
File: analysis/report/copyright.qmd
Line: 22
Quote: Retrieved from <https://rgtlab.org/practicum>.
Severity: minor
Viewpoint: student
Evidence: inspected (`_quarto.yml:32` site-url is https://practicum.rgtlab.org; vol1-about.qmd:5 uses the same)
Prior: new
Section: 5.6
Problem: The recommended citation URL differs from the site URL used everywhere else. Recorded open in voice-pass-concerns. Also 'First draft: Spring 2026' (28) against the preface signature 'Summer 2026' (275).
Why it matters: A citation that points to a different host may break.
Fix: Treat https://practicum.rgtlab.org (the `site-url` in `_quarto.yml`) as canonical and change the two files that diverge from it, `copyright.qmd:22` and `_variables.yml:3`; reconcile the two dates.

### A-open-29
File: analysis/report/00-intro.qmd
Line: 19
Quote: A practicum is a supervised, hands-on course of study.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: fix for Finding 11 incomplete
Section: 5.1
Problem: The introduction opens with a definition, as Finding 11 recorded, and contains no motivating case. It also keeps a hedge the house rules remove: 'is, it appears, part of the learning' (213-215).
Why it matters: The introduction is the second page of the opening the author wants to persuade with.
Fix: Open with three sentences from the 'habits' section (230-235: the join, the package update, the stale file, all running without complaint), then 'A practicum is...'. At 213-215, 'The effort of producing the answer yourself is part of how it is learned' with a citation to the generation-effect or desirable-difficulties literature.

### A-open-30
File: analysis/report/03-team-science.qmd
Line: 378
Quote: the call below is close to a verbatim
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The call is described as 'close to a verbatim transcript of real first calls' (378-379), an unsourced claim about real calls; if literally true it raises a confidentiality question, and if a composite it should say so.
Why it matters: The book teaches calibrated claims (03:1162-1163).
Fix: 'the call below is a composite of first calls of this kind.'

### A-open-31
File: analysis/report/03-team-science.qmd
Line: 1001
Quote: Most trials of HF-HOME's size run their data collection in REDCap
Severity: minor
Viewpoint: referee
Evidence: unverified
Prior: new
Section: 5.5
Problem: Unsourced generalization; industry-sponsored trials of this size commonly use commercial electronic data capture systems, and REDCap's suitability for regulated trials depends on local configuration and validation.
Why it matters: The pharma referee and students heading to industry will meet other systems first.
Fix: 'Many academic trials of HF-HOME's size run their data collection in REDCap...; industry trials more often use commercial electronic data capture systems, which implement the same roles and locks.'

### A-open-32
File: analysis/report/conventions.qmd
Line: 73
Quote: The book uses five kinds, so that each one means one thing.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: Chapters also use 'In this chapter', 'Skip ahead?', and 'Solution' callouts (for example 01-why:54, 84, 148), so readers see eight kinds.
Why it matters: The convention page is a promise the reader checks.
Fix: 'Besides the chapter card, the skip-ahead quiz, and folded solutions, the book uses five kinds of callout, each with one meaning.'

### A-open-33
File: analysis/report/preface.qmd
Line: 56
Quote: The rest of the book is, in effect, the technical answer to it.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: 'it' has no clear antecedent after 'these policies' (55); the paragraph also ends on a pointer to a late, non-core chapter (@sec-federal) rather than on the student's benefit.
Why it matters: Clarity of the preface's central argument.
Fix: 'The rest of the book is the technical answer to these requirements.'

## Notes for the lead

**Motivating-case inventory (prompt 5.1).**

Vividness: high (a named person, a failure, a consequence), medium (concrete but generic), low (abstract assertion). 'Accuracy' records my judgment and how I reached it.

| # | Case | file:line | Discipline | Year | Source cited | Accuracy | Currency | Sourcing | Vividness |
|---|---|---|---|---|---|---|---|---|---|
| 1 | Duke chemosensitivity signatures (Potti); off-by-one gene lists, reversed labels, trials halted | 01-why:3-17, 175-178, 196 | Genomics, oncology trials | 2006 to 2010 | baggerly2009deriving; iom2012omics | Accurate as far as it goes, but omits the 2015 ORI research-misconduct finding (verified, see A-open-04); 'months of forensic reconstruction' exposed the errors but did not halt the trials (unverified) | 16 to 20 years old | Good, primary | High |
| 2 | Reinhart and Rogoff spreadsheet; 2.2 vs -0.1 percent | 01-why:179-192, 197, 629-632 | Macroeconomics | 2010 to 2013 | herndon2014does | Numbers and three-error account match Herndon et al. (search results, unverified); 'correctness' label for weighting is contestable (A-open-19) | 13 to 16 years old | Good, primary | High |
| 3 | Three silent failures: join multiplies rows, package update, stale intermediate | preface:129-135; 00-intro:232-235 | Generic analysis | none | none | Plausible, hypothetical | Durable | None (hypothetical) | Medium |
| 4 | OSTP 2022 public-access memorandum; agencies to implement by end of 2025 | preface:42-47; 01-why:577-578 | Federal policy | 2022 | usshi2022ostp | Substance consistent with the memo (unverified); the bib URL is a generic news index, not the memo (inspected) | Current; now past its deadline, so 'were to implement' needs a status update | Weak URL | Low |
| 5 | NIH DMS Policy since January 2023 | preface:47-49; 01-why:574-577 | Federal policy | 2023 | none in preface | preface overstates scope ('every NIH application'); 01-why states it correctly (verified, A-open-12) | Current | Uncited at point of use | Low |
| 6 | FDA CDISC requirement since 2016 | preface:49-50 | Regulatory, pharma | 2016 | none | Imprecise: applies to studies starting after 17 December 2016 in NDA, BLA, ANDA (unverified, search results) | Current | Uncited | Low |
| 7 | LLMs shift the bottleneck from writing to auditing; agents spread mistakes | preface:58-79; 00-intro:328-350 | AI, software | 2026 | none | Asserted, not evidenced (A-open-08) | Ages fast ('By 2026') | None | Medium |
| 8 | Tooling settled: Quarto, renv replacing packrat, rocker, targets | preface:81-92 | R tooling | 2018 to 2026 | ushey2026renv, boettiger2017rocker, landau2021targets | Partly accurate; 'settled' is undercut by the book's own dated tooling appendix (A-open-05) | Ages ('Until recently') | Tool papers, not evidence of stability | Low |
| 9 | Peer-curriculum survey gaps | preface:94-112 | Education | 2026 | Appendix D | Not checked here (J-cross owns D) | Current | Internal survey | Low |
| 10 | Alumni say CDISC and SAS absence has a cost; SAS a screening filter | preface:114-123 | Pharma careers | none | none | Unverifiable anecdote | Ages | None | Low |
| 11 | Statisticians carry ten or fifteen projects | preface:137-139; 03:780 | Biostatistics practice | 2023 | slade2023team | Citation does not contain a project count (verified, A-open-14) | Current | Misattributed | Low |
| 12 | Dr. X readmission email: immortal time from a post-discharge exposure | 03:3-16, 245-258 | Clinical epidemiology | none | none | Statistically correct | Durable | Hypothetical | High |
| 13 | Program-manager intake call | 03:376-398 | Health services | none | none ('close to a verbatim transcript') | Plausible; sourcing claim unsupported (A-open-30) | Durable | None | High |
| 14 | NASEM report commissioned by Congress after 'cases like these' | 01-why:202-208 | Science policy | 2017 to 2019 | nasem2019reproducibility | Causal attribution unverified (A-open-22) | Current | Partial | Low |
| 15 | Bootstrap without a seed, HF-HOME | 01-why:417-472 | Clinical trial (synthetic) | none | executed chunk | Correct (inspected) | Durable | Executed | Medium |
| 16 | Cost-benefit events: reviewer rerun, unit-conversion bug, new postdoc | 01-why:563-567 | Generic | none | none | Plausible; durations are unsourced | Durable | None | Medium |
| 17 | RStudio restores .RData by default | 01-why:407-415 | R tooling | none | none | Consistent with RStudio defaults (unverified for current release) | May age | None | Medium |
| 18a | 'Done by hand on a Thursday afternoon': undocumented manual steps | 01-why:375-387 | Generic analysis | none | none | Plausible | Durable | None (hypothetical) | High |
| 18b | Dr. X's second email: as-treated subset, chi-square, Friday deadline, spreadsheet by email | 03:326-361 | Clinical trials | none | none | Statistically correct | Durable | Hypothetical | High |
| 18c | t-test for an abstract, listed as second author | 03:731-745 | Authorship ethics | none | ICMJE | Correct against ICMJE criteria (inspected); the scenario does not state that you never saw the abstract, though the answer assumes it | Durable | Partial | Medium |
| 18d | Coordinator asks the statistician to fix a transposed date | 03:1036-1054 | Trial data management | none | none | Correct | Durable | Hypothetical | Medium |
| 18e | Epigraphs: Aristotle, Buckheit and Donoho 1995, Tukey | 00-intro:7-11; 01-why:23-30; 03:22-26 | Philosophy, statistics | c. 350 BCE, 1995, 1986? | inline | Buckheit and Donoho is a standard quotation; Tukey attribution uncertain (A-open-27) | Durable | Partial | Medium |

Summary of the inventory. The opening contains exactly two real, named, documented failure cases (1 and 2), both 13 to 20 years old, both found by outsiders, and neither from clinical trials, epidemiology, machine learning, public health operations, or industry data science. Everything else is policy assertion, hypothetical scenario, or uncited anecdote. No case shows a success (a reproducible analysis that saved time or a career), no case involves code in R or Python, and no case is from the last five years. The first real case arrives only at 01-why:3, after roughly 1,000 source lines of front matter (half-title through part-1) that contain none.

**The skeptical PI's four objections (prompt 5.1).**

**(a) 'This takes time away from methods and the thesis.'** Answered in part at 01-why:554-611 (@tbl-why-cost and exercise 5) and at 03:828-839 ('keep the cost of re-entry low'). The answer is sound in logic but is never costed: the book never says how many hours the core habits take to learn, never names a thesis-specific event (a committee member asks for a rerun; a thesis chapter becomes a paper a year later; the advisor hands the project to the next student), and its table durations ('a week', 'half an hour', 'a month') are unsourced. Add a costed paragraph and thesis rows (A-open-06). Grade: partly met.

**(b) 'I have published for twenty years without Docker or Git.'** Not answered anywhere in the opening. The text comes closest at 01-why:556-560 and then argues self-interest to a reader rather than replying to the PI's own record. The answer the book could give: the PI's care was the control, and it does not transfer to a student or survive the PI's absence; the environment changed (funder sharing mandates, journal reproducibility review, regulators); and the tools make the student's work auditable by the PI, which is a benefit to the PI, not a cost. Grade: not met (A-open-07).

**(c) 'These tools change every year, so the time is wasted.'** Answered by assertion at preface:81-92 ('The tooling finally settled'). The assertion is weak and self-undermining: the book ships an appendix titled 'Tooling as of October 2026', teaches Positron and coding agents that change monthly, and says 'Until recently'. The durable answer is that the concepts are older than the tools (version control, lockfiles, build graphs, containers) and that the book's twelve habits are tool-neutral. Grade: partly met, with the wrong argument (A-open-05).

**(d) 'An LLM will do this for them anyway.'** The best-answered objection. preface:58-79 and 00-intro:328-350 argue that the bottleneck moved to verification, and 01-why:479-510 shows a concrete agent audit. Weaknesses: no evidence is cited, the productivity claim at 00-intro:344-347 is stated as settled, and the strongest reply is never made explicit: an agent can only run, test, and revert code in a project that has a pinned environment, tests, and version control, so the tools are what make agent use safe. Grade: partly met (A-open-08).

**Language the student can use.** Exercise 5 of 01-why (lines 586-600) and its model answer are the only supervisor-facing script, and they require 'events from your own work' that a first-year student does not have (A-open-09). Tone is mostly measured; two places tilt toward condescension to the PI who designed the curriculum (preface:5-11, 'They teach practical data-analysis skill casually') and toward alarm (preface:50-53, the first-year repository claim).

**Framing tension (prompt Section 2), as it appears in the opening.**

Every reader-facing statement of audience in my files names biostatistics only: half-title:3 ('workflows for biostatisticians'), copyright:9 ('A graduate textbook in applied biostatistics'), index:4-6, preface:5 ('Most biostatistics graduate curricula'), preface:19-20, 00-intro:173-178 ('graduate student or early-career biostatistician'), 00-intro:354-363 ('biostatistical data analysis', 'a real biomedical question'), and the title of 03 ('Team Science for Biostatisticians'). Data science MS students and entry-level data science engineers are never named, and none of the motivating cases is from machine learning, product analytics, or data engineering. A data science reader loses the thread at the preface's first sentence and has no signal that Parts II to IV (Git, renv, Docker, Quarto, testing, AI-assisted coding) are written for them too.

Recommendation: **keep the focus and add bridges.** Narrowing the stated audience is honest but discards a reader the material already serves (most of Parts II to V is discipline-neutral). Broadening would require replacing HF-HOME, CDISC, and SAS, which are the book's distinctive strengths. Bridges are cheap: a subtitle that admits the second reader, one paragraph in 'Who this book is for', a reading path for data science readers that marks Part VI optional, and three non-clinical cases in 01-why (A-open-10, A-open-03).

Arithmetic checked by hand (inspected, not executed): 03:569-574, an estimate of 0.6 with 95 percent CI 0.3 to 0.9 gives SE about 0.153, z about 3.9, p below 0.001, as stated; 03:593-599, with residual SD 0.6 and SE 0.153, the 95 percent prediction interval is 7.4 plus or minus 1.96 times 0.62, about 6.2 to 8.6, as stated. Both earlier register entries (Part 6, '03:471-476, 487-490') are fixed. The immortal-time and 'Red flags noted: None' defects of the 03 intake (Part 6) are fixed.

**Other notes.**

- **Persuasion verdict for the opening as a whole: partly met.** The argument is correct and well ordered in 01-why; the front matter (index, preface, introduction) that a reluctant reader meets first contains no documented case. The highest-impact changes are A-open-01, -02, -03, -04, and -07.
- **Duke case (A-open-04).** I verified the ORI finding from the Federal Register notice on PMC. The trial-halting sequence (internal review, resumption, halt after a credential falsification report in 2010) is from memory; K-web should confirm against iom2012omics before the lead keeps that part.
- **Bibliography.** `usshi2022ostp` (references.bib:86-93) points to https://www.whitehouse.gov/ostp/news-updates/, a generic index under a site whose prior-administration content has been moved; the memo itself should be cited by its archived URL. Not opened. J-cross or K-web may want it.
- **Core-path dependency (A-open-15)** overlaps J-cross duty (3); the evidence is the three chapter cards I cite, which J-cross can confirm.
- **Prior items resolved by this read.** voice-pass-concerns: the license conflict in copyright.qmd (now CC BY 4.0 at line 13) is resolved; the 03:784 Slade claim is correct (verified). Part 6: the 03 p-value and prediction-interval defects and the intake's immortal-time defect are fixed.
- **Voice-pass items still open in my files:** preface NIH, FDA, and 'NIH/NSF reproducibility' claims (A-open-12, -13); 03:579 versus 1088 (A-open-25); 01-why:657 (A-open-21); 03:1058 numbering (A-open-26); copyright URL (A-open-28).
- **Aging phrases in my files** (for J-cross's table): preface:25 'in 2026', 33-34 'in 2026', 59 'By 2026', 69 'By 2026', 81 'Until recently', 160 'Students in 2026'; 00-intro:340 'Claude Code'; 01-why:574 'Since 2023'; 03:657 icmje2026.
- **Not checked:** the peer-survey claims (preface:94-112, Appendix D, J-cross); the Buckheit and Donoho and Aristotle epigraph wording; whether RStudio still restores `.RData` by default in its current release (01-why:408); every claim marked unverified above.
- **Web sources opened (3):** https://grants.nih.gov/grants/guide/notice-files/NOT-OD-21-013.html; https://pmc.ncbi.nlm.nih.gov/articles/PMC5019530; https://pmc.ncbi.nlm.nih.gov/articles/PMC10685263/ (all accessed 2026-11-26). A fourth fetch (regulations.justia.com Federal Register copy) returned 403.
