#' entrez_ID_convert
#' @description
#' Function responsible for converting stored gene symbols into Entrez IDs.
#'
#' @param gene_SYMBOLS
#' Function parameter consisting of a vector storing the extracted gene Symbols.
#'
#' @returns
#' List containing the extracted Entrez IDs, stored in a variable as well as Entrez IDs that were found to be duplicated.
#' @export
#'
#' @examples
#' \dontrun{DEGs_xlsx <- importing_DEGs("C:/Users/szcze/OneDrive/Dokumenty/dge_data1.xlsx",TRUE)
#' gene_SYMBOLS <- extracting_SYMBOLS(DEGs_xlsx,'Gene.Symbol')
#' entrez_ID_convert(gene_SYMBOLS)}

#setting up a function responsible for converting gene Symbols into Entrez IDs processing for later enrichment analysis
entrez_ID_convert <- function(gene_SYMBOLS){

  #conversion of format of gene handles from Symbol to Entrez ID
  entrez_ids_conversion <- clusterProfiler::bitr(
    gene_SYMBOLS,
    fromType = "SYMBOL",
    toType = "ENTREZID",
    OrgDb = org.Hs.eg.db::org.Hs.eg.db
  )

  #extracting of the Entrez IDs
  entrez_ID <- entrez_ids_conversion[["ENTREZID"]]

  #removing missing values
  entrez_ID <- stats::na.omit(entrez_ID)

  #storing the duplicated Entrez IDs
  duplicated_ids<-entrez_ID[duplicated(entrez_ID)]
  duplicated_entrez<-duplicated_ids[!is.na(duplicated_ids)]

  #removing duplicates
  entrez_ID<-entrez_ID[!duplicated(entrez_ID)]

  #returning Entrez IDs for later steps
  return(list(
    entrez_ID = entrez_ID,
    duplicated_entrez_found = duplicated_entrez))
}
