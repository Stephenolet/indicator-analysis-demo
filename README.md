# Indicator Analysis Methods, Synthetic Demo

This repository is a synthetic example of the R-based indicator analysis and publication-table workflows used in humanitarian programme monitoring. It is a new demonstration package, not a copy of project datasets or report outputs.

It uses base R and a small fictional aggregate dataset. The script checks required columns, calculates progress against targets, summarizes reports by fictional site and service area, and writes an aggregate CSV. It contains no household records, real indicator codes, district data, or project results.

Run from this folder with `Rscript analysis.R`. The sample input is `data/synthetic_indicators.csv`; output goes to `outputs/summary.csv`.

All values and labels are invented. Do not use the output for programme decisions.
