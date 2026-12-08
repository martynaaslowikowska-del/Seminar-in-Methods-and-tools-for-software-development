#' enrichment_analysis
#'
#' @param entrez_ID
#' Function parameter-vector obtained from the list holding Entrez ID (that were obtained from the conversion from gene symbols)
#' @param pval
#' Function parameter-numeric value defining the p value cutoff for the enrichment analysis.
#' @param ontology_defined
#' Function parameter specifying which gene ontology should be used for the over-representation analysis (GO).
#' The accepted values for this parameter: "BP", "MF","CC","ALL".
#'
#' @returns
#' List consisting of two variables, GO variable storing the results from GO over-representation analysis,
#' KEGG variable storing the results from KEGG over-representation analysis.
#' @export
#'
#' @examples
#' \dontrun{DEGs_xlsx <- importing_DEGs("C:/Users/szcze/OneDrive/Dokumenty/dge_data1.xlsx",TRUE)
#' gene_SYMBOLS <- extracting_SYMBOLS(DEGs_xlsx,'Gene.Symbol')
#' converting <- entrez_ID_convert(gene_SYMBOLS)
#' enrichment_analysis <- enrichment_analysis(converting$entrez_ID,0.05,'MF')}

#setting up a function responsible for performing enrichment analysis
enrichment_analysis <- function(entrez_ID,
                                pval = 0.05,
                                ontology_defined = 'MF'){

  #setting up an if-stop condition for exception handling if p-value in function argument is not numeric value, if argument is missing or p-value is not fitting the 0<p-value<1 criteria
  if (!is.numeric(pval) ||
      is.na(pval) ||
      pval < 0 ||
      pval > 1) {
    stop("The p-value cutoff must be a single numeric value between 0 and 1.")}

  #performing GO over-representation analysis defined for the human species
  ora_GO <- clusterProfiler::enrichGO(
    gene = entrez_ID,
    OrgDb = org.Hs.eg.db::org.Hs.eg.db,
    ont = ontology_defined,
    pvalueCutoff = pval,
    readable = TRUE)

  #performing KEGG over-representation analysis defined for the human species
  ora_KEGG <- clusterProfiler::enrichKEGG(
    gene = entrez_ID,
    organism = 'hsa',
    keyType = 'kegg',
    pvalueCutoff = pval
  )

  #returning variables storing the results from ORA from both GO and KEGG
  return(list(
    GO = ora_GO,
    KEGG = ora_KEGG
  ))
}
