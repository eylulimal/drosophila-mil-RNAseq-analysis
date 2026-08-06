library(SummarizedExperiment)
library(tidyr)
library(dplyr)

raw_expr <- read.csv("data/expression.csv")
metadata <- read.csv("data/metadata.csv")

expr_clean <- raw_expr %>%
  pivot_wider(names_from = sample_id, values_from = count_value, values_fn = sum)

expr_df <- as.data.frame(expr_clean)
rownames(expr_df) <- expr_df[, 1]
counts_matrix <- as.matrix(expr_df[, -1])
storage.mode(counts_matrix) <- "numeric"

col_data <- as.data.frame(metadata)
rownames(col_data) <- col_data$sample_id

row_data <- data.frame(gene_id = rownames(counts_matrix))
rownames(row_data) <- rownames(counts_matrix)

se <- SummarizedExperiment(
  assays = list(counts = counts_matrix),
  colData = col_data,
  rowData = row_data
)

dir.create("data/processed", showWarnings = FALSE, recursive = TRUE)
saveRDS(se, file = "data/processed/summarized_experiment.rds")

