# Note 001: what can (and cannot) be read from the published figures?
#
# Input : published_figures.csv, percentages typed from the AIHW GEN topic page
#         "People's care needs in aged care" (figures at 30 June 2025).
# Output: crude differences and ratios, with the range that is consistent with
#         the source having rounded each percentage to a whole number.
#
# Base R only. Run from this folder:  Rscript analysis.R

figures <- read.csv("published_figures.csv", stringsAsFactors = FALSE)
pct <- setNames(figures$value_pct, figures$id)

compare <- function(label, a, b, half_width = 0.5) {
  # a, b: percentages as published; each true value lies within +/- half_width
  data.frame(
    comparison = label,
    group_pct  = a,
    ref_pct    = b,
    diff_pp    = a - b,
    diff_low   = (a - half_width) - (b + half_width),
    diff_high  = (a + half_width) - (b - half_width),
    ratio      = round(a / b, 2),
    ratio_low  = round((a - half_width) / (b + half_width), 2),
    ratio_high = round((a + half_width) / (b - half_width), 2)
  )
}

result <- rbind(
  compare("Preferred language: other vs English",
          pct[["care_need_lang_other"]], pct[["care_need_lang_english"]]),
  compare("Born: non-English-speaking country vs Australia",
          pct[["care_need_cob_nes"]], pct[["care_need_cob_aus"]]),
  compare("Born: other main-English-speaking country vs Australia",
          pct[["care_need_cob_mes"]], pct[["care_need_cob_aus"]])
)

print(result, row.names = FALSE)

# These ranges reflect rounding only. They are NOT confidence intervals, and
# nothing here is adjusted for age or sex.
