filter_degs <- function(results, fdr = 0.05, logfc = 1){

  # Select genes that meet both thresholds
  keep <- results$FDR < fdr & abs(results$logFC) >= logfc

  # Extract differentially expressed genes
  degs <- results[which(keep), ]

  return(degs)
}
