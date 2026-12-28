# Zebra finch annotation and count audit

## Completed local RStudio checkpoint (2026-12-27)

The authors' [HVC_RA folder](https://cloud.biohpc.swmed.edu/index.php/s/nLicEtkmjGGmRF8?dir=/HVC_RA) includes the full `HVC_RA.qs` (~2.1 GB) and smaller `HVC_RA_GLUT.qs` (~940 MB). The smaller object was successfully loaded on an 8 GB Apple silicon Mac using R 4.5.0, qs 0.27.3, compatible stringfish 0.18.0 and Seurat. Compressed files expand in memory. Galaxy RStudio remained in the starting state, so the actual audit was local.

## Rerun the audit

Download the smaller author QS file and `GSE153665_RAW.tar` from GEO (see [data inventory](../../data/README.md)). From the repository root in RStudio:

```r
source("scripts/R/audit/run_audit.R")
```

Select the QS and TAR files when prompted. The output directory is `data/processed/zebra_audit/` (Git-ignored). Close other large applications to free RAM. If the working R library is already installed, skip setup. Otherwise inspect and run `scripts/R/audit/00_setup.R` in a fresh R session; it installs legacy compatible dependencies. Only modify the library if necessary.

Terminal alternative, from the repository root:

```bash
Rscript scripts/R/audit/run_audit.R data/raw/HVC_RA_GLUT.qs data/raw/GSE153665_RAW.tar
```

Optional third positional argument sets another output location.

| Script | Purpose |
|---|---|
| `00_setup.R` | Optional compatible legacy package setup |
| `01_load_annotations.R` | Filter zebra HVC and inspect RNA assay, labels and library counts |
| `02_reconcile_geo.R` | Stream compressed count tables, verify barcodes and infer library mapping |
| `03_gene_and_count_audit.R` | Reconcile NKX names, check extra features and compare six nuclei |
| `04_export.R` | Write metadata, gene map, cluster and matching summaries, R session info |
| `run_audit.R` | Orchestrate the numbered scripts from repository root |

The scripts consolidate commands that succeeded in RStudio, with explicit validation and memory-safe parsing. They have not been independently rerun end-to-end on the full author QS file in this environment. See [observed audit results](../../results/preliminary/zebra_audit/README.md) and [research log](../../docs/research_log.md).

Key result: 11,689 of 11,689 selected zebra HVC nuclei matched GEO; 17,430 original labels reconciled; 104,580 expression values spot-checked across six nuclei, zero mismatches. This is not full matrix equality. Use original RNA counts, rather than integrated expression, for sample-aware differential expression. No zebra marker testing has been performed.

The legacy `export_metadata.R` script is also retained for a simple metadata-only export.
