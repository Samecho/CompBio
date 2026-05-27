# Install R dependencies for 5_20.ipynb.
# Run from R with: source("requirements.R")

cran_packages <- c(
  "dplyr",
  "tidyr",
  "stringr",
  "tibble",
  "ggplot2",
  "readr",
  "msigdbr",
  "Matrix",
  "BiocManager"
)

missing_cran <- cran_packages[!vapply(cran_packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_cran) > 0) {
  install.packages(missing_cran, repos = "https://cloud.r-project.org")
}

bioc_packages <- c(
  "limma",
  "fgsea",
  "GEOquery",
  "Biobase"
)

missing_bioc <- bioc_packages[!vapply(bioc_packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_bioc) > 0) {
  BiocManager::install(missing_bioc, ask = FALSE, update = FALSE)
}
