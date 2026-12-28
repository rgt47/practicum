# A small table with the ADNIMERGE columns, so that the tests need no
# packages beyond those the package imports.
adni_fixture <- function(n = 60) {
  months <- c(0, 6, 12, 36)
  x <- expand.grid(month = months, RID = seq_len(n))
  dx_bl <- rep(c('CN', 'EMCI', 'LMCI', 'AD'), length.out = n)
  data.frame(
    RID = x$RID,
    VISCODE = ifelse(x$month == 0, 'bl', sprintf('m%02d', x$month)),
    EXAMDATE = as.Date('2012-01-01') + round(x$month * 30.44),
    DX_bl = dx_bl[x$RID],
    DX = ifelse(x$month == 6 & x$RID %% 7 == 0, NA,
                c(CN = 'CN', EMCI = 'MCI', LMCI = 'MCI',
                  AD = 'Dementia')[dx_bl[x$RID]]),
    AGE = 70 + x$RID %% 10,
    PTGENDER = ifelse(x$RID %% 2 == 0, 'Male', 'Female'),
    PTEDUCAT = 12L + x$RID %% 6L,
    APOE4 = x$RID %% 3L,
    ADAS13 = 10 + x$RID %% 9 + x$month / 12,
    RAVLT.immediate = 30L + x$RID %% 5L,
    MMSE = 24L + x$RID %% 6L,
    LDELTOTAL = ifelse(x$RID %% 11 == 0, NA_integer_, 5L + x$RID %% 4L)
  )
}
x <- adni_fixture()
raw <- adni_raw_tables(x, n_duplicated = 5, n_not_enrolled = 8)

expect_identical(raw, adni_raw_tables(x, n_duplicated = 5,
                                      n_not_enrolled = 8),
                 info = 'the same seed gives the same files')
set.seed(99)
before <- stats::runif(3)
set.seed(99)
invisible(adni_raw_tables(x))
expect_identical(before, stats::runif(3),
                 info = 'the caller random-number state is restored')

# Planted features -----------------------------------------------------

expect_equal(sum(duplicated(raw$baseline_scores)), 5L,
             info = 'rows entered twice')
expect_equal(length(setdiff(raw$baseline_scores$RID,
                            raw$participants$RID)), 8L,
             info = 'people screened and never enrolled')
sc <- raw$baseline_scores$VISCODE == 'sc'
expect_true(all(is.na(raw$baseline_scores$ADAS13[sc])),
            info = 'ADAS13 is absent at screening')
expect_true(all(is.na(raw$baseline_scores$MMSE[!sc])),
            info = 'MMSE is absent at baseline')
expect_false('RID' %in% names(raw$apoe),
             info = 'the genotype file is keyed by PTID')

# The outcome stays sealed ----------------------------------------------

open_columns <- unlist(lapply(raw[names(raw) != 'sealed'], names))
expect_false(any(c('DX', 'DIAGNOSIS') %in% open_columns),
             info = 'no open file holds a follow-up diagnosis')
expect_true(all(raw$baseline_scores$VISCODE %in% c('sc', 'bl')),
            info = 'no open file holds a follow-up score')

# Round trip ------------------------------------------------------------

dir <- file.path(tempdir(), 'adni')
paths <- adni_write(dir, raw)
expect_true(all(file.exists(paths)), info = 'six files are written')
expect_equal(length(paths), 6L)
read <- function(name) {
  utils::read.csv(file.path(dir, name), na.strings = '',
                  colClasses = c(VISCODE = 'character')[
                    grepl('scores|visits|diagnosis', name)])
}
s <- unique(read('baseline_scores.csv'))
p <- read('participants.csv')
g <- read('apoe.csv')
b <- s[match(p$RID, ifelse(s$VISCODE == 'bl', s$RID, NA)), ]
q <- s[match(p$RID, ifelse(s$VISCODE == 'sc', s$RID, NA)), ]
bl <- x[x$VISCODE == 'bl', ]
expect_equal(b$ADAS13, bl$ADAS13, info = 'baseline ADAS13 comes back')
expect_equal(q$MMSE, bl$MMSE, info = 'screening MMSE comes back')
expect_equal(ifelse(q$LDELTOTAL == -1, NA, q$LDELTOTAL), bl$LDELTOTAL,
             info = 'the missing-value code comes back as missing')
expect_equal(nchar(gsub('[^4]', '', g$GENOTYPE[match(p$PTID, g$PTID)])),
             as.integer(bl$APOE4), info = 'the genotype gives the count')
dx <- read(file.path('sealed', 'diagnosis.csv'))
expect_equal(c('CN', 'MCI', 'Dementia')[
  ifelse(dx$DIAGNOSIS == -1, NA, dx$DIAGNOSIS)], unname(x$DX),
  info = 'the diagnosis codes come back')
unlink(dir, recursive = TRUE)
