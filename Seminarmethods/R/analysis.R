  #' run_edger
  #'
  #' @description
  #' Normalises RNA-seq counts and performs differential
  #' expression analysis using edgeR.
  #'
  #' @param filtered A DGEList object containing filtered counts.
  #' @param samples A data frame containing sample information.
  #' @param disease_col Name of the disease column.
  #' @param individual_col Name of the individual column.
  #' @param reference Name of the reference group.
  #' @param comparison Name of the comparison group.
  #'
  #' @return
  #' A data frame containing differential expression
  #' results and gene symbols.
  #'
  #' @export
  #'
 #' @examples
 #' library(Seminarmethods)
 #' degs <- data.frame(SYMBOL = c("GeneA", "GeneB"))
 #' filename <- export_degs(degs, tempfile(fileext = ".xlsx"))
 #' DEGs_xlsx <- importing_DEGs(filename)
 #' extracting_SYMBOLS(DEGs_xlsx, "SYMBOL")

run_edger <- function(filtered, samples,
                      disease_col = "disease",
                      individual_col = "individual",
                      reference = "normal",
                      comparison = "carcinoma"){

  # Check if the specified columns exist
  if (!disease_col %in% colnames(samples)){
    stop("The disease column was not found.")
  }

  if (!individual_col %in% colnames(samples)){
    stop("The individual column was not found.")
  }

  # Check if the specified groups exist
  if (reference == comparison ||
      !setequal(unique(samples[[disease_col]]),
                c(reference, comparison))){
    stop("The sample data must have exactly the two specified groups.")
  }

  # Normalise the data
  filtered <- edgeR::calcNormFactors(filtered)

  # Define disease groups
  disease <- factor(samples[[disease_col]],
                    levels = c(reference, comparison))

  # Identify individual patients
  individual <- factor(samples[[individual_col]])

  # Create the design matrix
  design <- stats::model.matrix(~ individual + disease)

  # Estimate dispersion
  filtered <- edgeR::estimateDisp(filtered, design)

  # Fit the statistical model
  fit <- edgeR::glmQLFit(filtered, design)

  # Compare the specified groups
  test <- edgeR::glmQLFTest(fit, coef = ncol(design))

  # Extract results for all genes
  results <- edgeR::topTags(test, n = Inf)$table

  # Add gene symbols
  results$SYMBOL <- rownames(results)

  return(results)
}
