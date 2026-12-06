#setting up a function responsible for performing enrichment analysis
Enrichment_analysis <- function(entrez_ID,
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

  #returnning variables storing the results from ORA from both GO and KEGG
  return(list(
    GO = ora_GO,
    KEGG = ora_KEGG
  ))
}

#setting up a function responsible for visualizing the results from ORA GO and ORA KEGG
ORA_visualization <- function(GO,
                              KEGG,
                              num_top_terms_GO = 15,
                              num_top_terms_KEGG = 15,
                              cluster_num_GO = 5,
                              cluster_num_KEGG = 5){

  #generating a dotplot for ORA GO results
  ora_GO_dot <- enrichplot::dotplot(GO,
                                    x='GeneRatio')+
    ggplot2::ggtitle('Dotplot ORA from enriched genes (GO) ')+
    ggplot2::theme(plot.title=ggplot2::element_text(color='black',
                                                    size=14,
                                                    face='bold.italic'))

  #generating a dotplot for ORA KEGG results
  ora_KEGG_dot <- enrichplot::dotplot(KEGG,
                                      x='GeneRatio')+
    ggplot2::ggtitle('Dotplot ORA from enriched genes (KEGG)')+
    ggplot2::theme(plot.title=ggplot2::element_text(color='black',
                                                    size=14,
                                                    face='bold.italic'))

  #generating pairwise similarities on enriched terms based on ORA GO results
  ora_GO_similarity <- enrichplot::pairwise_termsim(GO)

  #generating treeplot based on pairwise similarities on enriched terms (GO)
  ora_GO_tree <- enrichplot::treeplot(ora_GO_similarity,
                                      showCategory = num_top_terms_GO,
                                      nCluster = cluster_num_GO,
                                      cladelab_offset = 25,
                                      fontsize_cladelab = 5) +
    ggtree::hexpand(.3)+
    ggplot2::ggtitle('Treeplot ORA from enriched genes (GO)')+
    ggplot2::theme(plot.title=ggplot2::element_text(color='black',
                                                    size=14,
                                                    face='bold.italic'))

  #generating pairwise similarities on enriched terms based on ORA KEGG results
  ora_KEGG_similarity <- enrichplot::pairwise_termsim(KEGG)

  #generating treeplot based on pairwise similarities on enriched terms (KEGG)
  ora_KEGG_tree <- enrichplot::treeplot(ora_KEGG_similarity,
                                        showCategory = num_top_terms_KEGG,
                                        nCluster = cluster_num_KEGG,
                                        cladelab_offset = 25,
                                        fontsize_cladelab = 5) +
    ggtree::hexpand(.3)+
    ggplot2::ggtitle('Treeplot ORA from enriched genes (KEGG)')+
    ggplot2::theme(plot.title=ggplot2::element_text(color='black',
                                                    size=14,
                                                    face='bold.italic'))

  return(list(
    oraGO_dotplot = ora_GO_dot,
    oraKEGG_dotplot = ora_KEGG_dot,
    oraGO_treeplot = ora_GO_tree,
    oraKEGG_treeplot = ora_KEGG_tree
  ))
}
