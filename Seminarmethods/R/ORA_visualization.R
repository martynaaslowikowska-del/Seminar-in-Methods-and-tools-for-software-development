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
