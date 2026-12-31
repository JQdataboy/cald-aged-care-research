# Note 001: What can the published care-needs figures tell us?

*Draft, 31 December 2026. Prepared with AI assistance; my own line-by-line re-check is still to come.*

## Short answer

At 30 June 2025, 49% of permanent aged care residents who preferred a language other than English were assessed as "not mobile", compared with 42% of residents who preferred English. That is a gap of about 7 percentage points (6 to 8 after allowing for rounding in the source). The published figures are not adjusted for age, sex or location, so they cannot say why the gap exists.

## Figures

People living in permanent residential care with a current AN-ACC assessment, share in the "not mobile" category (Classes 9–13), 30 June 2025:

| Group | Not mobile | Reference group | Difference (range from rounding) | Ratio (range from rounding) |
|---|---|---|---|---|
| Prefers a language other than English | 49% | 42%, prefers English | +7 points (6 to 8) | 1.17 (1.14 to 1.19) |
| Born in a non-English-speaking country | 45% | 42%, born in Australia | +3 points (2 to 4) | 1.07 (1.05 to 1.10) |
| Born in another main-English-speaking country | 40% | 42%, born in Australia | −2 points (−3 to −1) | 0.95 (0.93 to 0.98) |

The ranges only reflect that the source rounds to whole percentages. They are not confidence intervals.

## Reading the figures

1. **The choice of variable matters.** The gap is larger by preferred language (7 points) than by country of birth (3 points). Many people born in non-English-speaking countries prefer English, so the two variables describe different groups.
2. **The comparison is among people already in care.** It describes who is in residential care and in what condition. It does not measure access to care.
3. **Similar-looking percentages may not be comparable.** 18% of home care users preferred a language other than English at 30 June 2025, and 16% of Australians aged 65 and over spoke a language other than English at home in the 2021 Census. These use different questions, dates and age ranges, so I do not treat 18% against 16% as evidence of over- or under-use.

## Explanations the figures cannot separate

- **Age and sex.** Mobility category varies with both.
- **Location.** The not-mobile share was 44% in metropolitan areas and 36% in very remote communities. If language groups are distributed differently across areas, location could account for part of the gap.
- **Timing of entry.** Some groups may enter residential care later, with higher needs.
- **Assessment.** The assessment itself may work differently across languages.

## Next step

AIHW publishes a confidentialised unit record file with mobility category, age group, sex, state, country of birth and preferred language. A logistic regression of "not mobile" on preferred language, adjusted for age group, sex and state, would show how much of the 7-point gap remains.

## Reproduce

Base R, no packages. From this folder:

```
Rscript analysis.R
```

Tested with R 4.6.0. Inputs are in `published_figures.csv`.

## Sources

Australian Institute of Health and Welfare, GEN Aged Care Data, pages last updated 29 May 2026, accessed 31 December 2026, CC BY 4.0:

- [People's care needs in aged care](https://www.gen-agedcaredata.gov.au/topics/people-s-care-needs-in-aged-care): not-mobile percentages by language, country of birth and remoteness
- [People using aged care](https://www.gen-agedcaredata.gov.au/topics/people-using-aged-care): home care share; Census figures, citing ABS (2021)

The differences, ratios and rounding ranges are my calculations, not AIHW's.
