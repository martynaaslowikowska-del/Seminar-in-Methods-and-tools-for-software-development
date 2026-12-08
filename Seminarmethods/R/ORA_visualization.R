#' ORA_visualization
#'
#' @param GO
#' Function parameter defining the variable storing the results of the over-representation GO analysis results.
#' @param KEGG
#' Function parameter defining the variable storing the results of the over-representation KEGG analysis results.
#' @param num_top_terms_GO
#' Function parameter defying numeric value, which represent the number of top enriched terms that should be visualized in tree-plot (based on ORA GO analysis)
#' @param num_top_terms_KEGG
#' Function parameter defying numeric value, which represent the number of top enriched terms that should be visualized in tree-plot (based on ORA KEGG analysis)
#' @param cluster_num_GO
#' Function parameter defying numeric value, representing the number of cluster that should be presented in tree-plot visualization of ORA GO analysis.
#' @param cluster_num_KEGG
#' Function parameter defying numeric value, representing the number of cluster that should be presented in tree-plot visualization of ORA KEGG analysis.
#'
#' @returns
#' List consisting of four elements each of them containing different visualization results:
#' -\code{oraGO_dotplot} dot plot from ORA GO analysis results
#' -\code{oraKEGG_dotplot} dot plot from ORA KEGG analysis results
#' -\code{oraGO_treeplot} tree plot based on pairwise similarities of enriched terms from ORA GO analysis
#' -\code{oraKEGG_treeplot} tree plot based on pairwise similarities of enriched terms from ORA KEGG analysis
#' @export
#'
#' @examples
#' \dontrun{DEGs_xlsx <- importing_DEGs("C:/Users/szcze/OneDrive/Dokumenty/dge_data1.xlsx",TRUE)
#' gene_SYMBOLS <- extracting_SYMBOLS(DEGs_xlsx,'Gene.Symbol')
#' converting <- entrez_ID_convert(gene_SYMBOLS)
#' enrichment_analysis <- enrichment_analysis(converting$entrez_ID,0.05,'MF')
#' ORA_visualization(enrichment_analysis$GO,enrichment_analysis$KEGG,15,15,5,5)}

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

  #exception handling if-stop in case the function parameters for tree plot visualization are not numeric
  if (!is.numeric(num_top_terms_GO)){
    stop("The provided function parameter for the top enriched terms (GO ORA) that will be visualized in the treeplot has to be numeric ")
  }
  if (!is.numeric(num_top_terms_KEGG)){
    stop("The provided function parameter for the top enriched terms (KEGG ORA) that will be visualized in the treeplot has to be numeric ")
  }
  if (!is.numeric(cluster_num_GO)){
    stop("The provided function parameter for the number of clusters (GO ORA) that will be visualized in the treeplot has to be numeric ")
  }
  if (!is.numeric(cluster_num_KEGG)){
    stop("The provided function parameter for the number of clusters (KEGG ORA) that will be visualized in the treeplot has to be numeric ")
  }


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
