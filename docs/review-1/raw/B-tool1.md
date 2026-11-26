# Raw report B-tool1
*2026-11-26 09:26 PST*

## Header
- Agent: B-tool1
- Files read in full: analysis/report/02b-deidentification.qmd (612 lines), analysis/report/part-2.qmd (34 lines), analysis/report/04b-shell.qmd (899 lines), analysis/report/04-workstation.qmd (991 lines), analysis/report/05-git-solo.qmd (875 lines), analysis/report/05b-git-teams.qmd (1096 lines)
- Files only inspected: preface.qmd (lines 180 to 256, core path); REFACTOR-PLAN.md (sections named in the brief, plus Finding 18 and Part 6 rows for 02b, 04, 05, 05b); docs/voice-pass-concerns.md (lines 130 to 300); REVIEW-CHECKLIST.md (02b section); renv.lock (grep only); repository root and subdirectories (find for .gitattributes); git ls-files of analysis/data/raw_data/hfhome
- Code executed: No code executed
- Web sources opened: 8 (list in findings)

Web sources, all accessed 2026-11-26:
formulae.brew.sh/cask/r-app;
cran.r-project.org/bin/windows/base/rw-FAQ.html;
cran.r-project.org/bin/windows/Rtools/;
docs.github.com/en/get-started/learning-about-github/githubs-plans;
docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches;
positron.posit.co/download.html;
stat.ethz.ch/R-manual/R-devel/library/base/html/Startup.html.

## Chapter summaries

### 02b-deidentification.qmd
- Verdict: Accurate on the Safe Harbor, Expert Determination, and limited-data-set mechanics, and the Tier 1 compliance errors recorded in Part 6 (date shifting and MRN hashing labeled Safe Harbor) are fixed in the current source. It is written only for HIPAA-covered clinical data, so a data science reader learns nothing about when HIPAA applies, and as a week-1 core chapter it depends on the non-core team-science chapter.
- Goals: persuasion partly; novice access partly; accuracy and currency met (with caveats below); course and self-study partly
- Strengths to keep: the Weld opening; the 'remove or disguise' table tying each transformation to a pathway; the hash-is-derived argument with the 164.514(c) citation; the DMP-paragraph exercise; the LLM rule stated as structure, not data.

### part-2.qmd
- Verdict: Clear and short. It calls the shell chapter optional and says later chapters give their commands in full, which the Git chapters do not honor.
- Goals: persuasion n/a; novice access partly; accuracy and currency met; course and self-study partly
- Strengths to keep: one line per chapter; the pointer to the AI-governance section before any file goes to a model.

### 04b-shell.qmd
- Verdict: One of the strongest chapters in the toolkit part. The BOM and CRLF opening is a genuine silent failure, and every shell count is verified in R. It assumes the reader already has the book's repository, which nothing before it tells them how to get, and on Windows its central byte-level claims change because the repository does not pin line endings.
- Goals: persuasion met; novice access partly; accuracy and currency met; course and self-study partly
- Strengths to keep: the opening; the truncation pitfall shown on a temporary copy; shell and R side by side; `curl -f` with `set -e`; the dry-run rule for agents.

### 04-workstation.qmd
- Verdict: Sound advice on one install route per tool, library paths, workspace restore, and secrets. It assumes admin rights and gives no route for a university-managed laptop. On Windows, the readiness checklist fails at its first row for anyone who used the CRAN installer. Several version details are already stale.
- Goals: persuasion partly; novice access not met (Windows and managed machines); accuracy and currency partly; course and self-study partly
- Strengths to keep: the executed `.RData` restore demonstration; the libPaths flowchart; the 'Is my machine ready?' table and the check-machine script that turns `renv::status()` into an exit status; the dotfiles privacy warning.

### 05-git-solo.qmd
- Verdict: The March and November framing is the best motivation in this part, and the recovery table and the reflog facts (corrected since Part 6) are accurate. It uses `gh` throughout without ever installing it. It encourages daily pushes to GitHub with no word about protected data. One example labels an IPW analysis an MNAR sensitivity analysis, which is statistically wrong.
- Goals: persuasion met; novice access partly; accuracy and currency partly; course and self-study met
- Strengths to keep: the 'November's question' table; the 'Oh no, I...' table with a 'Destroys anything?' column; the practice repository carried across exercises; the zzgit footnote, which is compliant (gitleaks first, in-house disclosed, limits stated).

### 05b-git-teams.qmd
- Verdict: Strong. The computed opening (three cohort counts, none of which anyone checked) is a model of the book's method, and the Part 6 defects (an identical-to-one-side resolution, `merge=ours`, `--theirs` under rebase) are fixed. The remaining problems are an exercise that cannot be completed before CI exists, an internal contradiction about what CI runs against, and the missing line-ending rule for raw data.
- Goals: persuasion met; novice access partly; accuracy and currency met; course and self-study partly
- Strengths to keep: the analysis-diff review checklist; the conflict read as 'two statements about the analysis'; bisect on a refactor that changed a number; the bare-repository exercise, which needs no GitHub.

## Findings

### B-tool1-01
File: analysis/report/04b-shell.qmd
Line: 75
Quote: The HF-HOME files in `analysis/data/raw_data/hfhome/` of the book's repository, whose `README.md` is the codebook.
Severity: blocking
Viewpoint: student
Evidence: inspected (grep of preface.qmd, 00-intro.qmd, conventions.qmd for 'clone', 'download', 'raw_data', 'HF-HOME': no instructions; the repository URL appears only in copyright.qmd:26, colophon.qmd:25, and 00-intro.qmd:281 as an issue tracker)
Prior: new
Section: 5.2
Problem: The shell chapter's commands and the 02b exercise 1 (02b:297) need the HF-HOME files and a working directory of `analysis/report/` inside a copy of the book's repository. No chapter before this point gives the URL or says how to get the copy. Cloning is taught two chapters later, in 05-git-solo. A student with no Git cannot start the chapter. A self-study reader with the PDF does not know the repository exists.
Why it matters: This is the first hands-on chapter for the reader the book targets (no terminal habit). If the student cannot reproduce the opening, the chapter's lesson becomes text to read rather than something they do.
Fix: Add a 'Get the book's files' box to 04-workstation, or to the 04b chapter card, with the repository URL and two routes: 'Code > Download ZIP' on GitHub (no Git needed), and `git clone https://github.com/rgt47/practicum.git` for readers who have Git. Say where to unzip it, and say that every 04b command runs from `practicum/analysis/report/`. Repeat the one-line pointer in 02b exercise 1.

### B-tool1-02
File: analysis/report/04-workstation.qmd
Line: 226
Quote: The default (check out Windows-style, commit Unix-style) is right.
Severity: major
Viewpoint: student
Evidence: inspected (find for .gitattributes in the repository returned none; git ls-files lists eight HF-HOME CSVs); the effect of core.autocrlf=true on LF files at checkout is inferred from Git's documented behavior, not tested on Windows
Prior: new
Section: 5.2
Problem: Git for Windows' default sets `core.autocrlf=true`, which rewrites LF files to CRLF on checkout. The book's repository has no `.gitattributes`. A Windows student who clones it therefore gets CRLF in `visits.csv`, `labs.csv`, and the other CSVs. The chapter's claims then become false on that student's machine: 'Of the HF-HOME files, only the CRF export carries either' (04b:385-386), 'only the CRF export carries a BOM or carriage returns' (04b:736-737), and the checksum asked for in cumulative exercise 6 (04b:833-834). The same default would silently 'repair' a raw CRLF export in a student's own project, which contradicts Habit 2. The `.gitattributes` example in 05b:556-559 covers `*.rds` and `*.qmd` but not data files.
Why it matters: The shell chapter teaches 'look at the bytes before you trust a count'. On the most common student platform, the bytes differ from what the book prints, and nothing explains why. A data manager would also object to a version-control tool that rewrites raw data.
Fix: (1) Add to the book's repository a `.gitattributes` containing `analysis/data/raw_data/** -text` (or `binary`) and `* text=auto`. (2) In 05b, after line 559, add `data/raw/** -text` with one sentence: 'Raw data are evidence; Git must never rewrite their bytes.' (3) Change 04:226-228 to: 'The default (check out Windows-style, commit Unix-style) is acceptable for code, but it rewrites line endings. Every repository in this book declares its raw-data files `-text` in `.gitattributes`, so Git leaves their bytes alone (@sec-git-teams).'

### B-tool1-03
File: analysis/report/04-workstation.qmd
Line: 51
Quote: A terminal, and permission to install software on your machine.
Severity: major
Viewpoint: student
Evidence: verified (cran.r-project.org/bin/windows/base/rw-FAQ.html, accessed 2026-11-26: without admin, R installs 'in your own file area'; positron.posit.co/download.html, accessed 2026-11-26: Windows 'user level install' offered); admin requirements of WSL, rig, Homebrew, Rtools, and RStudio are unverified
Prior: new
Section: 5.2
Problem: The chapter assumes admin rights, and every route it gives needs them: `wsl --install` 'in an administrator PowerShell' (247), Homebrew and `rig` on macOS, and `xcode-select`. A university-managed laptop usually blocks all of these, and WSL 2 also needs hardware virtualization, which managed machines often disable. The book gives no fallback anywhere (grep of 04, 04b, H-tooling, and G-instructor-guide for 'admin', 'managed', 'Posit Cloud', 'Codespaces': nothing beyond line 247). Routes that work without admin do exist. R for Windows installs per user (verified). Positron ships a user-level Windows installer (verified). VS Code's default installer is per user, and Git for Windows can install per user (both unverified).
Why it matters: The stated reader includes students on institution-owned machines, and the review prompt names this case. A student who stalls at installation in week 2 of the core path loses the toolkit quarter.
Fix: Add a callout 'No admin rights?' after the tabset at line 285. Windows: R per user (the installer offers it automatically, or use `/CURRENTUSER`); Positron or VS Code user installers; Git for Windows installed to the user profile (or PortableGit); Quarto from its zip archive; no WSL. macOS: the CRAN `.pkg` needs admin, so ask IT for R, Git (Xcode command-line tools), and Quarto, or use the fallback. Fallback: a browser environment (Posit Cloud, GitHub Codespaces with the rocker devcontainer, or the department's RStudio Server). Add a sentence telling instructors to circulate an IT request a week before week 2. Mark every route with an 'As of' date, per house rule 9.

### B-tool1-04
File: analysis/report/04-workstation.qmd
Line: 670
Quote: Prints R 4.4 or later, the version you meant to install
Severity: major
Viewpoint: student
Evidence: verified (cran.r-project.org/bin/windows/base/rw-FAQ.html, accessed 2026-11-26: 'The R installer does not put Rcmd.exe (nor any other R executable) on your PATH')
Prior: new
Section: 5.2
Problem: On Windows, the first route the chapter offers (the CRAN installer, line 229) leaves R off the `PATH`. `R --version` then fails in Git Bash with 'command not found', and so do `Rscript` in the check-machine script (930), 05b's `Rscript R/cohort.R` (588, 967), and the `git bisect run Rscript ...` solution (848). In PowerShell, the Windows default terminal, `R` resolves to the built-in alias `r` (Invoke-History) because PowerShell is case-insensitive (inferred). At line 698, `where R` is an alias for Where-Object in PowerShell. The chapter does not mention any of this.
Why it matters: The readiness checklist is the gate the rest of the book points back to (line 666). It fails at its first row for most native-Windows students, and the student cannot tell whether R or the instructions are at fault.
Fix: In the Windows tab, after step 2, add: 'The CRAN installer does not add R to the PATH. Add `C:\Program Files\R\R-x.y.z\bin` (or your user-area equivalent) to the user PATH, or install with `rig`, which manages this for you. In PowerShell, type `R.exe`, not `R`, because `r` is a built-in alias; this book's shell commands assume Git Bash.' At line 698, write `where.exe R`.

### B-tool1-05
File: analysis/report/04-workstation.qmd
Line: 231
Quote: Its version must match R's minor version (Rtools44 for R 4.4)
Severity: minor
Viewpoint: student
Evidence: verified (cran.r-project.org/bin/windows/Rtools/, accessed 2026-11-26: Rtools 4.5 is 'for R versions from 4.5.0 (including R-release, R-patched, and R-devel)'; formulae.brew.sh/cask/r-app, accessed 2026-11-26: R 4.6.2 current)
Prior: new
Section: 5.4
Problem: The rule is no longer true. Rtools45 serves R 4.5 and later, including the current release, R 4.6.2. Other examples are also two minor versions behind: `rig install 4.4.0` (206, 952), `.libPaths()` output for 4.4 (416, 433), and the 'R 4.4 or later' checks. As a minimum version, 4.4 is defensible. As the worked example for a new install, it is stale.
Why it matters: A student installing R 4.6 who looks for 'Rtools46' finds nothing and may conclude the instructions are broken.
Fix: Replace with: 'Install the Rtools version that CRAN's Rtools page lists for your R version (as of 2026-11, Rtools45 serves R 4.5 and later).' Move version numbers into one dated 'As of' line, and use `rig install release` as the example.

### B-tool1-06
File: analysis/report/04-workstation.qmd
Line: 199
Quote: brew install --cask r
Severity: minor
Viewpoint: student
Evidence: verified (formulae.brew.sh/cask/r-app, accessed 2026-11-26: token `r-app`, 'Former tokens: r')
Prior: new
Section: 5.4
Problem: The Homebrew cask for the CRAN R build is now `r-app`; `r` is a former token. Homebrew may still resolve the old name through its rename table (unverified), but the cask's documentation page lists only `r-app`. In the same tab, `brew install r` (line 170, in the Check) installs the source-built formula, a different product. Students already confuse the two.
Why it matters: A stale command in the first install step costs the reader's trust early, and the cask and formula distinction is exactly the two-routes problem the chapter warns about.
Fix: Change to `brew install --cask r-app`, and add: '(not `brew install r`, which builds a different R from source)'.

### B-tool1-07
File: analysis/report/05-git-solo.qmd
Line: 465
Quote: The first line creates a private repository with the GitHub command-line tool `gh` and registers it as the remote `origin`.
Severity: major
Viewpoint: student
Evidence: inspected (grep for `\bgh\b` and 'cli.github' in 04-workstation.qmd: no match; 05-git-solo.qmd uses `gh` at 458, 477, 482, 494, 502, 586, 733, 839)
Prior: new
Section: 5.2
Problem: `gh` is never installed. 04-workstation's essentials table (106) lists 'Git, with a GitHub account', but no step installs `gh` or creates the account, and 05 never says to run `gh auth login` before `gh repo create`. 05b's card (75) assumes both.
Why it matters: Exercise 3 fails with 'command not found' for every student who followed 04 exactly. The chapter's authentication table then reads as a list of alternatives with no starting point.
Fix: Add to each tab of 04's install section: macOS `brew install gh`; Windows `winget install --id GitHub.cli` or the installer from cli.github.com; Ubuntu the apt repository from cli.github.com. Add step 0, 'create a GitHub account (students: apply for GitHub Education, which includes Pro)'. In 05, before line 457, add: 'Once per machine, run `gh auth login` and accept the defaults (HTTPS, authenticate Git with your GitHub credentials).'

### B-tool1-08
File: analysis/report/04b-shell.qmd
Line: 131
Quote: macOS ships `zsh`, which differs only in details that do not matter here.
Severity: major
Viewpoint: student
Evidence: inferred (zsh disables the INTERACTIVE_COMMENTS option by default in interactive shells, and parentheses and `?` are glob syntax; not run, per the no-execution rule)
Prior: new
Section: 5.2
Problem: The first commands the reader types (137-144) carry trailing comments such as `# print working directory (where am I?)`. Pasted into a default macOS Terminal (zsh), `#` is not a comment, and the parenthesized `?` triggers a glob or parse error. The same pattern recurs at 325-328 and in the Git chapters (05:143-154, 05b:146-149, 05b:466). The claim that the shells differ 'only in details that do not matter here' fails on the student's first command.
Why it matters: macOS is a primary student platform. An error on `pwd` in the first minute teaches the novice that the shell is hostile, which defeats the purpose of an optional on-ramp chapter.
Fix: Either put comments on their own lines above the commands throughout these chapters, or add one sentence after line 132: 'In zsh, run `setopt interactivecomments` once (or add it to `~/.zshrc`) so that the `# comments` in this book's commands are ignored when you paste them.' Also add the line to the minimal `~/.zshrc` at 04:734-759.

### B-tool1-09
File: analysis/report/04b-shell.qmd
Line: 300
Quote: shell_rows <- system2("bash", c("-c", shQuote(
Severity: minor
Viewpoint: student
Evidence: inferred (Git for Windows' default PATH option exposes `Git\cmd`, not the `bash.exe` in `Git\bin`; if WSL is installed, `C:\Windows\System32\bash.exe` is found instead and runs Linux bash; not tested)
Prior: new
Section: 5.2
Problem: The first Verification, which the chapter asks the reader to run 'on every count you take at the shell' (289-290), calls `bash` from R. In RStudio on native Windows, this fails with 'not found' or silently runs WSL's bash with different path semantics. The chapter's card offers Git Bash as a supported Windows route (72-73), so this R step should work there too.
Why it matters: The student cannot complete the verification habit the chapter is built on, and the error does not point to the cause.
Fix: Add a note under the chunk: 'On Windows, run the shell count in Git Bash and type the number into `shell_rows`, or set `Sys.setenv(PATH = paste("C:/Program Files/Git/bin", Sys.getenv("PATH"), sep = ";"))` first.' Alternatively, compute the line count in R (`length(readLines(crf_path)) - 1`) and keep the shell for the shell.

### B-tool1-10
File: analysis/report/04b-shell.qmd
Line: 832
Quote: macOS, `md5 -r` prints the same format), check it with
Severity: minor
Viewpoint: student
Evidence: unverified (whether current macOS ships `md5sum`; `md5 -r` output spacing from knowledge)
Prior: new (open item in docs/voice-pass-concerns.md, about line 148)
Section: 5.4
Problem: `md5 -r` prints one space between hash and name, whereas `md5sum` prints two, so the format is not the same. A macOS system without `md5sum` also lacks `md5sum -c`, and the exercise gives no fallback for the check step.
Why it matters: The exercise cannot be completed as written on some student Macs, and the claim of identical output is checkable and wrong.
Fix: Use `shasum -a 256 *.csv > ../hfhome.sha256` and `shasum -a 256 -c ../hfhome.sha256`, which exist on macOS, Linux (with Perl), and Git Bash, and match the hash in R with `digest::digest(crf_path, algo = 'sha256', file = TRUE)`. SHA-256 is also the better habit for evidence.

### B-tool1-11
File: analysis/report/04-workstation.qmd
Line: 298
Quote: git config --global core.editor "code --wait"
Severity: major
Viewpoint: student
Evidence: inferred (Git errors with 'cannot run code' when the command is not on the PATH; not run)
Prior: new
Section: 5.2
Problem: The chapter recommends RStudio first (134), but the Git setup block configures VS Code as Git's editor. On a machine without VS Code, or a Mac where the `code` shell command was never installed from VS Code's command palette, every editor-opening Git command fails. That includes `git commit` without `-m` (05b:482, 05b:924) and `git merge` without `--no-edit`. The minimal `.zshrc` at line 751 then sets `EDITOR='code'` without `--wait`, which hands Git an empty message and aborts the commit.
Why it matters: The conflict-resolution steps in 05b are where students first meet Git's editor. A failure there looks like a merge failure.
Fix: Replace with `git config --global core.editor "nano"   # or "code --wait" if VS Code is installed`. Under Windows, note that the Git for Windows installer asks for the editor and that Notepad is acceptable. At line 751, use `export EDITOR='nano'` or `'code --wait'`.

### B-tool1-12
File: analysis/report/04-workstation.qmd
Line: 484
Quote: Anything in a user-level `.Rprofile` runs at the start of every session and changes its behavior.
Severity: minor
Viewpoint: referee
Evidence: verified (stat.ethz.ch/R-manual/R-devel/library/base/html/Startup.html, accessed 2026-11-26: '.Rprofile' is searched for in the current directory or in the user's home directory, in that order; only the first found is used)
Prior: new
Section: 5.5
Problem: R runs one user profile, not both. If the working directory has a `.Rprofile` (every `renv` project does), `~/.Rprofile` does not run unless the project file sources it. The chapter's claim, and the advice at 526-528, imply that both run. The `~/.Rprofile` example at 495-513 (repos, `require(devtools)`) therefore silently stops applying inside every `renv` project.
Why it matters: A student debugging 'my options work outside the project but not inside' will be misled. This is exactly the 'different in the IDE than in the terminal' diagnosis the LLM prompt at 603-628 targets.
Fix: Replace with: 'R runs one user-level startup file: `.Rprofile` in the working directory if there is one, otherwise `~/.Rprofile`. Whatever it contains changes every session it runs in. A project `.Rprofile` (which `renv` creates) therefore replaces your personal one inside that project.'

### B-tool1-13
File: analysis/report/04-workstation.qmd
Line: 677
Quote: The book's own repository will do,
Severity: major
Viewpoint: student
Evidence: inferred (REFACTOR-PLAN.md lines 146 to 148 and 2522 to 2530 record that `renv.lock` has never been restored and that the build runs against the global library; grep of renv.lock finds `targets`, `gtsummary`, and `mmrm` now present, but restore success is unknown)
Prior: new
Section: 5.2
Problem: The last readiness check is `renv::status()` reporting no issues. In a fresh copy of the book's repository, it reports every locked package as not installed until `renv::restore()` runs. That restore covers the whole book's dependency set, has never been verified to succeed, and needs compilers on Linux and possibly Rtools on Windows. The student also has no way to get the repository at this point (B-tool1-01). The alternative given, the practice repository of 05, comes a chapter later and contains no `renv`.
Why it matters: A student following the checklist in week 2 either fails the gate or spends hours on a large restore unrelated to their readiness.
Fix: Make the fourth check self-contained: 'In a new empty folder, run `Rscript -e "renv::init(bare = TRUE); renv::status()"`; it should report no issues.' Alternatively, ship a two-package `checklist/` project with its own lockfile. Delete 'The book's own repository will do'.

### B-tool1-14
File: analysis/report/05-git-solo.qmd
Line: 743
Quote: MNAR sensitivity by IPW
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: Inverse probability weighting models the probability of being observed given observed variables, so it is valid under missing at random (MAR). It is not a missing-not-at-random sensitivity analysis. The prose repeats the pairing at 763-764 ('the sensitivity work, an inverse probability weighting (IPW) analysis') under a branch named `sensitivity-mnar`. 05b:282 gets it right ('delta-adjustment sensitivity under MNAR'), and 17-missing teaches delta adjustment and tipping points as the MNAR tools.
Why it matters: A pharma referee reads this as the book not knowing its own missing-data chapter. A student copies the commit message and the misconception.
Fix: Change the commit message to `"MNAR sensitivity by delta adjustment (tipping point)"`, and change 763-764 to 'the sensitivity work, a delta-adjusted multiple imputation under MNAR (@sec-missing)'. If an IPW example is wanted, label it as an MAR analysis on a separate branch.

### B-tool1-15
File: analysis/report/05-git-solo.qmd
Line: 205
Quote: Switch to HC1 sandwich standard errors: residual plots show heteroscedasticity
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new (related to REFACTOR-PLAN Part 6, 18:113-120: 'Conditional HC1 is a pretest procedure; pre-specify HC3')
Section: 5.5
Problem: The book's model of a good commit message records a data-driven change of the inferential method after looking at residuals. That is the pretest procedure the plan's expert review asked 18 to remove, and it contradicts Habit 5 (pre-specify, then tag).
Why it matters: The table is meant to show 'why' messages. Its first example teaches a reason a pharma referee would reject.
Fix: Use 'Use HC3 sandwich standard errors, as pre-specified in SAP section 9.1'. Or keep a data-driven example that is legitimate, such as 'Recode site E dates: export bug confirmed by data manager'.

### B-tool1-16
File: analysis/report/05-git-solo.qmd
Line: 797
Quote: a push to a private remote at the end of each day.
Severity: major
Viewpoint: PI
Evidence: inspected (grep for 'PHI', 'protected health', 'DUA', 'data use' in 05-git-solo.qmd: no match)
Prior: new
Section: 5.5
Problem: Habit 3 tells the analyst to push to a private GitHub remote daily. The worked example's `.gitignore` (730-731) excludes outputs and `.Renviron` but not data. The Pitfall at 164-167 mentions 'a data extract you are not licensed to redistribute' only in passing. A private repository on github.com is not an approved location for PHI or DUA-restricted data at most institutions. 02b establishes this (obligations survive, 442-454), but 05 never connects the two, and 'A private repository costs nothing' (469-470) reads as a security claim.
Why it matters: For a biostatistics student, the most damaging Git mistake is not a lost commit. It is a clinical extract pushed to a third-party host. A skeptical PI will object to Git on exactly this ground, and the chapter gives the student no answer.
Fix: Add a Pitfall after line 470: 'Private is not approved. Do not push data covered by HIPAA, a DUA, or an IRB protocol to github.com unless your institution has approved it for that data (many provide GitHub Enterprise or GitLab instances that are). Keep `data/raw/` in `.gitignore` and record where the data live in the README (@sec-deident-obligations).' Add `'data/raw/'` to the `.gitignore` at 730-731.

### B-tool1-17
File: analysis/report/05b-git-teams.qmd
Line: 335
Quote: protect `main`: require a pull request, require a status check, forbid force pushes, and apply the rule to administrators.
Severity: minor
Viewpoint: student
Evidence: verified for plans (docs.github.com/en/get-started/learning-about-github/githubs-plans, accessed 2026-11-26: protected branches in private repositories are a Pro feature); the claim that a status check must have run before it can be required is unverified (the protected-branches page, accessed 2026-11-26, does not settle it)
Prior: new
Section: 5.2
Problem: The student has no CI workflow until @sec-ci (20-testing, core week 9). With no check ever reported in the repository, there is plausibly nothing to select as a required status check, so the exercise cannot be completed in week 3 as written. The plan caveat at 322-324 is correct, but the chapter does not say that students can get Pro free through GitHub Education, which removes the need for a public repository.
Why it matters: An exercise that cannot be completed in sequence teaches the student that the instructions are unreliable. Pushing the student toward a public repository for an exercise conflicts with B-tool1-16.
Fix: Split the exercise: now, require a pull request and forbid force pushes; in @sec-ci, return and add the required check (add a cross-reference there). Add to 322-324: 'Students can obtain GitHub Pro without charge through GitHub Education, which enforces rules on private repositories.'

### B-tool1-18
File: analysis/report/05b-git-teams.qmd
Line: 360
Quote: a CI run against the proposed state rather than the merged one
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (listed as open in docs/voice-pass-concerns.md, about line 208)
Section: 5.6
Problem: Line 248 says CI 'runs against the proposed merge', which is correct for GitHub's `pull_request` event (it tests the merge commit). Line 360 says the opposite. The quiz answer at 1091-1092 was reworded to 'rather than after the fact', but the Check answer was not.
Why it matters: What CI tests determines whether a green check covers the semantic-conflict case the chapter is built around.
Fix: Replace with 'a CI run on the result of merging the proposal into `main`, before the merge happens'.

### B-tool1-19
File: analysis/report/02b-deidentification.qmd
Line: 52
Quote: @sec-why for the case that an analysis must be rerunnable by someone else, and @sec-team-science for the intake conversation
Severity: major
Viewpoint: student
Evidence: inspected (preface.qmd:233-251 lists 02b in core week 1 and @sec-team-science and @sec-deident-practice outside the core)
Prior: new
Section: 5.3
Problem: A week-1 core chapter names a non-core chapter as a prerequisite. The cumulative exercise (536) 'uses @sec-team-science', and its model answer relies on @sec-team-science-intake (555). The chapter also defers the residual-risk measurement and the worked release to non-core 02c (56, 325). A one-quarter student therefore meets 02b's prerequisite only in the second quarter, if at all, and never sees a quasi-identifier risk computed.
Why it matters: The prompt asks whether any core chapter depends on a non-core one. This dependency is explicit in the chapter card.
Fix: Change the card to 'You'll need: @sec-why. @sec-team-science, outside the one-quarter core, gives the intake conversation in more depth.' Make exercise 3 self-contained by quoting the two intake questions it needs. Add one sentence at line 325 so that the core reader knows what 02c adds (k-anonymity on the HF-HOME release).

### B-tool1-20
File: analysis/report/part-2.qmd
Line: 12
Quote: It is optional. Later chapters give the few commands they need in full, and a reader who has used a terminal can skip it.
Severity: major
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.3
Problem: The shell chapter is optional (here and at preface.qmd:250-251, 'optional for everyone'), yet the core chapters that follow need shell fluency beyond 'a few commands'. 05 asks for `printf` with escapes, appending with `>>`, and `mkdir` (237-245, 686). 05b exercise 2 defines a bash function with mixed single and double quoting (599-604) and 'Rscript' runs (588). 05b exercise 5 asks for a bare repository and two clones. 04 cumulative 5 is a shell script. The recorded reader has 'no terminal habit'. The preface's phrase 'for readers new to the terminal' describes exactly the readers who need it.
Why it matters: A core-path student who skips 04b, as permitted, meets the 05b exercises without the concepts of redirection, quoting, and working directory, which 04b teaches.
Fix: Put 04b in the core path for readers without terminal experience, for example by replacing 'optional for everyone' at preface.qmd:250 with 'required for readers new to the terminal; others may skip it', and fold it into week 2. Or keep it optional, list in part-2 the five shell ideas the later chapters assume (working directory, paths, redirection `>` and `>>`, quoting, running a script), and point each to its 04b section.

### B-tool1-21
File: analysis/report/02b-deidentification.qmd
Line: 100
Quote: The principles transfer to the European General Data Protection Regulation (GDPR) and other regimes, though the specific rules differ.
Severity: major
Viewpoint: student
Evidence: inspected (chapter text); the GDPR point (pseudonymized data remain personal data, Recital 26) is from knowledge, unverified on the web
Prior: new
Section: 5.1
Problem: The chapter never says when HIPAA applies: to covered entities and their business associates, not to every dataset about people. A data science reader working with app data, consumer records, or a non-covered research partner is outside the Privacy Rule, and the chapter does not say so. The transfer claim is also misleading. Under GDPR, data coded with a retained crosswalk, which this chapter recommends as a Safe Harbor linkage key, are pseudonymized and remain personal data. State laws (for example California's) add further definitions. This is the framing tension in prompt Section 2, at the chapter where it costs the most.
Why it matters: The stated audience includes data science students and entry-level engineers. This chapter is the book's only treatment of privacy law in the one-quarter core, and for them it answers the wrong question.
Fix: After line 99, add a three-sentence box, 'Does HIPAA apply to you?': covered entities and business associates only; data outside that scope still fall under DUAs, IRB conditions, and state privacy laws, and HIPAA's two methods remain a useful technical standard; under GDPR, coded data with a crosswalk remain personal data, so 'de-identified under Safe Harbor' does not mean 'anonymous' in the EU sense. Replace 'The principles transfer' with 'The reasoning about quasi-identifiers transfers; the legal thresholds do not.'

### B-tool1-22
File: analysis/report/02b-deidentification.qmd
Line: 341
Quote: and the analysis files remain de-identified under Safe Harbor.
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The model DMP paragraph answers a prompt about linking 'a patient's visits'. It asserts Safe Harbor status for the analysis files on the strength of the linkage key alone. Visit-level files carry visit dates (the exercise 1 solution notes that other HF-HOME files 'hold full dates', 318-319), and Safe Harbor requires those reduced to the year. A student copying the paragraph makes a Safe Harbor claim the files do not meet.
Why it matters: The chapter's closing argument (350-352) is that a vague paragraph 'makes a claim that is false under Safe Harbor'. The model answer should not make one.
Fix: Change to: '...it is a re-identification code under 45 CFR 164.514(c), so the key itself does not prevent a Safe Harbor claim. Visit dates will be released as intervals from randomization, computed before release, and no other date element finer than the year will be included.'

### B-tool1-23
File: analysis/report/02b-deidentification.qmd
Line: 436
Quote: The alternative that stays inside Safe Harbor is to compute the intervals before release and ship `days_to_visit` instead of any date
Severity: minor
Viewpoint: referee
Evidence: unverified (I did not open the HHS 2012 guidance to confirm whether it addresses intervals)
Prior: new
Section: 5.5
Problem: The chapter states as settled that relative intervals are compatible with Safe Harbor. That position is widely held, but the chapter cites nothing for it, and it has edge cases. An interval anchored to an event whose year is also released can narrow the date. Long intervals for the very old can reveal an age over 89. The 'no actual knowledge' condition still applies. The same claim recurs at 527-529, 545-547, and the cheat sheet at 572.
Why it matters: A student will quote this to a privacy office. A compliance claim without a source is the kind of statement house rule 14 sends to a second reader.
Fix: Cite the HHS guidance section if it supports the claim. Otherwise, write 'which most privacy offices accept under Safe Harbor, provided no released year or interval pins down a date or an age over 89; confirm with yours'.

### B-tool1-24
File: analysis/report/02b-deidentification.qmd
Line: 13
Quote: The same is true of every clinical dataset you will release.
Severity: minor
Viewpoint: PI
Evidence: unverified (the Barth-Jones critique of the Weld re-identification is from knowledge; not opened)
Prior: new
Section: 5.1
Problem: The Weld case is told without its standard caveat. Weld's hospitalization had been publicly reported, which made him unusually easy to single out, and later analyses (Barth-Jones 2012) argue that the case overstates the success rate of linkage attacks. The closing sentence generalizes from one case to 'every clinical dataset'. A skeptical PI who knows the critique will discount the chapter's opening.
Why it matters: Persuasion depends on cases the skeptic cannot easily dismiss. The 87 and 63 percent estimates that follow are the stronger evidence and should carry the generalization.
Fix: Replace the sentence with 'His case was unusually public, but the mechanism is general, and it applies to the clinical datasets you will release (see the census estimates below).' Add a footnote citing Barth-Jones (2012) for the caveat.

### B-tool1-25
File: analysis/report/04-workstation.qmd
Line: 142
Quote: RStudio remains the dominant choice in academic biostatistics, and VS Code the fastest-growing alternative.
Severity: minor
Viewpoint: referee
Evidence: unverified
Prior: new
Section: 5.4
Problem: The sentence makes two comparative market claims with no source. 'Fastest-growing' arguably applies to Positron rather than VS Code, now that Positron has stable releases (141). This is the kind of claim that ages within a year.
Why it matters: Unsourced currency claims in the IDE choice are what readers check first and date the book.
Fix: Delete the second sentence of the footnote, or replace it with a sourced, dated statement (for example a survey or download statistics with 'As of 2026-11').

### B-tool1-26
File: analysis/report/04-workstation.qmd
Line: 853
Quote: brew install --cask font-jetbrains-mono rstudio quarto
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new (the font mismatch is an open item in docs/voice-pass-concerns.md, about line 205; Part 6 recorded the cask name at 04:497)
Section: 5.6
Problem: The fresh-laptop script contradicts the chapter in three ways. It installs `font-jetbrains-mono` where the Fonts section recommends the Nerd Font variant (788) that `starship` needs. It runs `brew install git` (852) after the Homebrew installer has already installed the Xcode command-line tools and their Git, giving two Gits, against the one-route rule (118-120). It has no `set -euo pipefail`, which 04b calls 'the most valuable line in any script' (701-702).
Why it matters: The script is the chapter's capstone artifact, and students copy it verbatim.
Fix: Use `font-jetbrains-mono-nerd-font`, drop `git` from the `brew install` line (or say why Homebrew's Git is preferred and remove the other), and add `set -euo pipefail` after the shebang.

### B-tool1-27
File: analysis/report/05-git-solo.qmd
Line: 749
Quote: Submitted to JBS 2026-06-15
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.6
Problem: 'JBS' is never expanded. Line 529 names a 'Journal of Biostatistics'. To a biostatistician, JBS means the *Journal of Biopharmaceutical Statistics*, and the field's flagship is titled *Biostatistics*. The example invites confusion, and it breaks the house rule that every acronym is expanded at first use.
Why it matters: The example is minor, but readers in this audience will notice it.
Fix: Use *Biostatistics* at 529 and tags `v1.0-biostat-submission` with 'Submitted to Biostatistics 2026-06-15', or name a clearly generic 'the journal'.

### B-tool1-28
File: analysis/report/05b-git-teams.qmd
Line: 497
Quote: A conflict in `renv.lock` looks like a JSON (JavaScript Object Notation) merge failure, but it is a real dependency disagreement.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: fix for Finding 18 incomplete
Section: 5.3
Problem: Finding 18 recorded that 05b depends on later chapters, including `renv.lock` conflicts before `renv` is introduced. Part 5.2 planned 'renv conflicts deferred'. The current text still teaches `renv::restore()` and `renv::snapshot()` here (499-502, 'explains the three verbs' points forward), plus `git checkout origin/main -- renv.lock` (515) and the `_freeze/` tradeoff (544-551, Quarto comes in core week 8). It also requires the @sec-ci workflow (302-303, 317).
Why it matters: For a week-3 core reader, these paragraphs are unexplained jargon in a chapter that is otherwise self-contained.
Fix: Cut 497-502 to one sentence ('Lockfiles and caches conflict too; @sec-renv and @sec-quarto show how to resolve them by regenerating'), and move the `renv.lock` procedure to 08-renv, where the reader knows the verbs. Keep the `--theirs` Pitfall with a neutral example file.

### B-tool1-29
File: analysis/report/05-git-solo.qmd
Line: 477
Quote: or let `gh auth login` create and store one
Severity: minor
Viewpoint: student
Evidence: inferred (gh's login flow issues an OAuth token, not a fine-grained personal access token; not checked against current gh documentation)
Prior: new
Section: 5.2
Problem: The PAT row conflates two things. `gh auth login` stores an OAuth token for `gh` and can configure Git to use it; it does not create the fine-grained, expiring PAT described in the same cell. Neither row says where Git keeps a manually created PAT, which requires a credential helper (Git Credential Manager on Windows, the macOS keychain helper, or `gitcreds` from R). Without one, Git asks for the token at every push. The table also omits that some campus networks block port 22, for which GitHub offers SSH over port 443.
Why it matters: Authentication is the step where students most often stall when working alone.
Fix: Split the row: 'Easiest: `gh auth login` (stores a token and sets up Git for you).' 'Manual PAT: create a fine-grained token, then store it with `gitcreds::gitcreds_set()` or your OS credential manager.' Add one line under the table: 'If SSH times out on a campus network, use HTTPS or GitHub's SSH-over-443 host.'

### B-tool1-30
File: analysis/report/04-workstation.qmd
Line: 599
Quote: the Linux Secret Service
Severity: minor
Viewpoint: student
Evidence: inferred (WSL and headless Linux typically run no Secret Service daemon; keyring then errors or needs a file backend; not tested)
Prior: new
Section: 5.2
Problem: The chapter recommends WSL as a first-class Windows route (242-263), then recommends `keyring`'s OS store as the better place for secrets, without noting that the store is usually absent under WSL and on servers.
Why it matters: A WSL student following the recommended route gets an error on the security step and may fall back to a plain-text token in a script.
Fix: Add: 'Under WSL or on a server without a desktop, the Secret Service is usually absent; use `~/.Renviron` with `chmod 600`, or `keyring`'s encrypted file backend.'

## Notes for the lead

- Severity count: 1 blocking, 12 major, 17 minor (30 findings).
- Prior fixes confirmed present in the current source (not re-raised): 02b Safe Harbor date-shifting and hashing (Part 6 Tier 1); 05b conflict resolution now differs from both sides and the `soln-05b-2` counts are computed; 05b `merge=ours` and `--theirs`-under-rebase text corrected; 05 `.gitignore` now written with `printf` and includes `.Renviron`; 05 stash and reflog expiry facts corrected; 04 `quarto-required` key; 04 `install.packages()` and `renv.lock`; the zzgit footnote rewritten per 13.6 item 2; the zzvim-R wording per 13.6 item 3 (04:718-723 now says R.nvim and states the cross-reference limitation).
- Author-tool compliance in my files: zzgit (05:176-185) and zzvim-R (04:718-723) are both introduced after the community tool, labeled 'in-house', and state their limits at the point of use. Compliant.
- Cross-chapter: the HF-HOME 'IDs assigned in enrollment order' claim (02b:319-320) should be checked against `R/hfhome.R` by the E-data2 owner of 02c. The 04 versus 08 macOS renv path discrepancy (voice-pass item) was not rechecked against 08. 01-why and 03 own the 'readmissions' narrative, which 05 and 05b reuse without data. Harmless, but the plan wanted HF-HOME carried throughout.
- Core-path coherence (for J-cross and I-close): 02b (core) depends on 03 (non-core); 04b is 'optional for everyone' while core chapters 05 and 05b assume its skills; 05b exercise 1 depends on @sec-ci (core week 9).
- Not checked: HHS 2012 guidance text (intervals under Safe Harbor); whether Homebrew still resolves the `r` cask token; admin requirements of RStudio, Quarto, Rtools, and Git for Windows; whether GitHub allows selecting a required status check that has never run; whether current macOS ships `md5sum`; zsh comment behavior (inferred from the default options, not run).
