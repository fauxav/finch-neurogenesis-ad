# Seurat metadata extraction

## Local RStudio checkpoint (2026-12-27)

The authors' [HVC_RA folder](https://cloud.biohpc.swmed.edu/index.php/s/nLicEtkmjGGmRF8?dir=/HVC_RA) includes the full `HVC_RA.qs` (~2.1 GB) and smaller `HVC_RA_GLUT.qs` (~940 MB). The latter was successfully loaded in local RStudio on an 8 GB Apple silicon Mac, using R 4.5.0, qs 0.27.3, compatible stringfish 0.18.0, and Seurat. The compressed file may expand considerably in memory.

Commands used:

```r
library(qs)
library(Seurat)
path <- file.choose() # Select HVC_RA_GLUT.qs
obj <- qs::qread(path, nthreads = 1)
md <- obj@meta.data
dim(md)
colnames(md)
head(md)
zf_hvc <- subset(md, species == "zf" & position2 == "hvc")
dim(zf_hvc)
table(zf_hvc$cluster_int_sub2)
table(zf_hvc$orig.ident)
```

Observed metadata dimensions: 13,297 x 7; zebra HVC: 11,689 x 7. HVC_GLUT-2 contains 2,472 nuclei. See [research log](../../docs/research_log.md) for all counts.

Next commands (not yet run):

```r
table(zf_hvc$cluster_int_sub2, zf_hvc$orig.ident)
round(prop.table(table(zf_hvc$cluster_int_sub2, zf_hvc$orig.ident), margin = 2) * 100, 2)
Assays(obj)
DefaultAssay(obj)
```

For command-line metadata export, the existing script can be used with the chosen input object (not yet run):

```bash
Rscript scripts/R/export_metadata.R data/raw/HVC_RA_GLUT.qs data/processed/finch_metadata.tsv
```

Confirm metadata fields and reconcile cell IDs and original library names with the GEO counts before marker testing. Raw barcode sequences alone are not unique across libraries. Use original RNA expression rather than integrated expression for quantitative comparisons. The integrated labels were derived jointly across species. HVC_GLUT-2 is a candidate immature population, not direct evidence of individual neuron birth dates.
