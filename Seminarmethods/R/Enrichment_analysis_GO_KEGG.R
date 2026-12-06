#setting up a function responsible for performing enrichment analysis
enrichment_analysis <- function(entrez_ID,
                                pval = 0.05,
                                ontology_defined = 'MF'){

  #setting up an if-stop condition for exception handling if p-value in function argument is not numeric value
  if(!is.numeric(pval)){
    stop('Provided p-value argument has to be numeric.')
  }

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
