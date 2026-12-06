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
  duplicated<-entrez_ID[duplicated(entrez_ID)]
  duplicated_entrez<-duplicated[!is.na(duplicated)]

  #removing duplicates
  entrez_ID<-entrez_ID[!duplicated(entrez_ID)]

  #returning Entrez IDs for later steps
  return(list(
    entrez_ID = entrez_ID,
    duplicated_entrez_found = duplicated_entrez))
}
