#' export_degs
#'
#' @description
#' Exports differentially expressed genes to an Excel file.
#'
#' @param degs A data frame returned by filter_degs().
#' @param filename Path and name of the output Excel file.
#'
#' @return The path to the exported Excel file, which can
#' be passed directly to importing_DEGs().
#'
#' @export
#'
#' @examples
#' library(Seminarmethods)
#' export_degs(data.frame(SYMBOL = c("GeneA", "GeneB")),
#'             tempfile(fileext = ".xlsx"))
#'
export_degs <- function(degs, filename){

  # Save differentially expressed genes to Excel
  openxlsx::write.xlsx(degs, file = filename,
                       rowNames = FALSE,
                       overwrite = FALSE)

  return(filename)
}
