#' Import RNA-seq data
#' @description
#' Imports RNA-seq read counts and sample information
#' from two tab-separated text files.
#' @param counts_file Path to the RNA-seq counts file.
#' @param sample_file Path to the sample information file.
#'
#' @return A list containing a count matrix (counts)
#' and a sample information table (samples) used by
#' filter_genes() and run_edger().
#' @export
#' @examples
#' library(Seminarmethods)
#' \dontrun{
#' data <- import_data("../Data/E-MTAB-2523.counts.txt",
#'                     "../Data/E-MTAB-2523_sample table.txt")
#' }
#'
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

