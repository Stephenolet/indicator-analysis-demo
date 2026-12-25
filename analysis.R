# Synthetic illustration of aggregate indicator checks and summary tables.
# All input values are fictional and no external services are called.

args <- commandArgs(trailingOnly = TRUE)
input_path <- if (length(args) >= 1) args[[1]] else "data/synthetic_indicators.csv"
output_dir <- if (length(args) >= 2) args[[2]] else "outputs"

required <- c("week", "site", "service_area", "measure", "weekly_value",
              "cumulative_value", "target_value", "submitted")
records <- read.csv(input_path, stringsAsFactors = FALSE)
missing_columns <- setdiff(required, names(records))
if (length(missing_columns)) {
  stop("Input is missing required columns: ", paste(missing_columns, collapse = ", "))
}

numeric_fields <- c("weekly_value", "cumulative_value", "target_value")
if (any(!complete.cases(records[, required]))) stop("Input contains missing required values.")
if (any(vapply(records[, numeric_fields], function(x) any(x < 0), logical(1)))) {
  stop("Values and targets must be zero or greater.")
}

records$progress_percent <- ifelse(
  records$target_value > 0,
  round(100 * records$cumulative_value / records$target_value, 1),
  NA_real_
)
records$review_status <- ifelse(records$submitted, "Submitted", "Missing report")

summary_table <- aggregate(
  cbind(weekly_value, cumulative_value, target_value) ~ site + service_area + measure,
  data = records,
  FUN = sum
)
summary_table$progress_percent <- ifelse(
  summary_table$target_value > 0,
  round(100 * summary_table$cumulative_value / summary_table$target_value, 1),
  NA_real_
)
submitted_summary <- aggregate(
  as.integer(submitted) ~ site + service_area + measure,
  data = records,
  FUN = sum
)
names(submitted_summary)[[4]] <- "submitted_reports"
summary_table <- merge(summary_table, submitted_summary,
                        by = c("site", "service_area", "measure"), all = TRUE)

dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
write.csv(summary_table, file.path(output_dir, "summary.csv"), row.names = FALSE)
cat("Synthetic aggregate summary written to", file.path(output_dir, "summary.csv"), "\n")
