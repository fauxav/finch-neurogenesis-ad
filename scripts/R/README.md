# Seurat metadata extraction

Next step (not yet run): download `HVC_RA.qs` from the [author share](https://cloud.biohpc.swmed.edu/index.php/s/nLicEtkmjGGmRF8?dir=/HVC_RA). The combined Seurat v3 object is about 2.1 GB on disk and may require much more RAM when loaded. Use a lab server if necessary. Install compatible R, qs, and Seurat dependencies.

```bash
Rscript scripts/R/export_metadata.R data/raw/HVC_RA.qs data/processed/finch_metadata.tsv
```

Confirm that all required metadata columns exist, check a species-by-region-by-cluster table, and reconcile cell IDs and libraries with the GEO count tables before marker testing. Do not use only raw barcode sequences to merge libraries.

The deposited labels were derived from integrated species data; independently assess zebra finch cluster representation. The HVC_Glut-2 classification is a candidate immature population, not direct evidence of individual neuron birth dates.
