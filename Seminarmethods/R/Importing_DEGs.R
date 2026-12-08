#' importing_DEGs
#' @description
#' Function responsible for importing the excel DEGs file, which was generated as a last step of FDR and log2fold change filtering and returning the read file for later processing.
#'
#' @param filename
#' Function parameter defining a character string responsible for pointing the path of the excel file holding the DEGs.
#' @param structure_col
#' Function parameter (logical value) responsible for defining whether the column names are used in the excel file consisting of DEGs.
#'
#' @returns
#' Data frame consisting of the imported DEGs file (necessary for later processing steps)
#' @export
#'
#' @examples
#' \dontrun{importing_DEGs("C:/Users/szcze/OneDrive/Dokumenty/dge_data1.xlsx",TRUE)}

#setting up a function responsible for importing differently expressed genes excel file
importing_DEGs <- function(filename,
                           structure_col = TRUE){

  #reading excel file containing DEGs, with parameters predefined in function arguments
  DEGs_xlsx <- openxlsx::read.xlsx(
    xlsxFile = filename,
    colNames = structure_col,
    rowNames= FALSE,
    sheet = 1,
    na.strings = 'NA')

  #returning the file with DEGs
  return(DEGs_xlsx)
}

#' extracting_SYMBOLS
#' @description
#' Function responsible for extracting the column and storing the gene SYMBOLS from the imported DEGs file.
#'
#' @param DEGs_xlsx
#' Function parameter defining the data frame that holds the imported DEGs.
#' @param genes_column
#' Function parameter responsible for defining the column name of the column that consists of gene symbols in the DEGs containing data frame.
#' @returns
#' Vector consisting of the extracted gene symbols from the DEGs data frame (necessary for later processing steps)
#' @export
#'
#' @examples
#' DEGs_xlsx <- importing_DEGs("C:/Users/szcze/OneDrive/Dokumenty/dge_data1.xlsx",TRUE)
#' extracting_SYMBOLS(DEGs_xlsx,'Gene Symbol')

#setting up a function responsible for extracting the gene symbols from DEGs containing file
extracting_SYMBOLS <- function(DEGs_xlsx,
                               genes_column = 'SYMBOL'){

  #acessing the column which consist of gene symbols based on parameter predefined in function arguments
  gene_SYMBOLS <- DEGs_xlsx[[genes_column]]

  #returning the extracted gene symbols
  return(gene_SYMBOLS)
}
