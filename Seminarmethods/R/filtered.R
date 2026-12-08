#' Filter low-expressed genes
#'
#' @description
#' Removes low-expressed genes using edgeR.
#'
#' @param counts A matrix of RNA-seq read counts.
#' @param samples A data frame containing sample information.
#' @param disease_col Name of the disease column.
#'
#' @return A DGEList object containing filtered counts.
#'
#' @export
#'
#' @examples
#' library(Seminarmethods)
#' filter_genes(matrix(c(25, 50, 75, 100), nrow = 1),
#'              data.frame(disease = c("normal", "normal",
#'                                     "carcinoma", "carcinoma")))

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
