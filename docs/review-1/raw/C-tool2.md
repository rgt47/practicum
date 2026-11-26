# Raw report C-tool2
*2026-11-26 09:24 PST*

## Header
- Agent: C-tool2
- Files read in full: analysis/report/08-renv.qmd (773 lines), analysis/report/09-docker.qmd (1004 lines), analysis/report/10-zzcollab.qmd (1817 lines), analysis/report/21-ai-coding.qmd (1262 lines)
- Files only inspected: REFACTOR-PLAN.md (lines 132 to 210, 1616 to 1684, 2037 to 2146, 2486 to 2645, 2728 to 2857, 2989 to 3394); docs/voice-pass-concerns.md (in full, 348 lines); analysis/report/preface.qmd (lines 215 to 245, core table); analysis/report/_quarto.yml (chapter order); renv.lock (R version, renv version, Hash field count); ~/prj/sfw/07-zzcollab/zzcollab/templates/bundles.yaml and templates/Makefile (profiles, targets, RStudio port and password); local ellmer 0.4.1 NEWS.md; grep of DEEP-REVIEW.md, REVIEW-CHECKLIST.md, STA199-ASSESSMENT.md, docs/review-white-paper.md for my file prefixes (no substantive prior findings on these four chapters beyond those already in the plan and voice-pass file)
- Code executed: No code executed
- Web sources opened: 2 (rocker-project.org r-ver page; docs.docker.com Docker Desktop license page; both cited in findings)

## Chapter summaries
### 08-renv.qmd
- Verdict: The strongest of the four chapters for the stated reader. The opening problem (a silent number change) is concrete, the snapshot/restore direction is taught with a diagram, a table, and a check question, and the dependency-scan blind spot is demonstrated with an executed toy project. Remaining defects are small internal inconsistencies, not conceptual errors.
- Goals: persuasion met; novice access met; accuracy and currency partly (small inconsistencies; P3M dated snapshot is current as of 2026-10); course and self-study met
- Strengths to keep: the status() direction table and the 'which side is the truth' framing; the executed `renv::dependencies()` toy that misses a `character.only` load; the Pitfall on snapshotting after an unreviewed upgrade; the zzrenvcheck paragraph, which now states its limits and keeps `renv::status()` as the authority (rgtlab correction 1 is in place).

### 09-docker.qmd
- Verdict: Technically careful on layer order, digests, `.dockerignore`, localhost binding, and archiving with `docker save`; the executed `sample.kind` demonstration is an effective, honest opening. It fails the student at the first step: there is no installation path for Docker on Windows, on a managed laptop without admin rights, or for an employee whose organization requires a paid Docker Desktop license, and its Apple Silicon advice imposes emulation everywhere. The canonical Dockerfile pins versions (R 4.4.0, Quarto 1.6.40) that contradict the book's own lockfile and the chapter's own rule.
- Goals: persuasion met; novice access partly; accuracy and currency partly; course and self-study partly
- Strengths to keep: the executed R 3.5 versus 3.6 sampler demonstration; the tag versus digest table and the 'a pinned digest ages into a liability' trade-off; the five-row build-failure table; the archive-and-reload verification by image ID; the Nix aside's honest 'learn the mainstream path first' conclusion.

### 10-zzcollab.qmd
- Verdict: The chapter now teaches the community path first (criteria from Marwick et al., the `rrtools` layout, hand assembly, a tool-neutral audit function, and package development without any framework), and a reader without `zzcollab` can follow every section except the optional one and Exercise 7. Compliance is incomplete in two respects: `zzcollab` is named and promoted four times before the disclosure, and the disclosure omits validation status. The display-only `R CMD check` output is fabricated and inconsistent with the code above it.
- Goals: persuasion met; novice access partly (35 minutes is optimistic for 1,817 lines including package development); accuracy and currency partly; course and self-study met
- Strengths to keep: the checksum manifest with an executed Pitfall that turns a hand edit into an error; `audit_pillars()` as a tool-neutral, executed check with an explicit 'structural check, not a test' caveat; the fresh-clone rebuild as the real test; the `.Rprofile` Pitfall drawn from the book's own build; the 'by hand versus framework' cost table.

### 21-ai-coding.qmd
- Verdict: A distinctive and mostly well-judged chapter: the four Cs, executed planted bugs each with a one-line assertion, a clear 'send structure, not data' table, agent-safety rules, and an LLM-evaluation section that a data science reader will value. The governance section has three material gaps for the stated reader (consumer versus institution-licensed accounts, live-session tools that expose loaded data, and sandboxing agents away from secrets), one example that no longer runs against current `ellmer`, and an overclaim in the book's own AI disclosure.
- Goals: persuasion met; novice access met; accuracy and currency partly; course and self-study met
- Strengths to keep: the opening story and its executed `nobs()` assertion; the failure catalog table; the `git diff --stat main -- inst/tinytest/` check for weakened tests; slopsquatting with a primary citation; the confusion-matrix argument in the evaluation section; the 'when not to reach for an LLM' section.

## Findings

### C-tool2-01
File: analysis/report/21-ai-coding.qmd
Line: 971
Quote: chat$extract_data(
Severity: blocking
Viewpoint: student
Evidence: verified (grep -n extract_data /opt/homebrew/lib/R/4.6/site-library/ellmer/NEWS.md, output line 34: '`Chat$extract_data()` -> `chat$chat_structured()` (0.2.0)' listed under ellmer 0.4.0 'deprecated ... methods have now been removed')
Prior: new
Section: 5.4
Problem: The worked LLM-evaluation example calls `chat$extract_data()`, which ellmer deprecated in 0.2.0 and removed in 0.4.0. Against current ellmer the call fails. The same call appears at H-tooling.qmd:189. This was logged as an unchecked lead in docs/voice-pass-concerns.md:98 and is now confirmed. It is precisely the 'Outdated API' failure the chapter's own catalog (line 312) warns about.
Why it matters: A student who copies the chapter's only model-calling example gets an error on the first run, in the chapter whose thesis is that generated code must be checked against current documentation. The irony will not be lost on a skeptical PI.
Fix: Replace with `chat$chat_structured(paste('Dosing instruction:', med_text), type = type_enum(c(...)))` in both 21 and H-tooling, confirm the return type of an enum (character or factor) for the `vapply(..., character(1))` call, and add a sentence: 'This method was renamed in ellmer 0.2.0; the old name now errors, which is the Outdated API row of @tbl-ai-failures in practice.'

### C-tool2-02
File: analysis/report/21-ai-coding.qmd
Line: 819
Quote: The book is correct, to the extent it is, because every claim was verified by hand.
Severity: major
Viewpoint: referee
Evidence: inspected (REFACTOR-PLAN.md lines 2522 to 2530 and 2539 to 2540 list SAS syntax as unverified, second readers for statistical and compliance chapters as outstanding, and student pilots as not done)
Prior: new
Section: 5.5
Problem: The book's own AI disclosure claims that every claim was verified by hand. The project's own record says otherwise: SAS syntax in 22 remains unverified, house rule 14 second readers have not been done, and docs/voice-pass-concerns.md lists dozens of open factual items. Finding C-tool2-01 is a concrete counterexample in this chapter.
Why it matters: The disclosure is the place where a referee or PI judges the book's honesty about its AI use. An overclaim here undermines the provenance norm the chapter teaches (record how output was checked).
Fix: Replace with: 'Every claim was checked by the author, and code that claims an output was executed when the book was built. Some material remains unverified at this printing, notably the SAS syntax in @sec-sas; errata are tracked at <URL>.'

### C-tool2-03
File: analysis/report/21-ai-coding.qmd
Line: 776
Quote: Some tools give the model the documentation of the packages actually installed, and access to the running R session.
Severity: major
Viewpoint: PI
Evidence: inspected
Prior: new
Section: 5.4
Problem: The chapter recommends `btw` over MCP, which can give an agent access to the running R session, without connecting this to its own governance rule. A session that has loaded a real clinical extract exposes those rows to the model provider as readily as pasting them. Table @tbl-ai-data-classes (lines 601 to 607) and the instruction file rule 'Run code only against the synthetic files' do not mention this route.
Why it matters: For this reader the most likely PHI leak is not deliberate pasting but a tool that reads the environment, the console, or printed data frames on the agent's behalf. The chapter is the book's single governance statement (decision 11), so the gap propagates to every LLM callout.
Fix: Add after line 784: 'A tool that reads the running session can read whatever that session has loaded. Connect it only to a session that holds synthetic or public data, never to one in which a restricted extract is loaded, and restrict which of its tools the agent may call.' Add a row or footnote to @tbl-ai-data-classes for 'R session contents, console output, printed data frames'.

### C-tool2-04
File: analysis/report/21-ai-coding.qmd
Line: 603
Quote: Column names, a data dictionary or codebook, a schema, code, error messages, `renv.lock`
Severity: major
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.4
Problem: The 'may go to' column relies on 'Any tool your institution allows', but the chapter never distinguishes an institution-licensed deployment (contractual no-training and retention terms) from a personal consumer account on the same product, which is what most students actually use. Retention and training-on-inputs settings, the decisive variables, are mentioned only for PHI (line 605). Institutional AI-use policies (university IT guidance, IRB conditions) are not named as the thing to read first.
Why it matters: A first-year student's realistic question is 'may I use my free personal account for this homework or my RA work?' The table does not answer it, and the answer differs between public coursework, unpublished lab code, and a PI's grant aims (which are confidential even without PHI).
Fix: Add a short paragraph before the table: 'Which tool counts as allowed depends on the account, not the product name. An institution-licensed deployment usually contracts out training on your inputs and limits retention; a personal account may not. Find your institution's AI-use guidance and your IRB protocol's terms before using any model on research work.' Add a row: 'Unpublished methods, grant text, a PI's unreleased code | Only an institution-licensed deployment, with the PI's agreement.'

### C-tool2-05
File: analysis/report/21-ai-coding.qmd
Line: 620
Quote: keep the agent inside the project directory, and never give it production credentials, cloud keys, or a database password.
Severity: major
Viewpoint: PI
Evidence: inspected
Prior: new
Section: 5.2
Problem: 'Inside the project directory' is the place where the book itself puts `.Renviron` with API tokens (09-docker.qmd:419 to 421 warns about exactly that file) and, often, `analysis/data/raw_data/`. The agent-safety rules give no mechanism to keep an agent from reading those files, and do not mention running the agent in a sandbox, although the reader has just learned Docker in the previous core week. The prompt-injection example (line 627) names `.Renviron` but the defence offered is only 'review any action it proposes'.
Why it matters: Agent safety is a special duty for this chapter in the review brief, and the least-permission rule as written is not operational for a novice: it names a goal, not a configuration.
Fix: Add two rules. 'Keep secrets and restricted data outside the directory the agent can read, or deny reads of `.Renviron`, `.env`, and raw-data paths in the agent's permission settings (@sec-ai-tooling has the syntax as of the dated appendix).' 'For unattended or long agent sessions, run the agent inside a container built from the project's Dockerfile (@sec-docker), with only the project mounted and no credentials passed in.'

### C-tool2-06
File: analysis/report/21-ai-coding.qmd
Line: 188
Quote: re-derived in a fresh session or by a second model, the AI analogue of double programming.
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: Double programming derives its value from independence of the two programmers. A second session or a second model trained on overlapping data shares the same plausible errors (the chapter itself says models 'repeat the same invented names across sessions', line 656). Calling it 'the AI analogue of double programming' overstates its evidential value to a pharmaceutical reader.
Why it matters: Readers headed for regulated work (19, 22) will carry this equivalence into validation practice, where it would not be accepted.
Fix: Replace with: 're-derived in a fresh session or by a second model. This is weaker than double programming, because two models can share an error; for anything reported, the independent reference should be your own derivation.'

### C-tool2-07
File: analysis/report/21-ai-coding.qmd
Line: 980
Quote: model_id = "claude-opus-5-5")
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.4
Problem: A specific model identifier is hard-coded in the chapter body, although decision 11 moved dated tooling to Appendix H and the chapter itself says identifiers are 'retired on a schedule of months' (line 1012). Part 6 of the plan flagged a hard-coded model ID in this chapter (21:525); the pattern persists here.
Why it matters: The example ages in months and contradicts the chapter's own advice; a reader copying it later gets a retired-model error.
Fix: Use a placeholder and point to the appendix: `model_id = '<a current model id; see @sec-ai-tooling>'`, or read it from an environment variable set once in `.Renviron`.

### C-tool2-08
File: analysis/report/21-ai-coding.qmd
Line: 197
Quote: By 2026 the field has a name for the distinction that loop marks.
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.4
Problem: The sentence dates the chapter to a year and presents a recently coined term as settled vocabulary. Similar aging phrases: line 10 ('now write working R for most exercises'), line 302 ('Current models rarely invent functions').
Why it matters: Prompt goal 3 asks the prose to resist aging; this chapter ages fastest of the four.
Fix: 'Practitioners distinguish two ways of working with an agent.' Keep the definitions, drop the year; move any claim about current model capability to the dated appendix.

### C-tool2-09
File: analysis/report/09-docker.qmd
Line: 50
Quote: **You'll need.** @sec-renv for the lockfile, and Docker Desktop (or Docker Engine on Linux) installed.
Severity: major
Viewpoint: student
Evidence: verified (https://docs.docker.com/subscription/desktop-license/, accessed 2026-11-26: free for small businesses under 250 employees and $10 million revenue, personal use, education, and non-commercial open source; paid for larger organizations and government entities)
Prior: new
Section: 5.2
Problem: Docker is a core-path week 4 chapter, but neither this chapter nor 04-workstation (grep finds three passing mentions) tells the reader how to install it. Missing: the Windows requirements (WSL 2 backend, virtualization enabled in firmware), the fact that installation needs administrator rights a university-managed laptop may not grant, and the license terms that make Docker Desktop a paid product for an entry-level engineer at a large company or a government employee (for example at a federal health agency). No fallback is offered (Docker Engine in WSL, Podman, a departmental server or a cloud workspace, or the Apptainer path that 06-cloud teaches but is not in the core).
Why it matters: A student who cannot install Docker in week 4 cannot do Exercises 3 to 5 here, Exercise 9 in 10-zzcollab, or the fresh-clone check that 10 calls 'the test'. The data science engineer reader is the one most likely to hit the license constraint.
Fix: Add an 'Installing Docker' subsection with a three-row table (macOS, Windows with WSL 2, Linux), a sentence on admin rights ('If you cannot install software, ask IT for Docker or use <course server/cloud workspace>'), a dated note on Docker Desktop licensing pointing to the vendor page, and a one-line pointer to Podman as a drop-in CLI and to Apptainer in @sec-cloud-hpc.

### C-tool2-10
File: analysis/report/09-docker.qmd
Line: 178
Quote: Every command in this chapter carries the flag, which costs nothing on an Intel machine.
Severity: major
Viewpoint: student
Evidence: verified (https://rocker-project.org/images/versioned/r-ver.html, accessed 2026-11-26: 'The only platforms available are linux/amd64 and linux/arm64'; arm64 'experimental and only available for rocker/r-ver 4.1.0 or later')
Prior: new
Section: 5.5
Problem: The chapter tells every Apple Silicon user to add `--platform linux/amd64` to every pull, run, and build, and justifies it by 'Many R images ... target x86_64 only'. `rocker/r-ver`, the chapter's recommended base, publishes arm64 images, and the canonical Dockerfile already handles arm64 through `dpkg --print-architecture`. The flag is free on Intel but forces QEMU or Rosetta emulation on Apple Silicon, which makes package compilation in the restore layer several times slower and makes RStudio Server under emulation slow. The trade-off is not stated.
Why it matters: Apple Silicon is the most common laptop among the stated readers. The first `docker build` they run will be slow under emulation, and they will not know why or that a choice exists.
Fix: Replace lines 174 to 179 with: 'On an Apple Silicon Mac, Docker builds arm64 images by default. That is fine for local work on `rocker/r-ver`. Add `--platform linux/amd64` when the image must run on an x86_64 server or when the base image is amd64-only; expect builds under emulation to be several times slower. For an image you will share, build both with `docker buildx` (@sec-docker-failures).' Drop the flag from commands that are only local.

### C-tool2-11
File: analysis/report/09-docker.qmd
Line: 331
Quote: This is the book's one canonical Dockerfile, and @sec-renv and @sec-rrtools use it unchanged.
Severity: major
Viewpoint: student
Evidence: inspected (renv.lock line 3 records R 4.6.1; 09-docker.qmd:341 and 10-zzcollab.qmd:796 hard-code `FROM rocker/r-ver:4.4.0`; 09-docker.qmd:391 to 392 quotes the resulting mismatch message)
Prior: new
Section: 5.4
Problem: The canonical Dockerfile hard-codes R 4.4.0 (April 2024) and Quarto 1.6.40, and the chapter instructs readers to copy it. The book's own lockfile records R 4.6.1, so the canonical file applied to the book itself produces exactly the mismatch that the Pitfall at line 387 warns about (the Pitfall even quotes 'lockfile was generated with R 4.6.1'). A student installing R in late 2026 will also have R 4.5 or later. Nothing in the file marks the version as a value to replace. Separately (inferred), a lockfile whose repository is `cloud.r-project.org`, as the book's is, makes `renv::restore()` on Linux compile every package from source, because CRAN serves no Linux binaries; the P3M advice in 08-renv.qmd:406 to 418 is not carried into the canonical file.
Why it matters: The book's one Dockerfile models the error it teaches against, and a novice copying it verbatim will not read the Pitfall as applying to their file. Source compilation also turns a first build into a long wait with system-library failures (09's own failure table).
Fix: Rewrite the first lines as `ARG R_VERSION=4.6.1` and `FROM rocker/r-ver:${R_VERSION}`, with a comment 'set to renv::lockfile_read('renv.lock')$R$Version', and move the Quarto version into the 'As of' box (house rule 9). Add one line before the restore that points renv at a dated P3M snapshot with Linux binaries, or tell the reader to snapshot against P3M as 08 describes.

### C-tool2-12
File: analysis/report/09-docker.qmd
Line: 836
Quote: by the hash of its own inputs. Two builds from the same Nix expression on two machines produce bit-identical results.
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: Nix guarantees that the same declared inputs are used; it does not guarantee bit-identical outputs. Bit-for-bit reproducibility depends on the build itself being deterministic, which the reproducible-builds effort shows is not universal in nixpkgs. The paragraph also calls the store 'content-addressed' (line 835) while describing input addressing ('keyed by the hash of its own inputs'); default Nix store paths are input-addressed. The Check answer (line 910) repeats 'content-addressed pin'.
Why it matters: The aside's honest comparison rests on an overstated guarantee, and a referee who knows Nix will discount the rest of the comparison.
Fix: 'Its store paths are derived from a hash of every declared input, so two machines building the same Nix expression use exactly the same inputs; most, though not all, packages then build to identical bytes.' Replace 'content-addressed' with 'input-addressed' at lines 835, 881, and 910.

### C-tool2-13
File: analysis/report/09-docker.qmd
Line: 10
Quote: `renv` could not have caught it, because no package changed.
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: `renv.lock` records the R version, and `renv::restore()` reports a mismatch with the running R (the chapter says so at line 391, and 08-renv.qmd:375 to 377 too). A lockfile would have flagged R 3.5 versus 3.6; what renv could not do is install the matching R. The story is also presented as fact without a source or an 'illustrative' label.
Why it matters: The overstatement understates what the previous chapter's tool does and blurs the precise division of labor the book wants students to learn.
Fix: '`renv` would have recorded the difference, since the lockfile notes the R version, but it could not have fixed it, because no package changed.' Label the anecdote as a composite or cite it.

### C-tool2-14
File: analysis/report/09-docker.qmd
Line: 884
Quote: The clusters of @sec-cloud-hpc are exactly such a system, though they typically lack Nix as well.
Severity: minor
Viewpoint: student
Evidence: inspected (grep: Apptainer appears in 06-cloud.qmd, F-glossary.qmd, 01-why.qmd, and in the 10-zzcollab pillar table, never in 09-docker.qmd)
Prior: new
Section: 5.3
Problem: The core Docker chapter acknowledges that clusters lack Docker but does not say that Apptainer runs the same image there (`apptainer pull ... docker://`), which 06-cloud teaches. 06-cloud is not in the one-quarter core, so a core-path student who must run on a university cluster has no pointer.
Why it matters: For data science and genomics readers the cluster is often the main compute; without the bridge they may conclude Docker skills do not transfer.
Fix: Add to the cheat sheet or to the archiving section: 'On a shared cluster without Docker, Apptainer runs the same image: `apptainer pull analysis.sif docker://ghcr.io/<user>/<image>:<tag>` (@sec-cloud-hpc).'

### C-tool2-15
File: analysis/report/10-zzcollab.qmd
Line: 1575
Quote: The warning above is deliberately left in to show what the check is for.
Severity: major
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The `devtools::check()` output at lines 1563 to 1573 is hand-typed and cannot be what the code above produces. The roxygen block at 1513 to 1534 documents `@param outcomes`, so 'Argument items with no description ... outcomes' would not appear. The text then says the warning catches a mistyped `@param`, which produces a different message ('Documented arguments not in \usage'). The function uses bare `ascertained` and `event_30d` inside `dplyr::mutate()`, which `R CMD check` reports as a 'no visible binding for global variable' NOTE, yet the output shows 0 notes. `License: MIT + file LICENSE` with no LICENSE file would also be reported. Lines 1580 to 1581 claim the check verifies that `NAMESPACE` matches roxygen2, which it does not. Logged as an unchecked lead in docs/voice-pass-concerns.md:175 to 180; confirmed here by reading.
Why it matters: House rule 5 forbids hand-typed output that claims to be real, and this is the book's only treatment of `R CMD check` (Gap 3). A student who runs the example sees different output and learns to distrust the book.
Fix: Run the check once on a real toy package (in a temporary directory, as the chapter does elsewhere) and paste the actual output, labeled with the date and versions; or delete the output block and describe the NOTE that will appear, with its standard remedy (`.data$ascertained` or `utils::globalVariables()`), and add a LICENSE file to the example. Delete the `NAMESPACE` claim.

### C-tool2-16
File: analysis/report/10-zzcollab.qmd
Line: 1237
Quote: `zzcollab` is the author's in-house framework (@sec-lab-software).
Severity: major
Viewpoint: PI
Evidence: inspected (REFACTOR-PLAN.md line 3167: zzcollab 0.2.0, tests 'mostly argument and git handling'; line 3161: 'None of the packages is on CRAN; all are GitHub-only with a single maintainer')
Prior: fix for Finding 29 incomplete
Section: 5.6
Problem: Decision 5 requires each `zz*` tool to be presented 'with its validation status', and the review prompt requires disclosure at the point of use. The disclosure appears only at line 1237, after `zzcollab` has been named or recommended at lines 94, 125, 417 to 419, 596, and 1176 (the comparison table that recommends it for 'A group producing many projects') and in the Exercise 6 solution (line 1225). The disclosure states authorship but no validation status: no mention that it is GitHub-only, single-maintainer, not on CRAN, that its tests are mostly argument and Git handling, and that the shell scaffold is untested by the plan's review. The chapter's anchor and file name (`sec-zzcollab`, `10-zzcollab.html`) also brand a tool-neutral chapter with the author's tool, which a reader sees in every HTML URL and cross-reference link.
Why it matters: The skeptical PI's first question about a textbook that recommends its authors' own software is 'who wrote it and how well is it tested'. The answer arrives after the recommendation and is half given.
Fix: At the first mention (line 94 or 417), add 'the author's own framework, optional (@sec-zzcollab-optional)'. In the 1235 section, add one sentence: 'Its status as of October 2026: GitHub only, one maintainer, not on CRAN; its test suite covers argument and Git handling, not the generated Docker builds.' Consider renaming the anchor to `sec-compendium` and the file to `10-compendium.qmd` (with a redirect), matching the chapter title.

### C-tool2-17
File: analysis/report/10-zzcollab.qmd
Line: 417
Quote: `zzcollab` (@sec-zzcollab-optional) is one, and it scaffolds and audits all five.
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: The chapter contradicts this later. Line 1304 to 1305 says `make check-renv` 'does not build the Dockerfile or inspect `.Rprofile` or the data', and the table at line 1176 lists 'dependency checks' only. Data verification is a separate target (`make verify-data`), and nothing in the described tool compares the Dockerfile tag with the lockfile's R version, which is the audit's first row.
Why it matters: An unqualified capability claim for the author's tool, made before the disclosure, is the pattern decision 5 was meant to remove.
Fix: 'Some frameworks automate parts of the pillars; `zzcollab` (@sec-zzcollab-optional), the author's own, scaffolds all five and checks dependencies and data, but does not audit the Dockerfile against the lockfile.'

### C-tool2-18
File: analysis/report/10-zzcollab.qmd
Line: 396
Quote: They are tool-neutral roles.
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.6
Problem: The Five Pillars are introduced with the authority of the Marwick et al. criteria but carry no citation; they originate as the authors' own framing (they are zzcollab's documented 'Five Pillars'). Decision 5 keeps them as the durable idea, which this finding does not reopen; the issue is attribution. The list is also R- and renv-specific in one row (`.Rprofile` as a pillar is an activation mechanism, not a layer), which the 'tool-neutral' label obscures for a data science reader using Python.
Why it matters: A referee reads an uncited named framework as an established standard; a data science reader will not recognize it from other literature.
Fix: Add: 'The Five Pillars are this book's own checklist, developed with the author's `zzcollab` framework; they operationalize the Marwick et al. criteria above.' In the table, call pillar 3 'Activation (`.Rprofile` in R)'.

### C-tool2-19
File: analysis/report/10-zzcollab.qmd
Line: 658
Quote: We analyzed `{{r}} nrow(d)` patients from the institutional
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.2
Problem: The 'all a compendium needs' paper example (line 642) uses an object `d` that is never created; the step a novice most needs (reading derived data from `../data/derived_data/` with a path that works from `analysis/paper/`, the exact `.Rprofile` and working-directory trap described at line 757) is missing. The example is also an observational EHR cohort on readmission titled 'Effect of post-discharge home health visits' (line 646), while the running study HF-HOME, used in every executed chunk of the chapter, is a randomized trial of the same intervention. The causal title on an adjusted observational estimate conflicts with the book's habit 11 (match the verb to the evidence).
Why it matters: Cumulative Exercise 9 asks the student to write exactly this file; the model they copy will not run, and the switch between an RCT and an observational cohort on the same question invites confusion.
Fix: Rewrite the example on HF-HOME: a setup chunk reading `here::here('analysis', 'data', 'raw_data', 'hfhome', 'outcomes.csv')` (or the derived file), then the 30-day risk by arm computed inline, with the title 'Post-discharge home health visits and 30-day readmission or death: the HF-HOME trial'.

### C-tool2-20
File: analysis/report/10-zzcollab.qmd
Line: 757
Quote: R reads `.Rprofile` from the directory it starts in, then from your home directory.
Severity: minor
Viewpoint: referee
Evidence: inspected
Prior: new
Section: 5.5
Problem: R reads the first user profile it finds: the one in the current directory if present, otherwise the one in the home directory. It does not read both. The sentence implies both run, which would also mean a home `.Rprofile` always runs.
Why it matters: Students who debug startup behavior with this model will look for interactions between two files that never both execute.
Fix: 'R reads one user profile at startup: `.Rprofile` in the directory it starts in if there is one, otherwise the one in your home directory (see `?Startup`).'

### C-tool2-21
File: analysis/report/10-zzcollab.qmd
Line: 436
Quote: Remove the Dockerfile and the R
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: The caption of @fig-five-pillars says removing the Dockerfile leaves packages 'no operating system to install onto' and removing the lockfile leaves source code 'no packages'. Both are false and contradict the table directly above (line 404 to 405), which correctly says the packages install onto a different R and a collaborator's newer packages are used. The stack metaphor teaches 'absence means failure to run' where the chapter's whole argument is 'absence means silently different results'.
Why it matters: The silent-failure idea is the book's spine (REFACTOR-PLAN.md executive summary); this caption teaches the loud-failure version.
Fix: 'Remove the Dockerfile and the packages install onto whatever R and system libraries the machine has; remove the lockfile and the code runs on whatever package versions are installed. Either way the analysis runs, and the numbers may differ.'

### C-tool2-22
File: analysis/report/10-zzcollab.qmd
Line: 1344
Quote: The target publishes port 8787 on all of your machine's network interfaces.
Severity: minor
Viewpoint: PI
Evidence: inspected (~/prj/sfw/07-zzcollab/zzcollab/templates/Makefile lines 283 to 287: `-p 8787:8787`, echoes 'Password: rstudio')
Prior: new
Section: 5.5
Problem: The book accurately discloses that the author's tool runs RStudio Server on all interfaces with a fixed password, which is the configuration 09-docker.qmd:586 to 590 teaches against. The same section notes that `make check-renv` installs `zzrenvcheck` unpinned from GitHub HEAD (line 1292 to 1293), contradicting the pinning habit of 08. Disclosure is honest, but the book is recommending (for groups, line 1176) a tool whose defaults violate two of its own rules.
Why it matters: A PI reading the security and pinning chapters will notice that the authors' tool does not follow them.
Fix: Fix both in zzcollab (bind `127.0.0.1:8787`, read `PASSWORD` from the environment; install `zzrenvcheck` at a pinned tag), as rgtlab correction 4 anticipated, then shorten the caveats. Until then, add 'Do not use `make rstudio` on a shared or public network' to the cheat sheet.

### C-tool2-23
File: analysis/report/10-zzcollab.qmd
Line: 1394
Quote: Neither package needs an extra system library.
Severity: minor
Viewpoint: student
Evidence: inferred
Prior: new
Section: 5.5
Problem: `lme4` depends on `nloptr`, whose source build needs CMake (or a system NLopt) when no Linux binary is available. Whether a binary is available depends on the repository renv restores from (see C-tool2-11). The claim is true only under P3M binaries.
Why it matters: A student following the check answer in a container restoring from CRAN source may meet a build failure the chapter told them would not happen.
Fix: 'Neither needs an extra system library when packages come as binaries (P3M); built from source, `lme4`'s dependency `nloptr` needs `cmake`.'

### C-tool2-24
File: analysis/report/10-zzcollab.qmd
Line: 1358
Quote: `rocker/tidyverse` | 1.2 GB
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: Image sizes disagree between chapters: 09-docker.qmd:238 and 240 give `rocker/r-ver` about 0.8 GB and `rocker/tidyverse` about 3 GB; here they are 650 MB and 1.2 GB. Line 1276 to 1277 gives a `rocker/r-ver` digest example for the `tidyverse` profile, which uses `rocker/tidyverse`. Logged open in docs/voice-pass-concerns.md:169 to 174 and 230 to 231.
Why it matters: Small, but it is the kind of cross-chapter inconsistency that erodes trust in perishable numbers.
Fix: Give sizes once, in 09's table, marked 'as of' with the date, and refer to it from 10; change the digest example to `rocker/tidyverse:4.6.0@sha256:...`.

### C-tool2-25
File: analysis/report/08-renv.qmd
Line: 579
Quote: -m "Submitted to journal; renv.lock pins R 4.4.0, dplyr 1.1.4"
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.5
Problem: The chapter repeatedly and correctly says the lockfile records R but does not pin or install it (lines 281, 375 to 377, 671 to 672). The tag message model says the lockfile 'pins R 4.4.0'.
Why it matters: Students copy commit and tag messages verbatim; this one teaches the misconception the chapter works to remove.
Fix: `-m 'Submitted to journal; renv.lock records R 4.4.0 and dplyr 1.1.4'`.

### C-tool2-26
File: analysis/report/08-renv.qmd
Line: 563
Quote: saveRDS(results, "before-upgrade.rds")
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.2
Problem: The week-8 upgrade sequence installs a new `dplyr` into a session in which the old one is loaded, then compares with `results` without showing that R was restarted and the analysis re-run to recreate `results`. As written, `all.equal()` compares the old object with itself, or uses a mix of package versions.
Why it matters: This is the chapter's demonstration of the habit 'compare before you snapshot'; done as shown it always reports equality.
Fix: Insert after `install.packages('dplyr')`: '# restart R, then re-run the analysis to recreate results', and rename to `results_new` before `all.equal(readRDS('before-upgrade.rds'), results_new)`.

### C-tool2-27
File: analysis/report/08-renv.qmd
Line: 131
Quote: #> [1] "/path/to/project/renv/library/macos/R-4.4/x86_64"
Severity: minor
Viewpoint: student
Evidence: inspected
Prior: new
Section: 5.6
Problem: The macOS example shows an Intel path, and 04-workstation (about line 434) shows `aarch64-apple-darwin20`; current renv paths include the full platform triplet. Logged open in docs/voice-pass-concerns.md:202 to 204.
Why it matters: Minor, but a student comparing their output will see a different path and wonder whether something is wrong.
Fix: Use `renv/library/macos/R-4.6/aarch64-apple-darwin20` (or a placeholder `<platform>`) consistently in 04 and 08.

## Notes for the lead

- Author-tool compliance summary for my files. 08: compliant (community tool first; `zzrenvcheck` labeled 'in-house' at first mention with limits; rgtlab correction 1 present). 09: no `zz*` mention. 10: community path first and followable without `zzcollab` (only Exercise 7 needs it, and it is labeled); disclosure late and without validation status (C-tool2-16, -17, -22); Five Pillars uncited (C-tool2-18). 21: no `zz*` tool; the book's own AI disclosure is present (line 811) but overclaims (C-tool2-02).
- Cross-chapter: `chat$extract_data()` also at H-tooling.qmd:189 (same fix as C-tool2-01). ellmer 0.4.0 NEWS (line 31) says `chat_claude()` is 'no longer deprecated and is an alias for `chat_anthropic()`'; H-tooling.qmd:56 and G-instructor-guide.qmd:494 describe `chat_claude()` as older usage, and Part 6 of the plan records it as superseded. That statement may now need softening; owners of H and G should check.
- One-quarter core: all four of my chapters are core (weeks 3 to 5). 10 depends on Quarto (week 8) but says so and supplies the minimum (lines 76 to 78), which is adequate. 09 points to the cluster path in 06, which is not core (C-tool2-14). No core chapter in my set depends on 10b, 11, or 06 for anything essential beyond that.
- Windows and no-admin failure paths: none of the four chapters addresses them; Docker is the sharpest case (C-tool2-09). Coordinate with B-tool1 (04-workstation) so the fix lands in one place.
- Docker Desktop licensing is relevant to the data science engineer reader and to government employees; K-web may want it in the currency checklist.
- Not checked: the hard-coded rocker digest at 09-docker.qmd:262 (whether it still resolves on Docker Hub); ICMJE January 2026 AI section (21:805); whether Claude Code and other agents read `AGENTS.md` (21:716); the Hash-field statement at 08-renv.qmd:289 is consistent with the book's own lockfile (renv 1.2.3, zero `Hash` entries by grep) but I did not check renv's NEWS for when the field was dropped. The 35-minute reading time for 10 (1,817 lines) looks low.
- docs/voice-pass-concerns.md lists several open items in my chapters that I confirmed (extract_data, R CMD check output, image sizes, macOS path); items I did not raise and the lead may want to close: 21:936 redefines `hf()` (harmless), 10:1171 cites `@marwick2018packaging` for the `rrtools` row where `@marwick2018rrtools` is meant, 10:1479 'nine lines'.
