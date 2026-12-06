run_edger <- function(filtered, samples){

  # Normalise the data
  filtered <- edgeR::calcNormFactors(filtered)

  # Define disease groups
  disease <- factor(ssamples[[disease_col]],
                    levels = c("normal", "carcinoma"))

  # Identify individual patients
  individual <- factor(samples[[individual_col]])

  # Create the design matrix
  design <- stats::model.matrix(~ individual + disease)

  # Estimate dispersion
  filtered <- edgeR::estimateDisp(filtered, design)

  # Fit the statistical model
  fit <- edgeR::glmQLFit(filtered, design)

  # Compare carcinoma and normal tissue
  test <- edgeR::glmQLFTest(fit, coef = ncol(design))

  # Extract results for all genes
  results <- edgeR::topTags(test, n = Inf)$table

  # Add gene symbols
  results$SYMBOL <- rownames(results)

  return(results)
}
