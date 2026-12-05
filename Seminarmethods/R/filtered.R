filter_genes <- function(counts, samples){

  # Create a DGEList object
  dge <- edgeR::DGEList(counts = counts,
                        group = samples$disease)

  # Identify genes with sufficient expression
  keep <- edgeR::filterByExpr(dge)

  # Remove low-expressed genes
  dge <- dge[keep, , keep.lib.sizes = FALSE]

  # Return filtered data
  return(dge)
}
