#' filter_degs
#'
#' @description
#' Filters differentially expressed genes based on
#' FDR and absolute log2 fold change.
#'
#' @param results A data frame returned by run_edger().
#' @param fdr False discovery rate threshold.
#' @param logfc Absolute log2 fold change threshold.
#'
#' @return A data frame containing differentially expressed genes
#' that can be passed directly to export_degs().
#'
#' @export
#'
#' @examples
#' library(Seminarmethods)
#' filter_degs(data.frame(logFC = 2, FDR = 0.01))

filter_degs <- function(results, fdr = 0.05, logfc = 1){

  # Select genes that meet both thresholds
  keep <- results$FDR < fdr & abs(results$logFC) >= logfc

  # Extract differentially expressed genes
  degs <- results[which(keep), ]

  return(degs)
}
