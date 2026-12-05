export_degs <- function(degs, filename){

  # Save differentially expressed genes to Excel
  openxlsx::write.xlsx(degs, file = filename,
                       rowNames = FALSE,
                       overwrite = FALSE)

  return(filename)
}
