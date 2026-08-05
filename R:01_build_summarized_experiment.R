library(SummarizedExperiment)
library(tidyr)
library(dplyr)

counts_wide <- tidyr::pivot_wider(
  data = expression,
  names_from = SampleID,
  values_from = Expression
)
  

counts_mat <- as.matrix(counts_wide[, -1])
rownames(counts_mat) <- counts_wide$Gene

col_df <- as.data.frame(col_data)
rownames(col_df) <- col_df$sample_id

counts_mat <- counts_mat[, rownames(col_df)]

se <- SummarizedExperiment(
  assays = list(counts = counts_mat),
  colData = col_df
)

dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)
saveRDS(se, file = "data/processed/summarized_experiment.rds")

message("SummarizedExpreiment object succesfully created and saved!")