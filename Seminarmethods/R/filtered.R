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
