# Signed network-smoothed fgsea validation

This repository contains a preliminary validation notebook for comparing standard fgsea against network-smoothed fgsea rankings. The final report notebook is `5_20.ipynb`.

## Research question

The project asks whether signed network smoothing improves pathway-level sensitivity over standard fgsea while preserving biological specificity. The main comparison is:

- `Standard`: fgsea on the original signed test-statistic ranking.
- `Signed_Smooth`: fgsea after signed network smoothing.
- `Absolute_Smooth`: an exploratory control using absolute-smoothed statistics.

The validation focuses on whether Signed Smooth improves recovery of network-structured immune signaling, especially interferon and JAK-STAT biology, without simply inflating false positives.

## Key findings

Across the initial result table:

- Standard fgsea: 304 significant hits.
- Signed Smooth: 1,192 significant hits.
- Absolute Smooth: 6,257 significant hits.

Absolute Smooth produces many more hits and is likely inflated because the absolute-value transformation removes directionality. Signed Smooth appears more promising for IFN/JAK-STAT and immune signaling contexts, but the result is context-dependent.

Current cautious interpretation:

> Signed Smooth is a promising sensitivity-enhancing method for network-structured immune signaling, especially IFN/JAK-STAT biology, but it is not universally better than standard fgsea and requires specificity checks.

This is a preliminary validation pipeline, not final biological proof.

## How to run

Open `5_20.ipynb` in Jupyter, VS Code, or another notebook viewer.

To install R dependencies:

```r
source("requirements.R")
```

To rerun the project, start R/Jupyter from the repository root so relative paths resolve correctly.

## Required files

The only private/local dataset expected for full regeneration is:

- `geodatasets 1.rdata`: local source object used by `4_28.ipynb` to generate the derived master results and by `5_20.ipynb` for the optional GSE69683 label-permutation validation.

Suggested run order:

1. Place `geodatasets 1.rdata` in the repository root.
2. Run `4_28.ipynb` to generate `Final_Master_Results.csv`.
3. Run `5_20.ipynb` to generate the validation summaries and plots in `validation_outputs/`.

`5_20.ipynb` also uses public resources through `GEOquery`, `msigdbr`, and network retrieval code. Internet access is needed unless the relevant local caches already exist.

## Generated outputs

Generated CSVs, plots, caches, and `Final_Master_Results.csv` are intentionally not committed. They can be regenerated locally from the notebooks and the private/local source data.

## Intentionally excluded

The following are intentionally excluded for privacy, size, or reproducibility hygiene:

- `geodatasets 1.rdata`
- `Final_Master_Results.csv`
- Generated `validation_outputs/` files
- `.rds` cache files, including `validation_outputs/network_and_geneset_cache.rds`
- Raw GEO source files and downloaded series matrix files
- Raw expression matrices
- Private metadata or patient/sample-level source data
- Local cache folders and notebook checkpoints

`geodatasets 1.rdata` is excluded because it is private/local source data. The repository documents the workflow but does not include raw/private data.

## Remaining dependencies

The notebooks can regenerate derived outputs when R dependencies, `geodatasets 1.rdata`, and public internet access are available. This keeps GitHub focused on the reproducible analysis code and documentation rather than generated artifacts.
