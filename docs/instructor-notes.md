# Instructor Notes: Chapter Sources and Revision History
*2026-11-29 17:30 PST*

These notes are the 'Chapter sources and rationale' section of the
book's instructor guide (`analysis/report/G-instructor-guide.qmd`,
lines 37 to 1303 at commit `20f1b99`), moved here verbatim in
Phase Q (decision 31a) because they record the author's revision
history rather than guidance for an adopting instructor; `@sec-`,
`@tbl-`, and `[@key]` references are the book's own identifiers and
do not resolve in this file.

## Chapter sources and rationale

Each entry records the lecture notes, courses, and prior
material a chapter draws on, and the reason it is in the book.
This material previously opened each chapter; it moved here so
that chapters open with the problem they solve. Entries follow
the book's order, Parts I to VIII, followed by the two appendices
that this edition split from chapters.

### Why Reproducible Research

*Sources.* Adapted from the author's lecture notes and supporting
materials for a graduate practicum in biostatistics. The cases are
from Baggerly and Coombes (2009), the Institute of Medicine (2012)
report on the Duke trials, and Herndon, Ash, and Pollin (2014); the
taxonomy is Goodman, Fanelli, and Ioannidis (2016), with the
vocabulary of the NASEM (2019) report.

*Rationale.* The chapter motivates the rest of the book, and every
later chapter is a specific tool for clearing the reproducibility
bar in a specific way. It opens with the Duke genomics case
because it is a biostatistical failure with patient consequences,
found by biostatisticians. The cases section names the book's
motto, 'make silent failures loud', and points to the habit list
in @sec-habits. The federal-mandate argument is reduced to two
sentences and a pointer to @sec-federal, which owns the policy
detail. The former 'Orientation' and 'statistician's contribution'
material is kept. The entropy paragraph opens @sec-why-failures,
and the three workflow judgments are a subsection of the anatomy
section. The executed 'break it, then fix it' example uses the
HF-HOME baseline file and base R only, so it runs offline in under
a second. Its unseeded half deliberately produces different output
on every build. The former Further reading items not kept in the
chapter are useful for instructors who want more. They are
Peng (2011) in *Science*; Sandve et al. (2013) and Wilson et al. (2017), two
widely assigned 'simple rules' papers; Gentleman and Temple Lang
(2007), which introduced the research compendium; Marwick's
`rrtools` (2018); Wilkinson et al. (2016) on the FAIR principles;
and the TIER Protocol (`projecttier.org`), a compendium template
for the social sciences. The former exercise asking students to
write a one-page reproducibility policy for a research group was
cut; it works well as an in-class group activity.

### Team Science for Biostatisticians

*Sources.* Adapted from the author's lecture notes and supporting
materials for a graduate practicum in biostatistics; Slade et al.
[@slade2023team] for the survey evidence on team-science skills;
the ICMJE recommendations [@icmje2026] and the CRediT taxonomy
[@brand2015beyond] for authorship.

*Rationale.* The technical skills elsewhere in the book are useful
only if students can apply them on a team. The team context is
governed by social and procedural conventions more than by
software. The chapter is built around one recurring collaborator,
Dr. X, the heart-failure investigator whose first email opens it.
Dr. X is carried from intake through the scope of work, a
disagreement, and authorship of the trial paper. At intake, the
immortal-time and confounding red flags turn an observational
question into the HF-HOME trial. Results communication was reduced
to the points other chapters rely on (the three registers of a
claim, effect size before p-value, confidence versus prediction
intervals). It also gives a pointer to @sec-communicating, which
owns the memo, talk, and reviewer response. The exercises are
scenarios with model answers, so the chapter can be assigned
before students have collaborations of their own. A single 'own
work' exercise remains.
A later edition added a second scenario, the client-intake
role-play in @sec-team-science-intake-practice, graded by the rubric below.

*Grading rubric: the client-intake role-play.* Three parts, scored
separately. A strong answer on one part does not offset a weak
answer on another.

(a) *Clarifying questions.* Strong: questions are ordered by what
they gate (scope and comparison group before logistics), each is
tied to a specific ambiguity in the transcript (the protocol
change, the undefined comparator, the vague data-sharing answer),
and at least one surfaces that 'working' is undefined. Weak: a
generic checklist not keyed to this transcript, questions that
presuppose the analysis, or fewer than three distinct ambiguities
addressed.

(b) *Restated question.* Strong: names population, exposure (fixed
at a defined time, not 'got a visit' with no window), comparator,
outcome, and time window in one or two sentences, and drops the
percent-reduction framing as a reporting format rather than
folding it into the question. Weak: restates the request almost
verbatim, omits the comparator or time window, or silently accepts
the protocol change or dose question as already settled.

(c) *Disguised design decisions.* Strong: identifies at least two
of the three (outcome ascertainment limited to the hospital's own
records; dose-as-exposure confounded with prognosis; pooling
across a protocol change masking an interaction), states the
decision each requires, and explains why more data cannot resolve
it alone. Weak: treats these as data-quality or logistics issues,
or names only one decision.

A pass requires at least a strong answer on (b). A wrong restated
question invalidates the rest of the exercise, however good the
clarifying questions were.

### De-identification and Data Ethics

*Sources.* Karl Broman's *Tools for Reproducible Research*
[@broman2019tools4rr] and the Johns Hopkins statistical-computing
sequence [@hopkins-biostat776-2024], the two peer curricula that
treat de-identification and human-subjects protection explicitly;
the HHS de-identification guidance [@hhs2012deident]; Sweeney
[@sweeney2002kanonymity] for the Weld case and k-anonymity.

*Rationale.* A biostatistician working with clinical data handles
protected health information on the first day, and the
obligations that attach to it are not optional. The survey of peer
curricula (@sec-peer-survey) found the topic absent from most
programs. For a book aimed at students who will spend their
careers with clinical data, that omission would be indefensible.
The chapter opens with the Weld re-identification because it shows
the mechanism (quasi-identifiers combine) without any technical
apparatus. Its compliance content was corrected during the
revision (Safe Harbor versus Expert Determination labeling, the
164.514(c) rule on re-identification codes, the limited data set
with a DUA). Before it is assigned, it should be read by a second
reader with privacy or compliance expertise, such as a privacy
officer. This edition split the chapter. Sections 1 to 4 (promise,
pathways, transformations, obligations) remain here in Part I,
with no executed code. The two HF-HOME releases and the
residual-risk section moved to @sec-deident-practice in Part III.
Part I gained a decisions cheat sheet and an intake-reply
cumulative exercise.

### The Unix Shell

*Sources.* The working subset taught by the Software Carpentry
lesson 'The Unix Shell', by Berkeley STAT 243
[@berkeley-stat243-2024], and by Karl Broman's reproducibility
course [@broman2019tools4rr]. The peer survey (@sec-peer-survey)
found the command line taught explicitly in all three and in Data
Carpentry. The Practicum had previously assumed the shell rather
than taught it.

*Rationale.* The shell is the foundation under the rest of the
toolkit. Docker is driven from it, Git began as a set of shell
commands, and every computing cluster is reached through it. The
chapter now opens with the HF-HOME CRF export. Its planted
byte-order mark and CRLF line endings make two quick `grep` counts
return 0. The first thing students learn about the shell is
therefore the book's motto in miniature: a correct command on
bytes you cannot see returns a plausible wrong answer. Every
closed exercise runs against the shipped HF-HOME files, and each
key is computed in R from the same bytes at render time. This also
teaches the habit of confirming a shell count in R (the
shell-versus-R table is the bridge to @sec-wrangling). Shell
commands that only read files run at render as `bash` chunks. The
one that demonstrates truncation by redirection works on a copy in
a `mktemp -d` directory and deletes it. The `check-raw.sh` script
is displayed once and executed from the same source through
`knitr::knit_code`. The `file` command is demoted to a footnote,
for two reasons. Versions with a CSV test (5.41 on macOS) report
only 'CSV text' for a file with a BOM and CRLF endings, and
minimal containers lack it. `od -c` and `cat -e` are taught
instead. The former 'statistician's contribution' judgments
(script rather than click, respect destructive commands, inspect
before loading, keep the shell out of the analysis proper) are
placed in the sections where each arises. The former open-ended
exercises 1, 2, and 4 became closed exercises on HF-HOME, so that
each has a key. Exercise 3 (which large files belong out of Git)
is folded into the search section's prose, and exercise 5 (compare
`grep` with an editor's search) was cut. The
'echo before rm' rule is given as a standing instruction for a
coding agent (4.6). The chapter precedes @sec-workstation in the
part order, so 'You'll need' points Windows students to Git Bash
or WSL there.

### Setting Up Your Workstation

*Sources.* Adapted from the author's lecture notes and supporting
materials for a graduate practicum in biostatistics.

*Rationale.* A poorly configured machine shows up as friction that
accumulates over years, and its defects are the hardest in the
book to attribute. The chapter keeps its original hook and is cut
to an essentials path (R, an IDE, Quarto, Git, and `renv`).
Per-operating-system installation is given in tabs that include
Windows under WSL. The path ends with the 'Is my machine ready?'
checklist (@tbl-workstation-ready), which later chapters can cite
instead of restating setup. Several topics moved to an optional
'Level up' section at the end rather than to an appendix. These
are the editor survey beyond the three IDEs, the shell
configuration, `starship`, `tmux`, fonts, dotfiles, and the
fresh-laptop script. The earlier corrections in that material are
unchanged: a private dotfiles repository, one R installation
route, the `brew shellenv` line and the caveat on piping a
download into `bash`, zsh rather than bash completion, and the
font cask names. The chapter follows @sec-shell, which removes the
forward dependency on `cd` and `.zshrc`. The earlier LLM prompt
named the restored-workspace failure only in passing. It is now an
executed demonstration: an `.RData` file in a temporary directory
and two R sessions, one restoring it and one started with
`--vanilla`. This edition adds a short section on secrets
(`~/.Renviron`, `Sys.getenv()`, and `keyring`) and a pointer to
Posit Public Package Manager binaries for Linux. Dated snapshots
belong to @sec-renv. Devcontainers and pre-commit were not added
here, because they fit @sec-docker and @sec-git-teams better. The
former open-ended exercises became exercises with stated expected
results (versions that agree, `find.package()` locations, the
restore demonstration, and a `check-machine.sh` script with a model
solution). The dotfiles exercise was dropped with the material it
exercised, and the hard-coded-paths exercise is the 'own work'
item. The bypass
quiz's questions on dotfiles and terminal editors were replaced by
questions on the restored workspace and the checklist.

### Git and GitHub for Solo Developers

*Sources.* Adapted from the author's lecture notes and supporting
materials for a graduate practicum in biostatistics. The companion
textbook, *Statistical Computing in the Age of AI* (chapter 2),
covers Git's mechanics in team contexts. This chapter covers the
same tools from the solo analyst's perspective. Jenny Bryan's
*Happy Git and GitHub for the useR* and her 2018 *American
Statistician* article are the models for the argument.

*Rationale.* Solo Git is a harder sell than team Git, because
every standard argument for version control is about
collaboration. The chapter therefore opens with the March and
November analysts and makes the case once, as a table of
November's questions, in place of the three overlapping 'why'
passes of earlier drafts. The habits that make the history useful
(atomic commits, messages that say why, tags for irreversible
moments, a remote as backup) are taught where each command
appears. The 'Oh no, I...' table is meant as a lookup card for
students' first months. Every exercise uses one throwaway practice
repository that the student builds in Exercise 1, so that
solutions can state the expected `git log` output. Git does not
run at render time. The keys were therefore produced by running
the exercises against Git 2.55 and abbreviating hashes, which will
differ for every student. The `zzgit` plugin moved to a footnote
beside the portable alternative (`gitleaks` as a pre-commit hook),
and the Atlassian tutorials were dropped from Further reading.

### Git for Teams

*Sources.* Adapted from the author's lecture notes and supporting
materials for a graduate practicum in biostatistics; Jenny Bryan's
*Happy Git and GitHub for the useR* and chapters 3 and 5 of *Pro
Git* for the mechanics, and the pull-request and code-review
material of *R Packages* (Wickham and Bryan), which transfers to
research compendia.

*Rationale.* @sec-git-solo taught Git for one analyst working
alone, and @sec-team-science taught the social norms of working
with others. Between them sit the mechanics of two statisticians
committing to one repository. The continuous-integration workflow
of @sec-ci and both case studies assume those mechanics. The
chapter opens with two analysts whose branches each give a correct
count and whose merge gives a third count neither has seen. The
three counts come from a synthetic cohort generated in the
chapter's source. The before-and-after conflict table is therefore
computed rather than typed, and the worked example's failing CI
assertion uses the same numbers. The earlier rebuild of the
conflict (a three-way disagreement whose resolution matches
neither side) is kept verbatim. The chapter also states the full
difference between the resolution and each branch. This includes
the patients the diastolic ceiling removes from her branch's
cohort, which the former LLM prompt's verification omitted. The
former 'statistician's contribution' judgments are placed where
each arises. Conflicts as disagreements about the analysis appear
in the conflicts section, and protecting `main` in the
branch-protection subsection. Preventing conflicts appears in the
generated-files subsection, and reviewing the analysis in the
review section, whose six questions are now a table. Detail on
resolving `renv.lock` conflicts is reduced to a pointer to
@sec-renv. That chapter does not cover it in depth either, so the
short treatment here is the book's only one. Instructors who need
more should supplement it. The earlier corrections on `--theirs`
under a rebase (now a Pitfall) and on `renv.lock merge=ours` are
unchanged. The three LLM prompts became one callout on recovering
a shared branch (force push, `--force-with-lease`, and revert
rather than rewrite). It carries a caution that background fetches
can defeat the lease. The conflict-resolution prompt depended on
the defective example, and the checklist supersedes the
diff-review prompt. The formal register ('we would urge the
reader') is replaced by second person, as throughout the book. The
exercises are checkable, each with a key. They are a planted
conflict and a `git bisect run` hunt in throwaway repositories, a
planted diff with one deliberate distractor (a moved `set.seed()`
that changes no draw), and a cumulative exercise. The last
simulates two analysts with a bare repository and two clones, so
that no collaborator or GitHub account is needed. The Git output in the
solutions was produced by running each exercise with Git 2.55;
hashes differ for every student. The branch-protection exercise
still needs GitHub, and its key describes the expected rejection.
The references to @sec-ci, @sec-testing, @sec-analysis-plan,
@sec-quarto, @sec-renv, and @sec-joins point forward in the
current part order. *R Packages* was dropped from Further reading
to meet the limit of three.

### renv for Package Management

*Sources.* Adapted from the author's lecture notes and supporting
materials for a graduate practicum in biostatistics.

*Rationale.* Package drift is the most common cause of an analysis
that re-runs without error and returns a different number. `renv`
is the community-standard remedy. The chapter teaches the three
verbs through the judgments they require (when to snapshot, which
direction to resolve a `status()` report, which packages the
static scan misses). It defers everything beneath the R layer to
@sec-docker. The full Dockerfile that previously appeared here now
lives only in @sec-docker-canonical. The chapter keeps the four
lines that belong to `renv`. `zzrenvcheck` is presented as one way
to automate an audit that `renv::status()` and
`renv::dependencies()` perform first. Its exercises modify a
project library, so their keys describe what a correct result
looks like rather than giving output.

### Docker for Reproducibility

*Sources.* The author's blog posts `32-sharermdcodeviadocker` and
`33-shareshinycodeviadocker`; the `rocker` project (Boettiger and
Eddelbuettel 2017); the author's Docker and `renv` demonstration
materials; Boettiger (2015) for the case for containers in research.

*Rationale.* The chapter opens with 'same code, different number'.
It makes this concrete with an executed example on the HF-HOME
data. The same bootstrap with the same seed gives different
interval bounds under the integer sampler of R before and after
3.6.0. `renv` cannot see that change, because no package changed.
Apple Silicon guidance stays at the first command. The canonical
Dockerfile (@sec-docker-canonical), the digest pin, the
`.dockerignore`, the localhost binding for RStudio Server, and the
other earlier corrections are unchanged. The Dockerfile is
byte-identical to the copy in @sec-rrtools-build. Each recipe now
ends with a Verification. The Docker ones were run against the
author's test image on 2026-10-09: `R --version` and the OS check,
`docker inspect` for the digest, the `CACHED` restore step after
editing a `.qmd`, `docker port` for a `127.0.0.1` binding, and a
`docker save` and `docker load` round trip with matching image
IDs. Running `renv::status()` inside that test image also showed
the Pitfall's failure in practice. That image's lockfile records R
4.6.1 while the base is 4.4.0, yet the image builds and renders,
noting the mismatch in one log line. Docker Compose is cut to a
pointer paragraph that keeps the corrected secret handling (a
`.env` file excluded from Git and the build context; `docker
compose`, not `docker-compose`). The Compose exercise was dropped.
The former 'Orientation' and 'statistician's contribution'
material is folded into the sections where each judgment arises
(base-image choice and pinning into the base-image section, layer
order and data placement into the Dockerfile section). Of the
three LLM prompts, the Dockerfile prompt is kept with digest
pinning and the `.dockerignore` in its criteria. The
error-diagnosis prompt is rewritten around the build log, and the
base-image prompt was cut. The base-image sizes in the `rocker`
table were observed for local images (r-ver 4.4.0, tidyverse and
verse 4.6.0) and are approximate.

### Assembling the Compendium

*Sources.* Adapted from the author's lecture notes and supporting
materials for a graduate practicum in biostatistics. The concept
is Gentleman and Temple Lang (2007); the working definition, the
Five Pillars framing, the compendium layout, and the `rrtools`
package are Marwick, Boettiger, and Mullen (2018). The optional
section draws on the author's `zzcollab` framework
(`github.com/rgt47/zzcollab`; version 0.2.0 when the chapter was
first written, checked against the repository as of October 2026)
and the blog posts `14-penguins1zzcollab` and
`42-zzedcindependence`. Harrell's *R Workflow* and *Biostatistics
for Biomedical Research* (Chapter 21, 'Reproducible Research'),
and the Vanderbilt Biostatistics department's public page on
reproducible reporting, are the peer treatments. The last two left
Further reading when it was cut to three items. They remain good
instructor reading for how these practices look as a unit's
standing policy.

*Rationale.* This edition merged the former 'Research Compendia
with rrtools' chapter into this one. The merged chapter keeps the
section id `sec-zzcollab` because other chapters reference it. The
`rrtools` section ids (@sec-rrtools and its subsections) were kept
for the same reason. The merged chapter is an anatomy of a
compendium rather than a tour of one package. It opens with a
collaborator whose rerun gives a different p-value. It then traces
each cause (newer packages, a stale derived file, a hand
exclusion, and an outcomes file copied from a shared drive that
now holds a later extract) to a missing pillar. Each of the
preceding chapters (lockfile, container) pins one layer and leaves
the wiring to the reader, and the failure that results is silent.
The definition and the layout come first. The layout section
builds a toy compendium in a temporary directory from two HF-HOME
raw files and records a checksum manifest for the raw data. The
Pitfall then trips that manifest by saving an edit over the raw
export. The Five Pillars follow as a tool-neutral checklist. It is
a table of what each pillar pins, the failure without it, and the
check, with the R tool and its equivalents in other languages.
`zzcollab` is thus one way to automate the pillars rather than
their definition. 'Assembling the compendium by hand'
(@sec-zzcollab-assemble) wires the pillars from the `rrtools`
scaffold, `renv`, the canonical Dockerfile, and the manifest. The
paper inside the compendium, the build, and the worked example
follow. The audit section turns the checklist into an executable
function run on a temporary HF-HOME compendium (labeled as a
structural check). The fresh-clone rebuild is presented as the
real test. The former 'Orientation' and
'statistician's contribution' material is folded into the
sections where each judgment arises (convention into the
definition, file placement and the README into the layout
section, scaffolding choice into the conventions table and the
section on how much to automate). The canonical Dockerfile is
byte-identical to @sec-docker-canonical. The sample `paper.qmd`
and the 'rticles' correction are unchanged from the earlier
revision. The community tools come first, and `zzcollab` is
optional. It appears in one clearly marked section beside
`rrtools` and `workflowr`. Its walkthrough, `make` targets, and
profiles were retained as corrected earlier. The bundle and
extension mechanics were condensed to a short subsection at the
end. Of the LLM prompts, the directory-restructuring prompt is
kept as the single callout. It requires a clean commit first and
forbids any change to raw data, with a rename-only diff and the
checksum manifest as its check. One exercise audits the book's own
repository, so its computed key shows which pillars the book
itself lacks. The exercise that needs Docker and the `zzc` command
has a key that describes a correct result.

### AI-Assisted Coding

*Sources.* The author's blog posts `46-ellmerinRcoding` (the
`ellmer` package) and `36-simpleshinyappwithchatgpt`; the `ellmer`
package from Posit; the `btw` package documentation; direct
experience with Claude Code during the development of this book;
and the author's review of the LLM sections across the book.

*Rationale.* Language models now produce working R for most of the
book's exercises. The chapter's position, kept from the original,
is that they assist the analyst and do not replace the analyst.
That is, every line of generated code is a hypothesis to test. The
chapter is ordered so that its durable core comes first, and this
edition moved it as a unit to Part II, after Git. Its card names
@sec-git-solo and @sec-shell as prerequisites. The core has five
elements. The first is the four Cs (Context, Constraints,
Criteria, Check) as the organizing protocol, with a table and the
verify-first loop redrawn as a four-Cs loop. The second is the
failure modes, now a table of failure, example, and check. Ten
executed mini-examples on the HF-HOME files accompany it, each
with a planted bug and the assertion that catches it, and they
point forward to @sec-types, @sec-joins, and @sec-testing. The
third is data governance and agent safety (@sec-ai-governance,
which every chapter's LLM callouts cite). It has a
what-may-go-where table, the tests-off-limits rule, and
hallucinated package names (slopsquatting). The fourth is project
instruction files, live documentation, and provenance and journal
disclosure. The fifth is 'when not to reach for an LLM'. The
perishable material (the `ellmer` API, coding-agent product names,
the model identifier, and the `btw` and MCP setup) was moved in
this edition to a dated appendix, @sec-tooling. That appendix keeps
the section id `sec-ai-tooling` so that every cross-reference still
resolves. The earlier corrections are kept: `chat_anthropic()` rather than
`chat_claude()`, `chat$stream()` with `coro::loop()`, the model
identifier in one variable with an 'as of' comment, `cor()`'s
default of `use = "everything"`, and `stats::filter` as the
time-series function masked by `dplyr::filter`. The 'Prompt
patterns that work' section was folded into the four-Cs table, and
the 'statistician's contribution' judgments into the opening of
the first section. 'Readable code is auditable code' moved before
the planted bugs, with an executed `lintr` example. The book's own
disclosure became the worked example of the provenance subsection.
The first prerequisite question, which asked about `ellmer`, now
asks what may be sent to a model, so that the quiz survived the
move of the tooling section. Exercises have keys. They are a
four-Cs rewrite of a one-line request, an executed planted
risk-difference bug whose sign depends on factor level order, a
data-classification exercise, and instruction-file rules. The
former cumulative `tinytest` exercise, run against both versions,
is relabeled 'Looking ahead' (return after @sec-testing). The
`ellmer` exercise moved to the appendix with its section. A new
reference, `spracklen2025package`, supports the slopsquatting
paragraph.

### Getting Data In: Files

*Sources.* Adapted from the author's lecture notes and supporting
materials for a graduate practicum in biostatistics. The checking
argument follows Harrell's *R Workflow* [@harrell2025rworkflow],
Chapters 7 and 8; the import mechanics follow R for Data Science
[@wickham2023r4ds].

*Rationale.* Every later data chapter begins with a data frame
already in memory. This chapter exists because getting it there is
where a substantial share of the errors that survive into
publication are introduced. A value silently misread at import is
one no downstream test will catch. The chapter sets out the three
ways data arrive (a file, an interface, a page) and the discipline
they share. It also owns the raw-data rule (Habit 2) that
@sec-wrangling applies to cleaning. The file material is built on
the HF-HOME raw export, so that the naive read, the specified read,
and the differences between them are computed rather than
asserted. The import checklist (@tbl-import-checklist) is the
chapter's reusable artifact. The byte-order-mark discussion is
deliberately qualified by reader and locale, because base R strips
the mark in a UTF-8 locale and keeps it in the C locale. Students
may meet the common claim that the mark always breaks the first
column name. They should be shown the three reads side by side.
This edition split the former chapter in two. This chapter keeps
the three routes and the file half, and @sec-apis takes the
interface, scraping, and freezing material with its exercises. The
former 'Collaborating with an LLM' section is reduced to the
column-specification callout (from the codebook, not the data).
The scraping prompt moved with the second half.

### APIs, Scraping, and Freezing What You Receive

*Sources.* As for 'Getting Data In: Files', from which this
edition split it.

*Rationale.* An interface or page is a query against a system that
changes. The chapter's argument is therefore that what is received
must be frozen to a dated raw file with a provenance note before
any analysis touches it. The freezing section is the center of the
chapter. It separates a deliberately run acquisition script from a
cleaning script that touches no network. The LLM callout is the
scraping prompt, which asks the model to argue against scraping and
treats the page as untrusted input to an agent. The former JSON
prompt is absorbed into the JSON Verification. The network
exercise remains open (cumulative practice). The closed exercises
use a fabricated REDCap-shaped payload and a local stand-in for a
paginated API, so that the chapter renders offline.

### Data Wrangling Essentials

*Sources.* Stat 545, Chapters 5 to 9 (Jenny Bryan, University of
British Columbia), and the author's blog posts
`04-lowercasingdataframes`, `15-piping`, and
`43-dynamic-column-names`.

*Rationale.* Every cleaning decision (what a code means, which rows
are excluded, which of two conflicting values survives) is a
decision about what the analysis is of, made before any model and
rarely questioned afterward. The chapter therefore teaches the
decisions rather than the verbs. It opens on a missing-value code
that parses as a blood pressure. It works entirely on the HF-HOME
CRF export, whose per-site sex codes, date formats, and
missing-value codes are the pathologies students meet in real
multisite data. The generic `dplyr` tour, the `pandas`
side-by-side, and the `stringsAsFactors` and `%>%` digressions are
cut in favor of a footnote to R for Data Science
[@wickham2023r4ds]. The worked example reports the rows removed
at each filter and distinguishes that subset from the
as-randomized analysis population, so that the flow table cannot
be mistaken for an exclusion from the primary analysis. Closed
exercises have keys computed from the running study, which ships
the clean tables as an answer key. The chapter says explicitly
that a real export has none. The verbs-and-shapes card
(@tbl-wrangling-cheat-sheet) is meant for the cheat-sheet
appendix.

### Factors, Strings, and Dates

*Sources.* Stat 545, Chapters 10 to 13 (Jenny Bryan, University of
British Columbia); the `forcats`, `stringr`, and `lubridate`
packages and their documentation; Grolemund and Wickham (2011) for
`lubridate`.

*Rationale.* Numeric columns fail loudly. Text, categories, and
dates fail by producing plausible values, which is why they have a
chapter of their own. The generic API tours of the three packages
are left to R for Data Science [@wickham2023r4ds, chs. 14 to 17].
The full verb list survives as the cheat sheet, and the pandas
side-by-side is cut. In their place the chapter works
problem-then-verb on the running study. It covers the HF-HOME sex
and site codes (factors, declared levels, and the reference level
of `arm`). It covers the free-text dosing strings in
`medications.csv` (drug class, dose with decimals, units and
combination tablets, frequency codes), and the per-site date
formats in `crf_export.csv`. It deliberately builds on
@sec-wrangling, which recodes the same export with `case_when()`.
It then answers the question that chapter defers: why a single
multi-order `parse_date_time()` call misreads some dates without a
warning, and how to count the values at risk. The ambiguity
demonstration shows that the reading of a value such as
`03/04/2026` depends on the order of the `orders` list and on the
other values in the vector. This corrects the earlier wording that
the first-listed order always wins. The
earlier corrections (the daylight-saving example with `dhours()`,
the `as.Date()` origin, factor joins matching labels) are retained.
Every closed exercise has an adjacent key computed from the running
study, several checked against its clean tables as answer keys.

### Joining and Reshaping

*Sources.* Stat 545, Chapters 14 to 16 (Jenny Bryan, University of
British Columbia); the `dplyr` two-table verbs reference.

*Rationale.* The join call itself is trivial, so the chapter is
organized around the two silent failure modes (dropped
rows and multiplied rows) and the arithmetic that catches them:
predicted row counts, declared relationships, and anti-join
audits. The generic verb tour is left to R for Data Science
[@wickham2023r4ds], as it is throughout the data chapters. The
pandas comparison is reduced to a footnote, and `rows_*` is an
aside. The join checklist (@tbl-join-checklist) is meant to be
reused in @sec-databases and @sec-analysis-plan; students can use
it as a review rubric.

### Databases and SQL for Biostatisticians

*Sources.* Authored for this book. The survey of peer programs
(@sec-peer-survey) found relational databases and SQL taught as a
core skill in several comparison courses, among them Berkeley
STAT 243 [@berkeley-stat243-2024], UNC BIOS 735
[@unc-bios735-2024], Michigan [@umich-biostat615-2024], Minnesota
[@umn-biostat-2024], and the Johns Hopkins statistical-computing
sequence [@hopkins-biostat776-2024], as well as in both Software
and Data Carpentry.

*Rationale.* Clinical data usually reach a statistician through a
query against a warehouse, REDCap, or an EHR extract rather than
as a file. The failures that matter are the ones @sec-joins
already teaches, but without `dplyr`'s safeguards. SQL has no
`relationship` argument, no many-to-many warning, and aggregates
that skip `NULL` silently. The chapter therefore loads the HF-HOME
tables into an in-memory SQLite database. It reuses the two
planted `labs.csv` defects (the duplicated visit-test rows and the
orphan patient `2433`). In the discharge NT-proBNP join the two
defects nearly cancel and leave a count off by one. Two
database-specific habits are added: parameterized queries (with an
executed injection example on synthetic data) and a dated extract
with its query and checksum as the raw data. The generic `DBI` and
`dbplyr` tour is left to R for Data Science [@wickham2023r4ds,
ch. 21]. DuckDB and Parquet are a short, conditionally executed
subsection, because they are the current default for
larger-than-memory files. The 'parity' framing that opened the
earlier draft justified the chapter to a curriculum committee
rather than to a reader. It is retained here only.

### Plotting with ggplot2 and purrr

*Sources.* Stat 545, Part VII (Jenny Bryan, University of British
Columbia); the author's blog posts `16-plotsfrompurrr` and
`38-tableplacementrmarkdown`; `zzlongplot` for longitudinal
examples (@sec-adni).

*Rationale.* A figure is the part of a paper most readers examine
closely, and its defaults are decisions made by someone who never
saw the data. The chapter opens with a before-and-after: a bar of
means redrawn as points with a robust summary, on the running
study's NT-proBNP. It then builds one longitudinal trajectory
figure layer by layer (individual patients, summary and interval,
the number measured at each visit). That figure is the organizing
thread of the chapter rather than one example among many. The
former 'statistician's contribution' material is distributed to
where each judgment arises. It is also collected as the six-item
figure checklist (@tbl-figure-checklist), which students can use
as a review rubric. The generic `ggplot2` tour, the penguins
examples, the regression-diagnostic figure, and the `matplotlib`
side-by-side are cut in favor of R for Data Science
[@wickham2023r4ds]. DPI guidance is reduced to a reference table.
`zzlongplot` is presented as an optional in-house tool beside the
portable `ggplot2` function, consistent with the book's policy on
in-house packages. Closed exercises check the plotted numbers
against independent `dplyr` summaries with `layer_data()`.

### Missing Data: Diagnosis, Imputation, Reporting

*Sources.* The survey of peer US biostatistics MS programs
(@sec-peer-survey) found missing-data handling taught as a core or
near-core topic at a majority of them, including dedicated courses
at Michigan [@umich-biostat880-2024] and the University of
Washington [@uw-biost531-2019], and coverage within the curricula
at Emory [@emory-bios-2024], Yale [@yale-biostat-2024], Iowa
[@uiowa-biostat-2024], UT Health Houston [@utheuston-biostat-2024],
and Florida [@uf-phc6089-2025].

*Rationale.* Every real clinical dataset has missing values, and the
decisions around them often move point estimates more than the
model choice does. The chapter opens with the running study's
unascertained outcomes, computed from the HF-HOME files, and
introduces the three mechanisms by story before notation. Its
central claim, corrected in the revision, is that the MCAR/MAR/MNAR
label does not decide whether complete-case analysis is biased.
What decides it is whether missingness depends on the outcome given
the model's covariates. The simulation that shows this (bias,
standard error, and coverage for complete case, mean imputation,
and multiple imputation under three deletion processes) now sits
in the body beside the mechanism table rather than in a solution.
A Verification callout fails the build if its sign pattern
changes. The section on missing outcomes in trials was added in
this edition. It starts from the estimand and cites the National
Research Council (2010) report. It runs an MMRM on the `mmrm`
package's `fev_data` and shows reference-based imputation with
`rbmi` as display-only code (the package is not in the book's
library). It then works a two-dimensional tipping point on the
HF-HOME files. That worked example also shows that the SAP's
one-directional tipping rule has nothing to tip when the primary
result is inconclusive. Instructors can use this to discuss
pre-specifying sensitivity analyses that do not presume the
direction of the result. The limit-of-detection aside and the
reporting-standards detail moved to 'Going further'. The sample
reporting paragraph and the pre-specification subsection were cut
in favor of @sec-analysis-plan. The former Further reading items
not kept in the chapter remain useful for instructors: the `mice`
documentation at `amices.org/mice`; ICH E9(R1) on estimands; Rubin
(1976); Harrell's author checklist; and Harrell's *R Workflow*,
chapter 6, on describing missingness before choosing an imputation
model. The former open exercise (write the missing-data section of
a SAP for a hypothetical trial with 15% dropout) is folded into the
cumulative exercise against HF-HOME.

### De-identification in Practice

*Sources.* As for @sec-deident, from which this edition split it:
the HHS de-identification guidance [@hhs2012deident] and
Sweeney [@sweeney2002kanonymity] for k-anonymity. The epigraph is
from Paul Ohm, 'Broken Promises of Privacy' (*UCLA Law Review*,
2010). Its wording should be checked against the article before
the chapter ships.

*Rationale.* The concepts of @sec-deident can be taught in the
first week. However, building a release requires the single-table
verbs, dates, and joins of Part III, so the executed half of the
former chapter now follows the data chapters. It opens on a
computed uniqueness count (2,422 of 2,432 HF-HOME patients are
unique on ZIP code, date of birth, and sex). It carries the two
HF-HOME releases from the former chapter. The first is a Safe
Harbor release. The second is a linkable release with per-patient
date shifts, whose need for an Expert Determination is shown
rather than asserted. Each has assertions that fail if an
identifier survives or an interval is not preserved. The
residual-risk section computes k-anonymity and finds the records
that set it. The cost of a generalization can then be weighed
against the analytic resolution it removes. The exercises and the
code cheat sheet moved with this material. The restricted ZIP
prefixes in the code (036, 059, 821) are only those the HF-HOME
generator plants. The chapter deliberately does not print the full
HHS list, which students must take from the current guidance. The review by a second reader
with privacy or compliance expertise that @sec-deident asks for
applies here too.

### Reproducible Reports with Quarto

*Sources.* Stat 545, Chapter 4 (Jenny Bryan, University of British
Columbia); the author's blog posts `29-setupquarto`,
`07-multilanguagequartodemo`, `17-rapidconversionRtoRmd`, and
`38-tableplacementrmarkdown`; for the float-placement and
troubleshooting sections, the *R Markdown Cookbook* (Xie,
Dervieux, and Riederer, 2020).

*Rationale.* An analysis is not finished when the code runs. It is
finished when a collaborator can regenerate the plots, the tables,
and the paragraphs of the paper from source with one command. The
gap between those states is usually a number typed into a
sentence. The chapter is organized around that gap. Inline
computation comes first, then the two mechanisms (`freeze` and
`cache`) that can reopen the gap by serving stored results after
the data change. The worked example runs the real `quarto` command
on a temporary HF-HOME project. It shows a project render under
`freeze: auto` returning interim numbers after the full extract
arrived, which makes the chapter's silent failure visible. It
replaces the earlier display-only simulated report. The full
front-matter listing and the website section are reduced to a
reference section. The chunk-option, cross-reference, and
output-format lists are tables. The three-prompt LLM section is one
callout whose check is the chapter's own: change the data, render
again, and every number must change. A document is rendered once
when it is written and perhaps forty times before it is submitted.
Frictions that are negligible on the first render (a float pages
from its citation, a chunk left at `eval: false`) dominate by the
fortieth. This edition therefore merged the troubleshooting half of
the former 'Migrating and Troubleshooting Documents' chapter into
this one. Its last two sections are now 'Float placement in PDF'
(@sec-rmd-workflow-floats) and 'Troubleshooting a render'
(@sec-rmd-workflow-troubleshoot). The latter carries the error,
cause, and fix table and the executed debugging story. That story
runs the real `quarto` command on a document with two planted
defects, one that stops the render and one that ships. It reuses
the worked example's `trial` table rather than rebuilding it, and
the old section ids were kept so that existing references resolve.
Exercises are renumbered: 6 (floats) and 7 (reading a render log)
are new, and the cumulative exercises are now 8 and 9. Exercises 2,
6, and 9 render on the student's own machine, so their keys
describe a correct result rather than giving output.

### Reproducible Pipelines with targets

*Sources.* The `targets` user manual (Landau, 2021) and the paper
introducing the package in the *Journal of Open Source Software*
(Landau, 2021); Karl Broman's reproducibility course materials
(Broman, 2019) and the Software Carpentry lesson on GNU Make.

*Rationale.* A research compendium holds the code, the data, and
the environment, but it does not by itself make the analysis
re-runnable end to end. That requires a tool that knows which step
depends on which. The peer survey (@sec-peer-survey) found
dependency-aware pipeline tools taught in two generations: GNU Make
in Broman's reproducibility course and in Software Carpentry, and
`targets` in more recent collaborative-practice courses. For a book
that already teaches compendia and Docker, a build tool is the
missing piece. The chapter opens with a Table 2 built from a stale
intermediate and then makes the pipeline real. A `_targets.R` on
the HF-HOME randomization and outcomes files is built in a
temporary directory during the render. It shows real `tar_make()`
output before and after an edit, `tar_outdated()` between them,
and computed keys. The edit repairs a planted derivation bug
(unascertained outcomes counted as event-free), so the chapter's
silent failure is the one the tool prevents. These chunks run only
when the `targets` package is installed (`requireNamespace()`).
Otherwise the chapter prints a note and shows the code alone. The
figure's nodes are the pipeline's target names, and `tar_quarto()`
is shown for the report target. The earlier corrections (when
`CMD` runs, `tar_option_set(packages = )`) are kept. Exercises 5 to 7 need a
Quarto report, Docker, or a second clone, so their keys describe a
correct result.

### Cloud Compute and Remote Servers

*Sources.* The author's blog posts `22-serversetupawscli`,
`23-serversetupawsconsole`, `48-ttyd_setup`, and
`20-researchbackupsystem`; the SLURM `sbatch` and job-array
documentation; Yoo, Jette, and Grondona (2003) for SLURM and
Kurtzer, Sochat, and Bauer (2017) for Apptainer.

*Rationale.* Most students meet remote compute through a
university cluster before they ever rent a cloud machine. The
chapter therefore now opens with a job array killed for memory. It
teaches SLURM (a minimal `sbatch` script, a job array for a
simulation study, `sacct` as the check) before AWS. The executed
part is the R side of the job array. It is a per-task simulation
of the HF-HOME design's power with L'Ecuyer random-number streams,
and a combine step that refuses to summarize an incomplete set.
The Pitfall deletes one task's output to show the silent version.
The AWS service catalog is reduced to one glossary table. Every
price, instance type, and image path lives in one dated table
built from a data frame, so that the worked example's costs are
computed rather than typed. A budget alert now precedes any
provisioning. The idle-stop alarm and the `trap`-based job script
are the two stopping mechanisms. This edition also adds security
basics (SSO, instance roles, no long-lived keys). The former
'Orientation' and 'statistician's contribution' material is folded
into the sections where each judgment arises (instance choice into the shortage section, cost
discipline into the cost section, data hygiene into 'Where the data
may go', reproducibility into the container paragraph). The
'Alternatives to AWS' prose became a table. Of the three former LLM
prompts, the failure-handling one is kept as the chapter's single
LLM callout, with the deliberate-failure test as its check. The
instance-choice and error-diagnosis prompts were cut. Some prices
in the dated table are carried from the previous text
(`c6i.4xlarge`, S3, and EBS). Others were added during the
revision from 2025 list prices (the other instance types and
egress). None was re-verified against the pricing pages in the
2026-10 revision, and all should be checked against the AWS
pricing pages before each offering. The SLURM and AWS commands are
display-only because they need accounts. The `sacct` state names,
the job-array filename patterns, and the `budgets` and
`cloudwatch` argument shapes follow the vendors' documentation.
However, they were neither run nor re-checked against it in this
revision.

### Statistical Analysis Plans

*Sources.* Adapted from the author's lecture notes and supporting
materials for a graduate practicum in biostatistics.

*Rationale.* The SAP is the professional biostatistician's most
important non-code document, and the chapter makes a narrow
argument for it. The SAP is not presented as a defense against
dishonesty. It is presented as the only dated record that
separates a planned analysis from a long series of small,
defensible, data-prompted choices. The opening uses the COMPare
audit (Goldacre et al., 2019) as the silent failure. The former
Orientation and 'statistician's contribution' sections repeated
each other. They are folded into the sections where each judgment
arises (the narrow argument into 'Why pre-specify', the
specificity and HC3 judgments into 'What a SAP contains', tagging
into its own section). A small simulation of researcher degrees of
freedom replaces the bare citation of Simmons et al. (2011). It
reproduces the direction of their result, not their 60% figure,
because its four forks are different and correlated. Estimands
enter as a section, worked with HF-HOME and consistent with
section 2 of the canonical SAP. The section includes a computed
demonstration that comparing patients by the visit they received
answers no estimand. The thirteen-item section list became a table
mapping each section to its Gamble et al. (2017) items and ICH E9
sections. The power curve marking 750 and 1,094 per arm turns an
earlier correction into a lesson about typed numbers. A
Verification checks that the running study's randomization file
matches the SAP's computed sample size. `zzpower` remains as an
option beside base R, with its registry list and `power_table()`
example removed. In this edition the chapter absorbed the data
management and sharing plan section from @sec-federal (the
six-element table, the HF-HOME DMSP, and the identifier
Verification). That section is now @sec-federal-dmsp. It is placed
after the worked SAP because both are written before the work
begins. A downloadable
SAP skeleton is planned. The former Further reading items not kept
in the chapter remain useful for instructors: SPIRIT (Chan et al.,
2025); CONSORT (Moher et al., 2025) and STROBE (von Elm et al.,
2007); Simmons et al. (2011); Gelman and Loken (2013); *Regression
Modeling Strategies* (Harrell, 2015); and *Biostatistics for
Biomedical Research*, chapter 22, on controlling the error rate of
a decision rather than of a test.

### Testing and Continuous Integration

*Sources.* Adapted from the author's lecture notes and supporting
materials for a graduate practicum in biostatistics. The
continuous-integration sections draw on the GitHub Actions
documentation, including 'Security hardening for GitHub Actions';
the `r-lib/actions` repository; the book's own workflow,
`.github/workflows/render-book.yml`; and Humble and Farley's
*Continuous Delivery* (2010), which supplies the 'fail loudly and
early' argument the chapter applies to research code.

*Rationale.* Analysis code is rarely tested, because it appears to
run once on known data. The chapter answers that argument with the
failure it misses: upstream drift that leaves every number
plausible and wrong. Continuous integration runs those checks on
every change, together with the dependency pinning of @sec-renv
and the reports of @sec-quarto. A broken pipeline is then caught
within minutes rather than at submission. The peer survey
(@sec-peer-survey) found the practice taught at almost none of the
comparison courses, because their canonical curricula predate it.
This edition merged the former 'Continuous Integration with GitHub
Actions' chapter into this one. Its four sections (what CI proves,
the anatomy of a workflow, reading a failing run, and securing the
workflow) follow @sec-testing-ci, and the exit-status
demonstration appears once, there. The chapter teaches `tinytest`
for its lack of dependencies and small vocabulary. It moves the
`testthat` comparison to a short translation table at the end, and
a fuller translation appendix is planned. The organizing
distinction is between structural checks and tests of
correctness. The worked example puts both layers on the HF-HOME
CRF export: a hand-built fixture with one row per site and an
integration test against two independent records of the same
patients. A planted bug (Site D's sex codes swapped) is run against
the suite in the chapter, which introduces mutation testing by
name. The CI section keeps the exit-status correction made earlier
(the test step's exit status through `tinytest::any_fail()`). It
demonstrates the correction by running a failing suite with and
without the `quit()` line. The red CI log is real output. An
executed chunk runs the CI test step in a fresh R process whose
library holds only `tinytest`, a package installed locally and
never snapshotted. A table annotates the log line by line, and the
Verification asserts that the first error is the cause. The former
'statistician's contribution' and the three 'what to check'
paragraphs became the CI checklist table. The other earlier
corrections are kept: the Quarto setup step, `setup-renv` versus
`setup-r-dependencies` (a two-row table), and the workflow's
correct name, `render-book.yml`. Supply-chain basics, added in
this edition, form the last CI section. They are pinning actions
by commit SHA (motivated by the March 2025
`tj-actions/changed-files` compromise, CVE-2025-30066), a
`permissions:` block, OpenID Connect instead of stored cloud keys,
and Dependabot for actions. The SHA shown for `actions/checkout`
v4.4.0 was read with `git ls-remote` in October 2026. Two Pitfalls
name real silent failures: `continue-on-error: true`, and fixing a
red restore with an install step in the workflow. The LLM callout
is agentic and states the rule that an agent may not edit or
weaken tests. The testing exercises on the HF-HOME files have
executed keys. The CI exercises are offline with keys. They cover
predicting which step fails, a scheduled trigger, reading an
executed render log, diagnosing a system-library failure, and
auditing the book's own workflow with an executed audit function.
That function's output currently reports every action pinned by
tag and no `permissions:` block, a finding for the author. The
cumulative exercise needs the student's own project.

### Clinical Data Standards: CDISC, SDTM, and ADaM

*Sources.* Authored directly for this book rather than adapted
from earlier course materials. Target audience: students heading
to pharmaceutical or CRO statistical programming and
biostatistics roles who have no prior exposure to CDISC. Written in
response to reports from alumni that a gap in this area was felt
on the first day of their industry positions.

*Rationale.* The chapter builds SDTM and ADaM from the running
HF-HOME trial (`hfhome_sdtm()` for `DM`, `EX`, and `DS`, and an
`HO` domain built from the outcome file). It does not use a
separately fabricated study. Its `ADSL` and `ADTTE` are therefore
the datasets @sec-sas reuses, and every count can be checked
against the raw CSV files. The time-to-event analysis is presented
as supportive of the SAP's primary risk-difference analysis. It
runs on the ITT set from randomization and is reported as
inconclusive, consistent with the seeded draw. The CNSR
convention, previously restated five times, is stated once as a
Pitfall and once at the point of analysis. The HF-HOME `ADTTE`
uses two censoring codes, so that `CNSR == 0` is shown to matter
rather than asserted. Industry practice (TLF packages, the R
submission pilots, package validation, double programming) is one
section. Packages not in the book's environment (`rtables`,
`tern`, `Tplyr`, `diffdf`, `riskmetric`) are shown display-only.
Double programming is executed as an independent re-derivation of
`ADTTE` from the raw files. The LLM callout frames an independent
re-derivation by a model as the analogue of double programming.
Two items deserve a second reader with regulatory or
clinical-programming expertise. These are the status of the R
Consortium pilots (dated 2026-10 in a footnote) and the choice of
`CNSR = 2` and last contact for subjects lost to follow-up.

### SAS for R Programmers

*Sources.* A survey of the published curricula of peer US
biostatistics MS programs (@sec-peer-survey, which lists every
source) found that most require or strongly recommend SAS in their
core or analysis-track coursework. Industry pharmaceutical, CRO,
and regulatory-filing positions in the United States frequently
filter screening on SAS experience, and R-only graduates from this
program have reported being excluded at the screening stage.

*Rationale.* The chapter is the minimum credible response: enough
SAS to read code and a log, move data between SAS and R, and
reproduce the procedures that appear in most clinical study
reports. It is organized around the defaults that differ between
the two languages (@tbl-sas-defaults), because those produce
plausible, disagreeing numbers. It reuses the HF-HOME `ADSL` and
`ADTTE` from @sec-cdisc for the survival and transport examples. The ODA registration click-path was replaced by a link
and a short summary, with limits in a dated footnote. The log
exercises and the default-prediction exercises need no SAS
installation, so every student can attempt them, and their keys
are checked in R where a check is possible. No SAS code in the
chapter has been run for this edition (SAS OnDemand access was
deferred by the author). Every SAS block is labeled display-only,
and the annotated logs are constructed, not captured. Running the
SAS blocks once on ODA, and capturing a real log for the annotated
example, is the outstanding verification for this chapter.

### Case Study: Palmer Penguins

*Sources.* Adapted from the author's lecture notes and supporting
materials for a graduate practicum in biostatistics. The dataset
and its description are from Horst, Hill, and Gorman (2022); the
causal-language subsection draws on Hernán and Robins (2016) and
Hernán (2018).

*Rationale.* The chapter is the worked model for the capstone in
@sec-synthesis. It runs the whole arc once on data that raise no
difficulties of their own. @tbl-penguins-arc labels every step with
the chapter that taught it, so that students can reuse the table
as their capstone checklist for HF-HOME. Penguins stays here (and
in the early graphics chapter) as the deliberate non-clinical
warm-up before HF-HOME. The former 'Orientation' and
'statistician's contribution' material is kept and folded into the
steps where each judgment arises. Complete-case reasoning appears
in the cleaning section, and the reference level and the
adjusted-versus-raw species difference in the model section.
'Resist over-modeling' appears in the interaction subsection, and
'treat the case study as a template' in the arc section. This
edition makes three additions. First, the diagnostics are now
interpreted panel by panel from computed statistics instead of
'should be nearly featureless'. A residuals-by-sex plot shows
structure the four standard plots miss, which is the chapter's
silent failure. Second, testing and CI steps were absent. The
chapter now executes a `tinytest` file whose slope test re-derives
the estimate from pooled within-species moments, and it plants the
`na.omit()` bug to show the suite failing. Third, a one-page
causal-language subsection (a DAG, the target trial, and the
'C-word' argument) was added. The literal `paper.qmd` listing was
replaced by a description and pointers to @sec-quarto-worked and
@sec-zzcollab-assemble. `gtsummary` now carries Table 1, with
`zztable1` shown as one way to automate it. The community tools
come first and the author's packages are optional. The scaffold
command is `zzc tidyverse`; `zzc analysis` is a deprecated alias. Former
exercise 6 (deposit to Zenodo) is the chapter's one 'on your own
work' exercise; former exercise 4 (reproduce the compendium) is
the cumulative exercise.

### Case Study: ADNI MCI Prediction

*Sources.* Adapted from the author's lecture notes and supporting
materials for a graduate practicum in biostatistics. ADNI
background is from Weiner et al. (2017); the prediction framing
follows Grassi et al. (2019); the reporting map follows the
TRIPOD+AI statement (Collins et al. 2024). The modeling details
belong to the companion book, *Statistical Computing in the Age of
AI*.

*Rationale.* ADNI is the book's real-data case study and the one
whose data students cannot see. The chapter is therefore built
around what a reviewer without a data-use agreement can still
check. It opens with the clinical stakes, a family asking whether
MCI will progress. It then makes explicit every unstated decision
behind that probability. The worked example was display-only. It
now executes end to end against `simulate_adnimerge()`, a seeded
generator with the ADNIMERGE schema. Only the lines that load the
restricted package remain display-only. The former 'statistician's
contribution' judgments are kept and placed where each arises:
cohort definition in the cohort section, pre-registration in the
SAP section, version pinning and asymmetric sharing in the DUA
section, participant-level cross-validation in the modeling
section. A Pitfall on sending participant-level rows anywhere,
including to a language model, was added. `gtsummary` and `ggplot2`
are taught first, with `zztable1` and `zzlongplot` shown beside
them as optional alternatives. The pre-specified versus
exploratory lists became a side-by-side table, and a TRIPOD+AI
table maps reporting domains to the compendium. One statistical
correction needs a second reader with biostatistical expertise.
The chapter previously called it 'conservative' and 'cleanest' to
exclude participants who leave early without converting. In fact
that exclusion biases the three-year risk upward, because early
converters who leave are kept. A Kaplan-Meier estimate with
censoring is close to the target when dropout is uninformative.
Exercise 1 demonstrates this by simulation over 20 seeds, and the
chapter now presents censoring and exclusion with that bias
stated. The cohort code itself, as corrected earlier, is unchanged
apart from being wrapped in `build_cohort()` so that the
cumulative exercise can test it. The 'requires ADNI access'
exercises were merged into a single 'on your own work' exercise.
The former synthetic-generator exercise became the chapter's
executed stand-in. `vanbuuren2018flexible`
was dropped from Further reading (it is cited in @sec-missing) to
keep the list at three.

*Revision, December 2026.* The chapter became the worked version of the
Part II project, with a fictional investigator, Dr. N. The generator's
table is now also split into six raw files (`R/adni.R`,
`analysis/scripts/make_adni.R`), which the chapter imports and joins.
The plan precedes the cohort in the text. The overall risk is a
Kaplan-Meier estimate, and the Cox sensitivity analysis named in the
plan is now run. The family in the former opening was replaced by the
investigator's request.

### Ethics Beyond Compliance

*Sources.* The author's lecture notes and supporting materials for
a graduate practicum in biostatistics; the ASA Ethical Guidelines for
Statistical Practice (2022); Obermeyer et al. (2019); Rothwell
(2005); Hernan (2018) and Hernan and Robins (2016).

*Rationale.* The book's treatment of ethics is otherwise regulatory.
@sec-federal covers what the funders require, @sec-deident what the
HIPAA Privacy Rule requires, and @sec-cdisc what the FDA requires.
All three are necessary and none is sufficient, because an analysis
can satisfy every one and still mislead every reader it reaches.
This chapter is about the failures compliance does not prevent. For
those failures the statistician, not the IRB, is the last line of
defense.
The 'where each failure is caught' table opens the chapter as an
advance organizer. It also covers the ASA guidelines, the federal
definition of research misconduct, questionable research practices
including HARKing, and a page of causal foundations (a DAG,
target-trial emulation, and Hernan's 'C-word' argument) where the
chapter already uses causal language. Each of the five failures
belongs to an earlier chapter (@sec-deident, @sec-acquisition,
@sec-graphics, and @sec-communicating). Each of those chapters
carries a short Ethics callout pointing here, so that students meet
the failure where it arises and the full argument later.

### Communicating a Finished Analysis

*Sources.* The author's lecture notes and supporting materials for
a graduate practicum in biostatistics; Altman and Bland (1995) on
absence of evidence; Harrell's author checklist; the CONSORT
statement.

*Rationale.* The book teaches the reader to produce a defensible
analysis, and @sec-team-science covers the register in which a
statistician speaks to a clinician. However, neither addresses the
artifacts a working biostatistician is judged on: the talk, the
memo, and the response to reviewers. A book that gives a chapter to
SAS on grounds of employability cannot be silent about the three
documents that make up the job. The chapter is built around
HF-HOME's real result, which is inconclusive. The memo, the
narrative arc, the talk, and the reviewer responses all read the
running study's files, and the null-results section is the
chapter's center. The sensitivity analysis is the two-dimensional
tipping point that SAP section 11 now specifies. It uses the same
code and seed as @sec-missing-trials, so the two chapters report
the same grid. A hidden assertion stops the render if a data
correction changes the pattern the memo's words describe. This is
Habit 10 extended from numbers to the words that interpret them.
The 'Collaborating with an LLM' section is reduced to two callouts
(memo drafting; reviewer responses). The adversarial self-review
prompt survives as a paragraph in the peer-review section.
On 2026-12-28 the section on the talk moved to @sec-presenting-long,
in the Presenting chapter, which now covers longer talks, inconclusive
results, and harder questions. The plain-language summary became its own
section here. Five sections besides it were marked optional, so that the
one-quarter course requires only the argument, null results, and the
memo.

### Federal Requirements and Deposition

*Sources.* Adapted from the author's lecture notes and supporting
materials for a graduate practicum in biostatistics; the 2022 OSTP
memorandum; the NIH data management and sharing and public access
policy pages.

*Rationale.* @sec-why argues that public-access compliance has
become a biostatistical responsibility. The reason is that what
must be shared has moved from the paper to the things the
statistician owns. This chapter is the operational half of that
argument. It sits near the end because almost everything it asks
for (compendium, lockfile, container, pipeline) exists by then.
Deposition is then a checklist against work already done. The DMSP
is the exception, since it is written before the work begins. This
edition moved it, with its id `sec-federal-dmsp`, to
@sec-analysis-plan, as a section after the worked SAP. This
chapter now opens at publication, when the plan is carried out,
and points back to it. Perishable policy facts live in one dated
table with a 'Verified' column. Rows the author has not checked
are left blank on purpose. The `renv` versus
`Imports:` material, which repeated @sec-renv, is reduced to a
pointer. The worked DMSP is HF-HOME's, with de-identified
participant-level data under controlled access in a clinical-trial
repository, correcting the earlier model plan's PHI deposit in
dbGaP and TCIA. The compliance statements should be read by a
second reader with regulatory or privacy expertise before the
chapter is assigned.

### Capstone: HF-HOME from Export to Deposit

*Sources.* Written for this edition as the second-quarter
capstone; no earlier lecture source. The milestone table is modeled on
@tbl-penguins-arc.

*Rationale.* The former 'Course Synthesis and Review' was a recap
of the table of contents. It is replaced by the second-quarter
capstone: twelve milestones (milestone 5 in two parts, 5a and 5b)
from `crf_export.csv` to a sandbox deposit of a public repository
that holds the de-identified release and no raw file, a rubric indexed to the twelve habits (0, 2, or 3 per
habit, maximum 36), and a ten-week schedule aligned with the
second-quarter reading. The long reading list and the 'not
covered' list were cut; the latter duplicates @sec-intro. The
seven-habit mermaid figure (`fig-habits-map`) was removed because
its part labels no longer matched the book and the rubric
supersedes it.

*Teaching notes.* The HF-HOME README reports the observed arm
rates, so the outcome 'seal' before the SAP tag relies on the
honor system. The chapter says so in a Pitfall. Students deposit to
the Zenodo sandbox, not production Zenodo. With a short term, drop
milestone 11 (peer review) and have students respond to the
instructor's review. Grade milestone 11 with the same rubric.

*Outstanding verification.* The schedule and rubric have not been
used in a live course; the 0/2/3 weighting is a proposal.

*Change of 2026-12-28.* The capstone was cut from ten weeks to five, to
fit weeks 11 to 15 of the one-semester course. The peer review and the
response to it (the former milestones 11 and 12) were dropped, and the
talk became milestone 11. The model is now @sec-adni and not
@sec-penguins. A request from Dr. X opens the part and the chapter.
Students are advised to use a variant dataset, because the reorder has
them read HF-HOME's result in week 10. The teaching notes above describe
the earlier version.

### Tooling as of October 2026 (Appendix)

*Sources.* As for @sec-ai-coding, from which this edition split
it: the `ellmer` package from Posit, the `btw` package
documentation, and the author's experience with coding agents.

*Rationale.* Package interfaces, product names, and model
identifiers change on a schedule of months. The practice in
@sec-ai-coding (the four Cs, the failure modes, governance, and
provenance) should hold for years. The appendix therefore holds
the perishable half, dated and meant to be replaced. That half is
the `ellmer` interface with the model identifier in one variable
and an 'as of' comment, the coding agents in common use, and the
`btw` and MCP setup. Its main section keeps the id
`sec-ai-tooling` (@sec-ai-tooling), so that references written
before the move still resolve. The `btw` and MCP commands are
display-only because `btw` is not installed in the build library.
They are hedged with a pointer to the package README. The `ellmer`
exercise moved here with its section. The appendix should be
rewritten against the current documentation before each offering.
The chapter should need no change when it is.

### Migrating from R Markdown (Appendix)

*Sources.* The author's blog posts `17-rapidconversionRtoRmd`,
`38-tableplacementrmarkdown`, and `07-multilanguagequartodemo`;
the *R Markdown Cookbook* (Xie, Dervieux, and Riederer, 2020) and
*bookdown* (Xie, 2016).

*Rationale.* The Quarto chapter argues for the literate document.
This appendix is about the work around it: converting between
formats, deciding whether to migrate a project, migrating it
without breaking its cross-references, and running other languages
beside R. Its silent failure is a converted cross-reference that
resolves to nothing. The conversions run for real on a short
HF-HOME script in a temporary directory. The material began as the
chapter 'Rmd Workflow: Conversions and Tables', later retitled
'Migrating and Troubleshooting Documents'. This edition dissolved
that chapter. Its troubleshooting and float-placement sections
moved into @sec-quarto. The conversion, migration, and engines
sections became this appendix (@sec-rmd-migration), whose opening
section carries the old chapter id `sec-rmd-workflow`. As reference material the appendix
has no pipeline diagram, chapter card, or quiz. Exercises 3, 5,
and 6 work on the student's own projects, so their keys describe a
correct result.
