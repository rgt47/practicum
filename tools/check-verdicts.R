#!/usr/bin/env Rscript

# Flag prose paragraphs that judge an inline-computed number with no
# assertion nearby (house rule 16, REFACTOR-PLAN.md 14.3).
#
# A paragraph is flagged when it contains inline R and a verdict word
# and no executed chunk calling stopifnot() lies within `window`
# lines of it. A flagged paragraph that is deliberately unguarded can
# carry the HTML comment <!-- verdict-ok: reason --> to silence it.
#
# The check is a heuristic: it cannot tell whether a nearby assertion
# tests what the sentence claims. It catches the omission, not the
# mismatch, so a second reader is still needed for new material.
#
# Usage:  Rscript tools/check-verdicts.R [window]
# Exit 0 if nothing is flagged, 1 otherwise.

args <- commandArgs(trailingOnly = TRUE)
window <- if (length(args)) as.integer(args[[1]]) else 40L

verdicts <- paste0(
  "\\b(unbiased|consistent with|clears?|pass(es)?|fails?|fits?|",
  "agrees?|matches|identical|exceeds?|within|inconclusive|",
  "no evidence|significant|covers?|larger|smaller|more than|",
  "fewer|higher|lower|most|none|every|close to)\\b"
)

report_dir <- if (dir.exists("analysis/report")) "analysis/report" else "."
qmd <- list.files(report_dir, pattern = "[.]qmd$", full.names = TRUE)

flag_file <- function(f) {
  x <- readLines(f, warn = FALSE)
  fence <- grepl("^\\s*```", x)
  in_code <- (cumsum(fence) %% 2 == 1) | fence
  guard <- which(grepl("stopifnot\\(", x) & in_code)
  prose <- !in_code & nzchar(trimws(x))
  run <- rle(prose)
  ends <- cumsum(run$lengths)
  starts <- ends - run$lengths + 1
  out <- list()
  for (i in which(run$values)) {
    lines <- starts[[i]]:ends[[i]]
    para <- paste(x[lines], collapse = " ")
    if (!grepl("`r [^`]+`", para) ||
        !grepl(verdicts, para, ignore.case = TRUE) ||
        grepl("verdict-ok:", para, fixed = TRUE)) next
    near <- any(guard >= starts[[i]] - window & guard <= ends[[i]] +
                  window)
    if (!near) out[[length(out) + 1]] <- data.frame(
      file = basename(f), line = starts[[i]],
      text = substr(trimws(x[starts[[i]]]), 1, 60))
  }
  do.call(rbind, out)
}

flags <- do.call(rbind, lapply(qmd, flag_file))
if (is.null(flags) || !nrow(flags)) {
  cat("check-verdicts: no unguarded verdict paragraphs\n")
  quit(status = 0)
}
print(flags, row.names = FALSE, right = FALSE)
cat("check-verdicts:", nrow(flags), "paragraph(s) to review\n")
quit(status = 1)
