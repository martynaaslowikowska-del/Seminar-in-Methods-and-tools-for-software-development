import_data <- function(counts_file, sample_file) {

  # Import gene expression counts
  counts <- utils::read.delim(counts_file,
                              header = TRUE,
                              row.names = 1,
                              check.names = FALSE)

  # Import sample information
  samples <- utils::read.delim(sample_file,
                               header = TRUE,
                               stringsAsFactors = FALSE)

  # Check that sample names match in both files
  if (!identical(colnames(counts), samples$sample)) {
    stop("Sample names or their order do not match.")
  }

  # Return both datasets
  return(list(counts = as.matrix(counts),
              samples = samples))
}
