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

#setting up a function responsible for extracting the gene symbols from DEGs containing file
extracting_SYMBOLS <- function(DEGs_xlsx,
                               genes_column = 'SYMBOL'){

  #acessing the column which consist of gene symbols based on parameter predefined in function arguments
  gene_SYMBOLS <- DEGs_xlsx[[genes_column]]

  #returning the extracted gene symbols
  return(gene_SYMBOLS)
}
