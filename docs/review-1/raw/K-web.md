# Raw report K-web
*2026-11-26 09:35 PST*

## Header
- Agent: K-web
- Files read in full: docs/review-1/raw/BRIEF.md (188 lines), docs/review-1-prompt.md (213 lines), REFACTOR-PLAN.md Part 13 (lines 2989 to 3420)
- Files only inspected: analysis/report/preface.qmd (lines 30 to 180), analysis/report/00-intro.qmd (lines 1 to 100), analysis/report/01-why.qmd (lines 1 to 30, 120 to 265, 565 to 640), analysis/report/04-workstation.qmd (125 to 285), analysis/report/05b-git-teams.qmd (310 to 345), analysis/report/05-git-solo.qmd (160 to 185), analysis/report/08-renv.qmd (400 to 425), analysis/report/09-docker.qmd (45 to 60), analysis/report/18-analysis-plan.qmd (418 to 435), analysis/report/19-cdisc.qmd (105 to 125, 770 to 782, 1020 to 1065, 1250 to 1275), analysis/report/20-testing.qmd (1870 to 1930), analysis/report/25c-federal.qmd (100 to 260), analysis/report/H-tooling.qmd (40 to 110), analysis/report/21-ai-coding.qmd (700 to 725), analysis/report/02b-deidentification.qmd (96 to 104), analysis/report/references.bib (selected entries); diffs of commits 2d65488 and c3afff8 restricted to analysis/report/*.qmd; book-wide greps listed in the sections below
- Code executed: No code executed (book code); read-only shell commands only (grep, sed -n, git show, curl of public web pages and APIs, pdftotext on one downloaded public PDF in the scratchpad)
- Web sources opened: 55 (listed in findings and in the three sections below; all accessed 2026-11-26)

## Chapter summaries
### n/a
- Verdict: K-web owns no chapter files. Its output is the currency checklist, the verification of the opening's motivating cases, and the case bank, given below after the Findings.
- Goals: persuasion n/a; novice access n/a; accuracy and currency see findings; course and self-study n/a
- Strengths to keep: the dated 'as of' tables and callouts in 25c-federal.qmd and H-tooling.qmd are the right mechanism for resisting aging; most volatile claims checked in October (R Consortium pilots, ICMJE 2026, NOT-OD-25-132, FDA AI draft guidance, the checkout SHA) are still correct today.

## Findings

### K-web-01
File: analysis/report/preface.qmd
Line: 47
Quote: Since January 2023, every NIH application has carried a Data Management and Sharing Plan that becomes a term of the award.
Severity: major
Viewpoint: referee
Evidence: verified (https://grants.nih.gov/grants/guide/notice-files/NOT-OD-21-013.html, accessed 2026-11-26)
Prior: new
Section: 5.5
Problem: The NIH Data Management and Sharing Policy applies only to research that generates scientific data. NOT-OD-21-013 states that it 'does not apply to research and other activities that do not generate scientific data' (training, infrastructure, non-research). The preface says 'every NIH application'. The book's own 01-why.qmd:574 to 576 and 25c-federal.qmd:113 state the scope correctly, so the preface contradicts the book.
Why it matters: The preface is the first place a skeptical PI or a referee checks a factual claim; an overstatement here invites the reader to discount the rest of the 'why now' argument.
Fix: 'Since January 2023, every NIH application for research that generates scientific data has carried a Data Management and Sharing Plan, and the approved plan becomes a term of the award.'

### K-web-02
File: analysis/report/preface.qmd
Line: 44
Quote: directs every federal research funder to require immediate public access to publications and to the data underlying them.
Severity: major
Viewpoint: PI
Evidence: verified (https://www.aip.org/fyi/scholarly-publishing-costs-under-scrutiny-by-trump-administration, AIP FYI of 2026-05-20, accessed 2026-11-26; https://casrai.org/news/federal-public-access-mandate-beyond-nih-2026, accessed 2026-11-26). Secondary sources only: no primary OSTP document on a repeal was found.
Prior: new
Section: 5.4
Problem: AIP FYI (May 2026) reports that 'OSTP is now apparently in the process of repealing the Nelson memo'; the January 2026 appropriations joint explanatory statement asked OSTP to report on its 'process of repealing' the memo, and the House FY2027 Commerce-Justice-Science report 'recognizes that OSTP is in the process of repealing' it and asks NSF to pause new public-access policies. The preface presents the memo as the settled foundation of the 'requirement' argument with no caveat. The same issue affects 25c-federal.qmd:126 to 128, whose footnote says trade-press reports that OSTP 'may reconsider the zero-embargo requirement were unconfirmed'; the reports are now of a repeal process, cited in congressional report language. Agency policies already in force (NIH, accepted on or after 2025-07-01, verified at https://grants.nih.gov/policy-and-compliance/policy-topics/public-access) remain binding.
Why it matters: The preface's first argument to a skeptical PI rests on federal mandates. If the PI knows the memo is being repealed and the book does not, the argument loses credibility; the durable part of the argument is the agency policies, which do not depend on the memo's survival.
Fix: Rest the argument on agency policies in force: 'NIH's 2024 Public Access Policy requires accepted manuscripts to be public on publication, without embargo, for manuscripts accepted on or after 1 July 2025, and NIH's data-sharing policy has applied since January 2023. These implement a 2022 White House memorandum whose future was under review in 2026; the agency policies remain in force.' Update the 25c footnote to cite the appropriations language and record the date checked.

### K-web-03
File: analysis/report/preface.qmd
Line: 48
Quote: The FDA has required CDISC-conformant submissions since 2016.
Severity: minor
Viewpoint: referee
Evidence: unverified (FDA documents seen only in search results, not opened; https://www.fda.gov/industry/fda-data-standards-advisory-board/study-data-standards-resources was opened but does not state the dates)
Prior: new
Section: 5.5
Problem: FDA materials in search results give the requirement as applying to NDA, BLA, and ANDA studies that started after 17 December 2016, and to commercial IND studies after 17 December 2017, with non-commercial INDs exempt. 'Submissions since 2016' implies that all submissions from 2016 were covered. 19-cdisc.qmd:110 has the same compression ('Since December 2016 ... for new drug applications (NDAs) and biologics license applications (BLAs)').
Why it matters: A pharma referee will read this as imprecise; it is easily fixed.
Fix: 'For studies starting after December 2016, the FDA has required study data in CDISC standards in most marketing applications (NDAs, BLAs, ANDAs), and for commercial INDs a year later.' Confirm against the current Study Data Technical Conformance Guide before printing.

### K-web-04
File: analysis/report/01-why.qmd
Line: 202
Quote: Cases like these led Congress to direct the National Science Foundation to commission the NASEM report
Severity: minor
Viewpoint: referee
Evidence: verified (https://www.nationalacademies.org/publications/25303, accessed 2026-11-26)
Prior: new
Section: 5.5
Problem: The NASEM page says the study was mandated by Congress and funded by NSF; it does not attribute the mandate to the Duke or Reinhart and Rogoff cases, neither of which appears there. 'Cases like these led' is a causal claim the source does not make.
Why it matters: The opening argues for evidence discipline; an unsupported causal link in it is the kind of claim a skeptical reader will test.
Fix: 'Growing concern about irreproducible results led Congress, in 2017, to direct the National Science Foundation to commission the NASEM report.' (Confirm the American Innovation and Competitiveness Act citation from the report's preface before adding the year.)

### K-web-05
File: analysis/report/01-why.qmd
Line: 14
Quote: The trials were halted in 2010 and the papers retracted [@iom2012omics].
Severity: major
Viewpoint: PI
Evidence: verified (https://grants.nih.gov/grants/guide/notice-files/NOT-OD-16-021.html, accessed 2026-11-26; https://arxiv.org/abs/1010.1092, accessed 2026-11-26)
Prior: new
Section: 5.1
Problem: The account is accurate as far as it goes (Baggerly and Coombes's abstract confirms 'the most common errors are simple (e.g., row or column offsets)'), but it omits that the Office of Research Integrity later found that the lead investigator 'engaged in research misconduct by including false research data' and 'altered data sets to improve the accuracy of predictors' (NIH notice released 16 November 2015). The chapter presents the case purely as honest error that reproducibility infrastructure would have caught.
Why it matters: Many PIs know the Duke case as a fraud case. Presenting it only as an error case lets a skeptic dismiss the lesson ('that was misconduct, not workflow'). Stating both makes the argument stronger: transparent code and data would have exposed the errors and the falsification sooner.
Fix: Add after the retraction sentence: 'In 2015 the federal Office of Research Integrity found that the lead investigator had also included false data. Errors and falsification were both hidden by the same thing, an analysis no one outside the lab could rerun.' Cite the ORI or NIH notice.

### K-web-06
File: analysis/report/04-workstation.qmd
Line: 231
Quote: Install **Rtools** as well. Its version must match R's minor version (Rtools44 for R 4.4)
Severity: major
Viewpoint: student
Evidence: verified (https://cran.r-project.org/bin/windows/Rtools/ and https://cran.r-project.org/bin/windows/Rtools/rtools45/rtools.html, accessed 2026-11-26; https://cran.r-project.org/src/base/R-4/, accessed 2026-11-26)
Prior: new
Section: 5.4
Problem: The current R release is 4.6.2 (29 October 2026). CRAN's Rtools index lists no Rtools46; the Rtools45 page states that 'Rtools45 is currently used for R 4.5 and later, including the development version of R, to become R 4.7.0.' The rule 'must match R's minor version' is false for the R a Windows student will install today, and the example (Rtools44 for R 4.4) is two minor versions old.
Why it matters: A Windows novice following the rule will search for 'Rtools46', fail to find it, and stall at the first setup step.
Fix: 'Install **Rtools** as well, choosing the version that CRAN's Rtools page lists for your R version (as of November 2026, Rtools45 serves R 4.5 and 4.6). It is needed whenever a package has to be compiled from source.'

### K-web-07
File: analysis/report/20-testing.qmd
Line: 1873
Quote: **Pin actions by commit, not by tag.** `uses: actions/checkout@v4` names a tag
Severity: major
Viewpoint: referee
Evidence: verified (https://github.blog/changelog/2026-10-28-github-actions-workflow-lockfiles-are-generally-available/, https://github.blog/changelog/2026-09-23-node-20-is-no-longer-available-in-github-actions, https://api.github.com/repos/actions/checkout/releases, https://raw.githubusercontent.com/actions/checkout/v4.4.0/action.yml, https://api.github.com/repos/actions/checkout/git/ref/tags/v4.4.0, all accessed 2026-11-26)
Prior: new
Section: 5.4
Problem: Three developments since the October check. (1) GitHub made workflow dependency lockfiles generally available on 28 October 2026 (`.github/workflows/actions.lock`, generated with the `gh actions-lock` extension); they let a workflow keep readable tags while the runner executes the locked commits, and they also lock transitive dependencies of composite actions, which hand-written SHA pins do not. The section teaches only manual SHA pinning plus Dependabot. (2) `actions/checkout` is now at v7 (v7.0.0, 18 June 2026; v7.0.1, 20 July 2026). The book's pinned example, v4.4.0 (SHA 11d5960a... verified correct), still declares `using: node20`, and GitHub's 23 September 2026 changelog says Node 20 'is no longer available on GitHub Actions runners' and that workflows should move to 'the newest action versions that support Node 24'. (3) The same `@v4` tag appears in the book's working workflows at 20-testing.qmd:1296 and 1520 and 23-penguins.qmd:950. Whether v4 still runs under forced Node 24 was not established from the changelog (unverified). Separately, `r-lib/actions/setup-r@v2` already declares node24 (verified), so the r-lib lines are current.
Why it matters: A data science engineer reader will meet lockfiles in practice now; a referee will see a two-major-versions-old pin on a removed runtime in the book's security section.
Fix: Update all `actions/checkout@v4` to the current major with its SHA, dated. Add a short paragraph after the SHA-pinning table: 'Since October 2026, GitHub can lock workflow dependencies for you: `gh actions-lock` writes `.github/workflows/actions.lock`, which pins each action and the actions it calls, while the workflow keeps readable tags. Commit and review the lockfile as you would `renv.lock`.' The analogy to `renv.lock` is a teaching gain.

### K-web-08
File: analysis/report/25c-federal.qmd
Line: 217
Quote: legislative package (sometimes called the 'AI Omnibus') was in negotiation during 2026 to delay parts of the high-risk-system timeline.
Severity: major
Viewpoint: referee
Evidence: verified (https://www.lewissilkin.com/insights/2026/07/27/the-digital-omnibus-on-ai-enters-into-force-today-102nedo, accessed 2026-11-26; secondary, law-firm summary; EUR-Lex returned an empty page to both WebFetch and curl, so the Official Journal text was not opened)
Prior: new
Section: 5.4
Problem: The Digital Omnibus on AI was published in the Official Journal on 24 July 2026 (OJ L 2026/1744) and entered into force on 27 July 2026. It moved Annex III high-risk obligations from 2 August 2026 to 2 December 2027 and Annex I (product-embedded) obligations to 2 August 2028. Most Article 50 transparency duties still applied from 2 August 2026, with a grace period to 2 December 2026 for synthetic-content marking by systems already on the market. The box (lines 211 to 225) still says the package was in negotiation and that adoption is 'Unverified as of this writing'.
Why it matters: The book tells readers to name the applicable AI rule in a protocol or DMSP; the date it leaves them to look up is now settled and different from the one the box prints (2 August 2026).
Fix: Replace lines 215 to 225 with: 'Transparency duties under Article 50 applied from 2 August 2026. The Digital Omnibus on AI (published 24 July 2026, in force 27 July 2026) moved high-risk obligations to 2 December 2027 for Annex III systems, such as clinical decision support, and to 2 August 2028 for AI embedded in regulated products such as medical devices.' Confirm the OJ reference on EUR-Lex before printing and date the box.

### K-web-09
File: analysis/report/19-cdisc.qmd
Line: 1259
Quote: writing, Annex 2 of E6(R3) is on a later timetable; check the ICH database for the current status before citing a date for it.
Severity: minor
Viewpoint: referee
Evidence: verified (https://www.ema.europa.eu/en/scientific-guidelines/ich-e6-good-clinical-practice, accessed 2026-11-26)
Prior: new
Section: 5.4
Problem: E6(R3) Annex 2 reached ICH Step 4 on 3 June 2026; CHMP adopted it on 25 June 2026; it takes effect in the EU on 15 January 2027. The principles and Annex 1 date (23 July 2025) printed in the book is correct.
Why it matters: Annex 2 covers decentralized and pragmatic trial elements and real-world data sources, which touch exactly the data pipelines the book teaches; a pharma reader will expect the date.
Fix: 'Annex 2 reached Step 4 on 3 June 2026 and takes effect in the EU on 15 January 2027 (as of 2026-11).'

### K-web-10
File: analysis/report/09-docker.qmd
Line: 50
Quote: **You'll need.** @sec-renv for the lockfile, and Docker Desktop (or Docker Engine on Linux) installed.
Severity: major
Viewpoint: student
Evidence: verified (https://docs.docker.com/subscription/desktop-license/, accessed 2026-11-26); 'not covered' established by grep of 09-docker.qmd for licen, subscription, admin, Podman, Colima, Rancher, OrbStack (no hits)
Prior: new
Section: 5.4
Problem: Docker Desktop is free only for organizations with 'fewer than 250 employees AND less than $10 million in annual revenue', personal use, education, and non-commercial open source. The chapter never mentions this. An entry-level data science engineer at a large company, which is part of the stated audience, needs a paid subscription or an alternative runtime. Installing Docker Desktop also normally needs administrator rights, which managed laptops lack.
Why it matters: The reader either violates a license unknowingly or is blocked with no stated alternative.
Fix: Add a footnote at line 50: 'Docker Desktop is free for education, personal use, and small organizations; employees of larger companies need a paid subscription (terms as of 2026-11). Free alternatives that run the same Dockerfiles include Docker Engine on Linux and WSL, Podman, and Colima on macOS. Installing any of them usually needs administrator rights; on a managed laptop, ask IT first or use a cloud development environment.'

### K-web-11
File: analysis/report/02b-deidentification.qmd
Line: 100
Quote: The principles transfer to the European General Data Protection Regulation (GDPR) and other regimes, though the specific rules differ.
Severity: minor
Viewpoint: student
Evidence: verified (https://www.atg.wa.gov/protecting-washingtonians-personal-health-data-and-privacy, accessed 2026-11-26); 'not covered' by grep for CCPA, CPRA, state privacy, consumer health data, Washington (no hits book-wide)
Prior: new
Section: 5.4
Problem: The book treats health-data privacy as HIPAA plus a nod to GDPR. US state law now regulates health data outside HIPAA: Washington's My Health My Data Act, described by the state attorney general as 'the first privacy-focused law in the country to protect personal health data that falls outside the ambit of' HIPAA, applied to most regulated entities from 31 March 2024 and carries a private right of action. HIPAA de-identification does not exempt data held by an entity HIPAA does not cover.
Why it matters: Data science engineers at consumer health, wearable, and app companies, part of the stated audience, work with health data HIPAA does not cover; the chapter's implied reassurance ('de-identified data fall outside the Rule's restrictions') does not apply to them.
Fix: Add two sentences: 'HIPAA governs covered entities and their business associates. Health data held by others, such as app and wearable companies, can fall under state consumer-health privacy laws instead, for example Washington's My Health My Data Act (2023), which HIPAA de-identification does not satisfy. Ask counsel which regime applies before assuming HIPAA's pathways.'

### K-web-12
File: analysis/report/25c-federal.qmd
Line: 200
Quote: An application substantially generated by AI, rather than lightly edited with AI assistance, is not treated as the applicant's original work.
Severity: minor
Viewpoint: PI
Evidence: verified (https://grants.nih.gov/grants/guide/notice-files/NOT-OD-25-132.html, accessed 2026-11-26)
Prior: new
Section: 5.5
Problem: The notice's operative wording is stronger: 'NIH will not consider applications that are either substantially developed by AI', including applications with sections substantially developed by AI, and post-award detection can be referred to the Office of Research Integrity. 'Not treated as original work' understates the consequence (the application is not considered). The notice also caps each PI at six new, renewal, resubmission, or revision applications per calendar year, which the book omits. Dates (released 17 July 2025; applications received on or after 25 September 2025) are correct.
Why it matters: A PI reading this will underestimate the consequence of AI-drafted grant text.
Fix: 'NIH will not consider an application substantially developed by AI, in whole or in any section; light editing with AI assistance is not barred. The same notice limits each PI to six applications per calendar year.'

### K-web-13
File: analysis/report/25c-federal.qmd
Line: 177
Quote: As of this writing the guidance has not been finalized.
Severity: minor
Viewpoint: referee
Evidence: verified (https://www.fda.gov/regulatory-information/search-fda-guidance-documents/considerations-use-artificial-intelligence-support-regulatory-decision-making-drug-and-biological and https://www.fda.gov/about-fda/center-drug-evaluation-and-research-cder/artificial-intelligence-drug-development, accessed 2026-11-26)
Prior: new
Section: 5.4
Problem: The claim is still correct (the FDA database lists the January 2025 guidance as 'Draft', docket FDA-2024-D-4689). The box omits a related January 2026 item that FDA's AI page lists: 'Guiding Principles of Good AI Practice in Drug Development', ten principles developed by CDER and CBER with the EMA. That is the only joint FDA and EMA AI document a pharma statistician is likely to be asked about.
Why it matters: The box claims to cover the AI regulatory fronts touching analysis; a pharma referee will notice the omission.
Fix: Add one sentence: 'In January 2026 the FDA and the EMA jointly published ten guiding principles of good AI practice in drug development; they are principles, not binding guidance.'

## Section 1. Currency checklist (as of 2026-11-26)

All URLs accessed 2026-11-26. 'Book claim' locations come from grep of analysis/report/.

| Item | Current state (source) | Book claim (file:line) | Verdict |
|---|---|---|---|
| R release | R 4.6.2, 2026-10-29 (https://cran.r-project.org/src/base/R-4/) | 'R 4.4+' preface.qmd:187; 'Prints R 4.4 or later' 04-workstation.qmd:670; examples pin rocker/r-ver:4.4.0 in 09-docker.qmd and 4.6.1 in 12b-acquisition.qmd:405 | current as a minimum; pinned 4.4.0 examples are deliberate and acceptable; consider raising the stated minimum to 4.5 |
| Rtools | Rtools45 serves R 4.5 and later (https://cran.r-project.org/bin/windows/Rtools/rtools45/rtools.html) | 'must match R's minor version (Rtools44 for R 4.4)' 04-workstation.qmd:231 | wrong (K-web-06) |
| Quarto | v1.11.9, 2026-10-30 (https://api.github.com/repos/quarto-dev/quarto-cli/releases/latest) | 'quarto-required: ">= 1.5.55"' 04-workstation.qmd:311; no version stated in prose | current (no version-dependent claim found) |
| Positron | 2026.11.1-4, 2026-11-09, not prerelease (https://api.github.com/repos/posit-dev/positron/releases/latest) | 'As of 2026-10, Positron has stable releases' 04-workstation.qmd:141 | current |
| RStudio | not checked | 04-workstation.qmd table | not verified |
| renv | 1.3.1, 2026-10-06 (https://cran.r-project.org/web/packages/renv/index.html) | no version claims beyond 'dplyr 1.1.4' in a tag message 08-renv.qmd:579 | current |
| rig | v0.11.1, 2026-10-26 (https://api.github.com/repos/r-lib/rig/releases/latest) | install guidance 04-workstation.qmd:229 | current |
| pak | 0.11.2, 2026-11-07 (https://cran.r-project.org/web/packages/pak/index.html) | no version claim | current |
| Posit Package Manager | dated-snapshot URL pattern (not opened) | 08-renv.qmd:415, footnote 'as of 2026-10' | not verified (no fetch); dated footnote is appropriate |
| Docker Desktop | free only below 250 employees and $10M revenue, or for personal, education, non-commercial OSS use (https://docs.docker.com/subscription/desktop-license/) | 09-docker.qmd:50 | not covered (K-web-10) |
| rocker images | not checked | rocker/r-ver:4.4.0 throughout 09-docker.qmd | not verified; pins are deliberate |
| targets | 1.12.1, 2026-11-19 (https://cran.r-project.org/web/packages/targets/index.html) | no version claim | current |
| devcontainers | n/a | G-instructor-guide.qmd:239 says devcontainers were not added | not covered (by decision) |
| DuckDB and Parquet | DuckDB v2.0.1, 2026-11-20 (https://api.github.com/repos/duckdb/duckdb/releases/latest) | 15b-databases.qmd:781 to 823, no version claim | current; note DuckDB reached 2.0, which the book does not need to mention |
| GitHub Actions pinning | lockfiles GA 2026-10-28; actions/checkout at v7; Node 20 removed from runners 2026-09-23 (URLs in K-web-07) | 20-testing.qmd:1873 to 1930; @v4 at 20-testing.qmd:1296, 1520; 23-penguins.qmd:950 | stale (K-web-07) |
| checkout v4.4.0 SHA | 11d5960a326750d5838078e36cf38b85af677262 (https://api.github.com/repos/actions/checkout/git/ref/tags/v4.4.0) | 20-testing.qmd:1920 | correct but stale major version |
| r-lib/actions v2 | setup-r declares node24 (https://raw.githubusercontent.com/r-lib/actions/v2/setup-r/action.yml) | 20-testing.qmd:1297 | current |
| SHA-pinning policy | org and repo policy can require full-SHA pins since 2025-08-15 (search result for https://github.blog/changelog/2025-08-15-github-actions-policy-now-supports-blocking-and-sha-pinning-actions/; not opened) | not mentioned | not covered (minor; mention beside lockfiles) |
| Branch protection and rulesets | protected-branch restrictions on Free plans apply to public repositories; Team and Enterprise for all (https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches) | 05b-git-teams.qmd:315 to 327 | current (consistent) |
| Secret scanning, push protection | push protection for users is enabled by default and blocks secrets pushed to public repositories (https://docs.github.com/en/code-security/secret-scanning/introduction/about-push-protection) | only gitleaks taught, 05-git-solo.qmd:170 | not covered (minor; one sentence would tell students GitHub already blocks some pushes) |
| pre-commit | not checked | 20-testing.qmd:882 to 940 | not verified |
| NIH DMS policy | effective 2023-01-25; applies to research generating scientific data (https://grants.nih.gov/grants/guide/notice-files/NOT-OD-21-013.html) | correct at 25c-federal.qmd:113 and 01-why.qmd:574; overstated at preface.qmd:47 | current in 25c; wrong in preface (K-web-01) |
| NIH Public Access Policy | accepted on or after 2025-07-01, no embargo (https://grants.nih.gov/policy-and-compliance/policy-topics/public-access) | 25c-federal.qmd:114, 244 to 252 | current |
| OSTP 2022 memo | repeal reported in process (AIP FYI 2026-05-20; appropriations language) | preface.qmd:42 to 47; 25c-federal.qmd:112, 126 | stale (K-web-02) |
| NSF public access | reported effective 2026-01-22 (CASRAI, secondary; not checked at NSF) | 25c-federal.qmd:116, no date | not covered; unverified |
| HIPAA de-identification guidance | HHS page returned 403 to both fetchers | 02b-deidentification.qmd:163 cites hhs2012deident | not verified (could not open) |
| State privacy laws | Washington My Health My Data Act, in force 2024 (https://www.atg.wa.gov/protecting-washingtonians-personal-health-data-and-privacy) | absent | not covered (K-web-11) |
| FDA data standards | Dataset-JSON under evaluation as XPT replacement, no acceptance decision (https://www.fda.gov/industry/fda-data-standards-advisory-board/study-data-standards-resources) | 19-cdisc.qmd:110, 776 (XPT required) | current; requirement-date wording needs caveat (K-web-03) |
| R-based submissions | Submissions WG site lists Pilot 5 as 2025 to 2026 and new Pilots 6 and 7 as ongoing from 2026 (https://rconsortium.github.io/submissions-wg/) | 19-cdisc.qmd:1020 to 1060 | Pilots 1 to 4 consistent; Pilot 5 outcome could not be verified; Pilots 6 and 7 not mentioned (minor) |
| riskmetric and val.meter | not re-checked | 19-cdisc.qmd:1042 | not verified this pass |
| ICH E9(R1) | unchanged since 2019 (not opened) | 18-analysis-plan.qmd:230 | current (inferred) |
| ICH E6(R3) | principles and Annex 1 EU effective 2025-07-23; Annex 2 Step 4 2026-06-03, EU effective 2027-01-15 (https://www.ema.europa.eu/en/scientific-guidelines/ich-e6-good-clinical-practice) | 19-cdisc.qmd:1252 to 1260 | stale for Annex 2 (K-web-09) |
| ICH M11 | Step 4 19 November 2025 (search results only, PMDA and Swissmedic; not opened) | 18-analysis-plan.qmd:426 | current (unverified) |
| EU AI Act | Digital Omnibus in force 2026-07-27; Annex III high-risk to 2027-12-02; Annex I to 2028-08-02 (Lewis Silkin summary) | 25c-federal.qmd:211 to 225 | stale (K-web-08) |
| FDA AI credibility guidance | still Draft, docket FDA-2024-D-4689 (FDA guidance database) | 25c-federal.qmd:166 to 184 | current; FDA and EMA January 2026 principles not covered (K-web-13) |
| ICMJE | January 2026 update; Section V 'Use of Artificial Intelligence in Publishing'; 'Authors should not list or cite AI ... as an author' (https://www.icmje.org/recommendations/ and https://www.icmje.org/recommendations/browse/artificial-intelligence/) | 25c-federal.qmd:186 to 194; 21-ai-coding.qmd:803 to 806 | current |
| NIH applicant AI rule | NOT-OD-25-132 (https://grants.nih.gov/grants/guide/notice-files/NOT-OD-25-132.html) | 25c-federal.qmd:196 to 203 | current dates; wording understated (K-web-12) |
| NIH reviewer AI rule | NOT-OD-23-149, released 2023-06-23, prohibits reviewers from using LLMs on applications (https://grants.nih.gov/grants/guide/notice-files/NOT-OD-23-149.html) | 25c-federal.qmd:204 to 209 says 'not re-verified for this edition' | current; the 'not re-verified' hedge can now be removed |
| ellmer | 0.5.2, 2026-11-10 (CRAN) | H-tooling.qmd:26 to 71 | current (no version-dependent claim) |
| btw | 1.5.0, 2026-09-09 (CRAN) | H-tooling.qmd:112 to 134 | current |
| Anthropic model ID in H-tooling | 'claude-opus-5-5' is a current API ID, retirement not sooner than 2027-09-22 (https://platform.claude.com/docs/en/about-claude/models/overview) | H-tooling.qmd:44 | current |
| Coding agents named | Claude Code, Codex CLI, Gemini CLI, Copilot CLI, Cursor, Positron Assistant (not individually checked) | H-tooling.qmd:99 to 103 | not verified individually; dated 'as of October 2026', appropriate |
| Institutional LLM data-governance rules | n/a (institution-specific) | 21-ai-coding.qmd governance section | not checked |

Aging phrases noticed while checking (J-cross owns the book-wide table): 'By 2026' twice in preface.qmd:59 and 69; 'Students in 2026' preface.qmd:160; 'Until recently' preface.qmd:81; 'necessary in 2026' preface.qmd:34. Suggest 'in the mid-2020s' or tying each to the edition date.

## Section 2. Motivating cases in the opening

| Case or claim | file:line | Primary source checked | Verdict |
|---|---|---|---|
| Duke genomics: 2006 signatures, three trials, Baggerly and Coombes found row offsets and reversed labels | 01-why.qmd:3 to 16 | Baggerly and Coombes 2009 abstract (https://arxiv.org/abs/1010.1092): 'the most common errors are simple (e.g., row or column offsets)' and patients 'are currently being allocated to treatment arms' on the results | correct; needs a caveat on the 2015 misconduct finding (K-web-05) |
| Duke: trials halted 2010, papers retracted | 01-why.qmd:14 | IOM 2012 report (DOI 10.17226/13297, metadata only); NIH notice NOT-OD-16-021 | correct (halting and retraction dates from IOM not opened in text; inferred) |
| Baggerly and Coombes's 'simple errors are common' summary | 01-why.qmd:175 to 178 | same arXiv abstract | correct, close paraphrase |
| Reinhart and Rogoff: 90 percent threshold; Herndon's class assignment; five countries omitted; selective exclusion; unconventional weighting; 2.2 not -0.1 | 01-why.qmd:179 to 192 | PERI working paper abstract (https://peri.umass.edu/publication/item/526-does-high-public-debt-consistently-stifle-economic-growth-a-critique-of-reinhart-and-rogoff): 'coding errors, selective exclusion of available data, and unconventional weighting'; 'actually 2.2 percent', not '-0.1' | correct. The claim that 'most of the gap came from analyst choices' is consistent with the paper's decomposition as I recall it, but the decomposition was not opened (unverified) |
| NASEM report commissioned because of 'cases like these' | 01-why.qmd:202 | NASEM publication page | needs caveat (K-web-04) |
| NASEM vocabulary (reproducibility vs replicability) | 01-why.qmd:126 to 133 | not opened | could not verify this pass (widely known; inferred correct) |
| Buckheit and Donoho epigraph | 01-why.qmd:24 to 30 | WaveLab PDF (https://web.stanford.edu/dept/statistics/cgi-bin/donoho/wp-content/uploads/2018/08/wavelab.pdf) | correct verbatim; the paper introduces it as a distillation of 'Claerbout's insight'. Optional caveat: 'after Jon Claerbout' |
| OSTP 2022 memo, implementation by end of 2025 | preface.qmd:42 to 47; 01-why.qmd:577 | AIP FYI 2026-05-20; CASRAI | needs caveat (K-web-02) |
| NIH DMSP since January 2023 | preface.qmd:47; 01-why.qmd:574 | NOT-OD-21-013 | wrong in preface (K-web-01); correct in 01-why |
| FDA CDISC since 2016 | preface.qmd:48 | FDA documents seen in search only | needs caveat (K-web-03) |
| renv replaced packrat; rocker; targets | preface.qmd:83 to 88 | not opened | could not verify (low risk) |
| 'ten or fifteen simultaneous projects' [@slade2023team] | preface.qmd:138 | not opened | could not verify; the A-open agent or the lead should confirm Slade et al. 2023 says this |

Observation for 5.1: the opening has exactly two named cases, both from 2006 to 2013, both from genomics and macroeconomics, and neither from data science, machine learning, or industry. The case bank below supplies newer and more varied cases; the strongest additions for the opening are B1 (PHE spreadsheet, 2020), B5 (JAMA retraction for a reversed group coding, 2019, a biostatistics case), B8 (74 percent of R files in Dataverse fail to run, 2022), and B13 (OS-dependent file ordering changed published results, 2019).

## Section 3. Case bank

All accessed 2026-11-26. 'Verified' means I opened the primary page or its abstract (via the publisher, arXiv, OpenAlex, or Europe PMC) and confirmed the summary; Crossref metadata (title, journal, year) was confirmed for every DOI below.

| ID | Case (discipline, year) | One-line summary | Lesson for the book's habits | Primary citation | Status |
|---|---|---|---|---|---|
| B1 | Public Health England COVID-19 case reporting (public health, 2020) | 15,841 positive cases from 25 September to 2 October were omitted because 'some files containing positive test results exceeded the maximum file size' of the loading process | A silent truncation in a manual file pipeline; row-count assertions on every load make it loud (habit: make silent failures loud) | https://www.gov.uk/government/news/phe-statement-on-delayed-reporting-of-covid-19-cases | verified (official statement does not name Excel; the Excel detail is press-reported) |
| B2 | Gene names converted by spreadsheets (genomics, 2016) | About one-fifth of papers with supplementary Excel gene lists contained gene names silently converted to dates or numbers | Never let a spreadsheet touch analysis data; read with typed column specifications | Ziemann, Eren, El-Osta, Genome Biology 2016, doi:10.1186/s13059-016-1044-7 | verified |
| B3 | Longevity GWAS retraction (genomics, 2010 to 2011) | A Science GWAS claiming 77 percent accuracy in predicting exceptional longevity was retracted | Batch and platform artifacts masquerade as signal; record data provenance and processing environment | Sebastiani et al., Science 2010, doi:10.1126/science.1190532; retraction doi:10.1126/science.333.6041.404-a | verified as retracted (OpenAlex is_retracted true); the reason (genotyping-platform artifacts) is from memory, unverified |
| B4 | Surgisphere COVID-19 database (clinical epidemiology, 2020) | Lancet and NEJM papers built on a commercial registry whose data could not be audited were retracted within weeks | Data provenance and the right to audit are preconditions of analysis, not afterthoughts | Lancet retraction doi:10.1016/S0140-6736(20)31324-6; NEJM doi:10.1056/NEJMoa2007621 | verified (both retractions confirmed by Crossref and OpenAlex) |
| B5 | JAMA COPD self-management trial (clinical trials, 2019) | A 'programming error ... in a file used for preparation of the analytic data sets' produced 'a reversed coding of the study groups'; the paper was retracted and replaced with the opposite conclusion | The biostatistician's nightmare case; an assertion that arm labels match the randomization file, and double programming, catch it | Aboumatar et al., Notice of Retraction and Replacement, JAMA 2019, doi:10.1001/jama.2019.11954 | verified |
| B6 | Many Analysts, One Data Set (psychology, 2018) | 29 teams analyzed the same data on referee red cards; odds ratios ranged from 0.89 to 2.93, and 20 of 29 found a significant effect | Inferential reproducibility; pre-specification and a sensitivity grid (chapters 18, 25b) | Silberzahn et al., AMPPS 2018, doi:10.1177/2515245917747646 | verified |
| B7 | Reproducibility Project: Psychology (psychology, 2015) | Of 100 replications, 36 percent had significant results versus 97 percent of originals; effects were about half as large | Replicability differs from reproducibility; the book's Table of kinds (01-why) maps onto it | Open Science Collaboration, Science 2015, doi:10.1126/science.aac4716 | verified |
| B8 | R code in Harvard Dataverse (cross-disciplinary, 2022) | Of over 9,000 R files in published replication packages, 74 percent failed on first execution and 56 percent after automated cleaning | The single most persuasive statistic for an R audience; renv, a run-from-clean script, and CI fix most failure modes | Trisovic et al., Scientific Data 2022, doi:10.1038/s41597-022-01143-6 | verified |
| B9 | Mandatory open data at Cognition (psychology, 2018) | After the policy, 78 percent of articles had data statements, but only 62 percent of shared data were reusable, and many values could not be reproduced without author help | Sharing data is not sharing an analysis; the compendium is the unit | Hardwicke et al., Royal Society Open Science 2018, doi:10.1098/rsos.180448 | verified |
| B10 | Leakage in machine-learning-based science (ML, 2023) | Leakage was found in 17 fields affecting 294 papers; in civil-war prediction, corrected complex models did no better than logistic regression | Data science reader's case: a pipeline that separates training and test data by construction (targets) prevents it | Kapoor and Narayanan, Patterns 2023, doi:10.1016/j.patter.2023.100804 | verified |
| B11 | Epic Sepsis Model external validation (industry ML, 2021) | A proprietary sepsis model deployed at hundreds of US hospitals was externally validated on 38,455 hospitalizations and performed far below its reported accuracy | Vendor models need independent validation; closed code prevents it | Wong et al., JAMA Internal Medicine 2021, doi:10.1001/jamainternmed.2021.2626 | verified (scope from abstract; performance figures from memory, unverified) |
| B12 | Cost as a proxy for need (industry algorithm, 2019) | A widely used care-management algorithm predicted cost rather than illness; correcting it would raise Black patients receiving extra help from 17.7 to 46.5 percent | Correct, reproducible code can still mislead; the target variable is a judgment (25d-ethics) | Obermeyer et al., Science 2019, doi:10.1126/science.aax2342 | verified |
| B13 | Operating-system-dependent file order (chemistry, 2019) | Published Python scripts gave different NMR results on different operating systems, 'a previously unrecognized flaw that could lead to incorrect conclusions' | Environment and implicit ordering matter; pin the environment, sort explicitly | Bhandari Neupane et al., Organic Letters 2019, doi:10.1021/acs.orglett.9b03216 | verified (abstract via Europe PMC) |
| B14 | FreeSurfer version and platform effects (neuroimaging, 2012) | Volumes differed on average 8.8 percent (up to 64 percent) between software versions, and about half as much between workstations and macOS versions | Docker's case in one sentence: the same data and code, different environment, different numbers | Gronenschild et al., PLoS ONE 2012, doi:10.1371/journal.pone.0038234 | verified |
| B15 | Google Flu Trends (data science, 2014) | A search-based flu predictor drifted far from CDC surveillance; 'Large errors in flu prediction were largely avoidable' | Big data without validation against ground truth; monitoring and versioned models | Lazer et al., Science 2014, doi:10.1126/science.1248506 | verified (summary sentence only) |
| B16 | Knight Capital deployment failure (industry software, 2012) | Incorrectly deployed code reactivated a defective function; over 4 million orders in 45 minutes to fill 212 customer orders; loss of more than $460 million; $12 million SEC penalty | Deployment without automated checks or a rebuild-from-source discipline; the engineer reader's case for CI | SEC press release 2013-222, https://www.sec.gov/newsroom/press-releases/2013-222 | verified |
| B17 | AEA data and code policy (economics, success) | The American Economic Association requires replication materials before acceptance and its Data Editor conducts reproducibility checks (policy version February 2026) | A field that adopted the book's habits as a publication requirement after Reinhart and Rogoff | https://www.aeaweb.org/journals/data/data-code-policy | verified |
| B18 | R submissions to FDA (pharma, success) | R-built TLFs and ADaM datasets passed FDA pilot review (Pilots 1 to 4) | Already in 19-cdisc; reuse it in the opening as the success that answers the PI's 'SAS only' objection | https://rconsortium.github.io/submissions-wg/ | verified as listed on the WG site; per-pilot letters as in the book, not re-opened |

Considered and not included because I could not open a primary source this pass: Australia's Robodebt scheme (Royal Commission report site timed out); the HGNC renaming of gene symbols to avoid spreadsheet conversion (Bruford et al., Nature Genetics 2020, doi:10.1038/s41588-020-0669-3; Crossref metadata confirmed, text behind a login).

## Notes for the lead

- Highest-impact items for the action plan: K-web-01 and K-web-02 (both in the preface's first argument), K-web-07 (security section on a removed runtime and superseded by a native feature), K-web-08 (AI Act box now dated wrong), K-web-06 (Windows setup step fails), K-web-10 (Docker licensing for the engineer reader).
- The bib entry usshi2022ostp in analysis/report/references.bib points to https://www.whitehouse.gov/ostp/news-updates/, which no longer hosts the memo (no 'public access' text found by curl). The memo is at https://bidenwhitehouse.archives.gov/ostp/news-updates/2022/08/31/memo-to-the-heads-of-executive-departments-and-agencies-on-ensuring-free-immediate-and-equitable-access-to-federally-funded-research/ (HTTP 200, 2026-11-26). Fix the URL.
- 00-intro.qmd:87 says 'Eight appendices follow', and the list that follows names eight; _quarto.yml lists nine appendix chapters, including K-interactive-deliverables.qmd, plus credits and colophon. The count and list omit appendix K. Pass to J-cross or A-open (inspected, not a web item).
- 25c-federal.qmd:204 to 209 hedges NOT-OD-23-149 as 'not re-verified'; it is now verified (released 2023-06-23), so the hedge can be removed.
- Could not open: EUR-Lex (empty response), HHS HIPAA de-identification page (403), FDA study-data requirement documents (only in search results), the ICH website (empty), the R Consortium Pilot 5 page (styled shell only). Claims resting on these are marked unverified or secondary.
- Contradiction across chapters: preface.qmd:47 ('every NIH application') versus 25c-federal.qmd:113 and 01-why.qmd:574 (correct scope).
- The October verification commits (2d65488, c3afff8) hold up: the checkout SHA, the pilot dates through Pilot 4, ICMJE January 2026, NOT-OD-25-132 dates, and the FDA AI draft status all re-verified today. What has aged since is concentrated in fast-moving items: GitHub Actions, the EU AI Act, ICH E6(R3) Annex 2, and the OSTP memo.
