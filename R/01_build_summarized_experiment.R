library(SummarizedExperiment)
library(dplyr)
library(tidyr)

expr_clean <- raw_expr %>%
  pivot_wider(names_from = SampleID, values_from = Expression, values_fn = sum)

expr_df <- as.data.frame(expr_clean)
rownames(expr_df) <- expr_df$Gene
counts_matrix <- as.matrix(expr_df[, -1])
storage.mode(counts_matrix) <- "numeric"

col_data <- as.data.frame(metadata)
rownames(row_data) <- rownames(counts_matrix)

se <- SummarizedExperiment(
  assays = list(counts = counts_matrix),
  colData = col_data,
  rowData = row_data
)

dir.create("data/processed", showWarnings = FALSE, recursive = TRUE)
saveRDS(se, file = "data/processed/summarized_experiment.rds")

