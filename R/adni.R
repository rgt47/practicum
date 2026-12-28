#' Split a simulated ADNI table into raw files
#'
#' The ADNI case study simulates one visit-level table with the columns
#' of `ADNIMERGE`. An investigator's extract does not arrive that way.
#' It arrives as several files with different keys, codes, and visit
#' names. This function splits the simulated table into such files, so
#' that students practice importing and joining them. Joining the files
#' correctly gives back the original table exactly.
#'
#' Five features have to be handled. Sex is coded `1` (male) and `2`
#' (female). The genotype file is keyed by `PTID`, not `RID`. Two of
#' the four baseline scores are recorded at the screening visit
#' (`sc`) and two at the baseline visit (`bl`). A score that was not
#' obtained is coded `-1`. The scores file also holds a few rows
#' entered twice, and rows for people who were screened but never
#' enrolled.
#'
#' Follow-up diagnoses and follow-up scores are returned under
#' `sealed`, because both carry information about the outcome. A
#' student opens them only after tagging the analysis plan.
#'
#' All data are simulated and describe no real person.
#'
#' @param x A data frame with the columns `RID`, `VISCODE`,
#'   `EXAMDATE`, `DX_bl`, `DX`, `AGE`, `PTGENDER`, `PTEDUCAT`,
#'   `APOE4`, `ADAS13`, `RAVLT.immediate`, `MMSE`, and `LDELTOTAL`,
#'   one row per participant and visit.
#' @param seed Integer seed for the added details. The caller's
#'   random-number state is restored on exit.
#' @param n_duplicated Number of score rows entered twice.
#' @param n_not_enrolled Number of people screened but never enrolled.
#'
#' @return A list with the data frames `participants`, `apoe`,
#'   `baseline_scores`, and `visits`, and a list `sealed` with
#'   `diagnosis` and `followup_scores`.
#'
#' @seealso [adni_write()] to write the files.
#' @export
adni_raw_tables <- function(x, seed = 20261227, n_duplicated = 12,
                            n_not_enrolled = 40) {
  needed <- c('RID', 'VISCODE', 'EXAMDATE', 'DX_bl', 'DX', 'AGE',
              'PTGENDER', 'PTEDUCAT', 'APOE4', 'ADAS13',
              'RAVLT.immediate', 'MMSE', 'LDELTOTAL')
  stopifnot(is.data.frame(x), all(needed %in% names(x)),
            !anyDuplicated(x[c('RID', 'VISCODE')]))
  restore_rng <- hfhome_local_seed(seed)
  on.exit(restore_rng(), add = TRUE)

  x <- as.data.frame(x)
  bl <- x[x$VISCODE == 'bl', ]
  n <- nrow(bl)
  stopifnot(n > n_duplicated, !anyDuplicated(bl$RID),
            setequal(bl$RID, x$RID))

  site <- sample(2:60, n, replace = TRUE)
  ptid <- sprintf('%03d_S_%04d', site, bl$RID)
  participants <- data.frame(
    RID = bl$RID, PTID = ptid, DX_bl = bl$DX_bl, AGE = bl$AGE,
    PTGENDER = ifelse(bl$PTGENDER == 'Male', 1L, 2L),
    PTEDUCAT = bl$PTEDUCAT
  )

  second <- stats::runif(n) < 0.12
  genotype <- ifelse(bl$APOE4 == 2, '4/4',
                     ifelse(bl$APOE4 == 1, ifelse(second, '2/4', '3/4'),
                            ifelse(second, '2/3', '3/3')))
  apoe <- data.frame(PTID = ptid, GENOTYPE = genotype)
  apoe <- apoe[order(apoe$PTID), ]

  code_missing <- function(v) ifelse(is.na(v), -1L, as.integer(v))
  at_sc <- data.frame(
    RID = bl$RID, VISCODE = 'sc',
    EXAMDATE = bl$EXAMDATE - sample(14:40, n, replace = TRUE),
    ADAS13 = NA_real_, RAVLT.immediate = NA_integer_,
    MMSE = code_missing(bl$MMSE), LDELTOTAL = code_missing(bl$LDELTOTAL)
  )
  at_bl <- data.frame(
    RID = bl$RID, VISCODE = 'bl', EXAMDATE = bl$EXAMDATE,
    ADAS13 = bl$ADAS13, RAVLT.immediate = bl$RAVLT.immediate,
    MMSE = NA_integer_, LDELTOTAL = NA_integer_
  )
  not_enrolled <- data.frame(
    RID = max(bl$RID) + seq_len(n_not_enrolled),
    VISCODE = rep('sc', n_not_enrolled),
    EXAMDATE = sample(bl$EXAMDATE, n_not_enrolled),
    ADAS13 = rep(NA_real_, n_not_enrolled),
    RAVLT.immediate = rep(NA_integer_, n_not_enrolled),
    MMSE = sample(18:30, n_not_enrolled, replace = TRUE),
    LDELTOTAL = sample(0:18, n_not_enrolled, replace = TRUE)
  )
  scores <- rbind(at_sc, at_bl)
  scores <- rbind(scores, scores[sample(nrow(scores), n_duplicated), ],
                  not_enrolled)
  scores <- scores[order(scores$RID, scores$EXAMDATE), ]

  dx_code <- unname(c(CN = 1L, MCI = 2L, Dementia = 3L)[x$DX])
  followup <- x$VISCODE != 'bl'
  tables <- list(
    participants = participants,
    apoe = apoe,
    baseline_scores = scores,
    visits = x[c('RID', 'VISCODE', 'EXAMDATE')],
    sealed = list(
      diagnosis = data.frame(
        RID = x$RID, VISCODE = x$VISCODE,
        DIAGNOSIS = ifelse(is.na(dx_code), -1L, dx_code)
      ),
      followup_scores = data.frame(
        RID = x$RID[followup], VISCODE = x$VISCODE[followup],
        ADAS13 = x$ADAS13[followup]
      )
    )
  )
  drop_names <- function(d) {
    row.names(d) <- NULL
    d
  }
  tables$sealed <- lapply(tables$sealed, drop_names)
  open <- names(tables) != 'sealed'
  tables[open] <- lapply(tables[open], drop_names)
  tables
}

#' Write the simulated ADNI raw files
#'
#' Writes the tables from [adni_raw_tables()] as CSV files. The two
#' files that carry outcome information go in a `sealed` subfolder.
#'
#' @param dir Output folder, created if absent.
#' @param tables A list from [adni_raw_tables()].
#'
#' @return The paths written, invisibly.
#' @export
adni_write <- function(dir, tables) {
  stopifnot(is.character(dir), length(dir) == 1,
            is.list(tables), 'sealed' %in% names(tables))
  sealed_dir <- file.path(dir, 'sealed')
  dir.create(sealed_dir, recursive = TRUE, showWarnings = FALSE)
  open <- tables[names(tables) != 'sealed']
  paths <- c(file.path(dir, paste0(names(open), '.csv')),
             file.path(sealed_dir, paste0(names(tables$sealed), '.csv')))
  Map(function(d, path) hfhome_write_csv(d, path, quote = FALSE),
      c(open, tables$sealed), paths)
  invisible(unname(paths))
}
