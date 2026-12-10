# Seminar-in-Methods-and-tools-for-software-development
Seminar for the course Methods and Tools for Software Development in Bioinformatics - HIS. 

# Project title 
**Enrichment analysis on RNA-seq data**

## Authors 
Martyna Slowikowska and Pola Szczepanik. 

## Description 
This project includes an analysis pipeline for RNA-seq enrichment analysis. It includes all necessary preprocessing steps, such as filtering low-expressed genes in order to identify differentially expressed genes in later steps based on FDR and log2 fold change and performing over-representation analysis (GO, KEGG) on the identified DEGs, which are later visualised in the form of a dot plot and a tree plot.
The goal of this project is to develop a user-friendly algorithm that is reproducible, clear and allows users to adjust it based on the needs of their analysis. 

## Requirements 
* R version 4.2 or higher
* Bioconductor version appropriately corresponding to the R version (here developed on R version 4.5.2 and Bioconductor version 3.22)

## Functions contained within this package 
The order of execution of functions contained in this package should be as follows: 
* `import_data()` -> function responsible for importing RNA-seq counts and sample data
* `filter_genes()` -> function responsible for removing low-expressed genes 
* `run_edger()` -> function responsible for normalisation of RNA-seq count data and performing differential expression analysis
* `filter_degs()` -> function responsible for selecting differentially expressed genes based on FDR and absolute log2 fold change thresholds
* `export_degs()` -> function responsible for exporting DEGs into an Excel file 
* `importing_DEGs()` -> function responsible for importing DEGs from an Excel file 
* `extracting_SYMBOLS()` -> function responsible for extracting the column storing gene symbols (from imported DEGs)
* `entrez_ID_convert()` -> function responsible for converting gene symbols into Entrez IDs
* `enrichment_analysis()` -> function responsible for performing over-representation analysis (GO, KEGG)
* `ORA_visualization()` -> function responsible for visualising ORA results in the form of a dot plot and a tree plot

## File manifest 
* `Seminar-in-Methods-and-tools-for-software-development/README.md` -> project description and user manual
* `Seminar-in-Methods-and-tools-for-software-development/Seminarmethods/R` -> folder containing all of the created functions for the enrichment analysis
* `Seminar-in-Methods-and-tools-for-software-development/Seminarmethods/man` -> folder containing Rd files supplying the documentation for each function, based on `roxygen2`
* `Seminar-in-Methods-and-tools-for-software-development/Seminarmethods/.Rbuildignore` -> specifies files and directories that should be excluded when building the R package
* `Seminar-in-Methods-and-tools-for-software-development/Seminarmethods/DESCRIPTION` -> file containing description of the project, authors, encoding specification, etc., as well as the dependencies
* `Seminar-in-Methods-and-tools-for-software-development/Seminarmethods/NAMESPACE` -> file defining the functions accesible by the users

## Input file requirements
To run this package successfully, the user needs to supply RNA-seq counts and sample files. This package supports RNA-seq from *Homo sapiens*, as it is based on the human annotation database (`org.Hs.eg.db`)
* `import_data()` function takes those files as function parameters.
* RNA-seq counts file should contain a raw counts matrix.
* RNA-seq sample file should contain information about the classification of the samples based on the individual they were obtained from, sex and the corresponding disease status.

When running this package `export_degs()` function generates an Excel file storing the DEGss.
* The DEGs Excel file should be defined as a function parameter in order for `importing_DEGs()` function to be able to execute the import.
* DEGs Excel file should be examined in order to be able to specify the column containing gene symbols so it can be extracted in `extracting_SYMBOLS()` function.

## Input validation

The package checks whether:

- Sample names match and appear in the same order in both files.
- The specified disease and individual columns exist.
- The reference and comparison groups are different.
- The sample information contains exactly the two specified groups.

If any of these conditions are not met, the analysis stops
and an error message is displayed.
  

## Usage instructions

First, clone the repository using Git Bash or the terminal.

```bash
git clone https://github.com/martynaaslowikowska-del/Seminar-in-Methods-and-tools-for-software-development.git
cd Seminar-in-Methods-and-tools-for-software-development/Seminarmethods
```

Open the `Seminarmethods.Rproj` file in RStudio.

If devtools is not installed, run the following command in the R console.

```r
install.packages("devtools")
```

Install and load the package.

```r
devtools::install()
library(Seminarmethods)
```

* All of the necessary packages for execution of this project are contained within **Description**; therefore, they do not need individual installation.

## Help 
In order to find out more information on how to implement functions in this package, use `help()` ex. `help("extracting_SYMBOLS")` to access individual documentation files. 
