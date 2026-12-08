#' Filter low-expressed genes
#'
#' @description
#' Removes low-expressed genes using edgeR based on
#' the data obtained from import_data().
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

filter_genes <- function(counts, samples, disease_col = "disease"){

  # Check if the specified column exists
  if (!disease_col %in% colnames(samples)){
    stop("The specified disease column was not found.")
  }

  # Create a DGEList object
  dge <- edgeR::DGEList(counts = counts,
                        group = samples[[disease_col]])

  # Identify genes with sufficient expression
  keep <- edgeR::filterByExpr(dge)

  # Remove low-expressed genes
  dge <- dge[keep, , keep.lib.sizes = FALSE]

  # Return filtered data
  return(dge)
}
