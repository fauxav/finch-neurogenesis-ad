# Data sources and acquisition

Raw/large datasets are retrieved independently and deliberately excluded from Git. Store them under `data/raw/`, and record source URL, download date, SHA-256 and genome annotation version.

| Source | Link | Material | Status |
|---|---|---|---|
| Zebra finch | [GSE153665](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE153665) | GSE153665_RAW.tar, 4 count tables (three HVC, one RA) | Downloaded and inventoried locally; no author cluster labels in archive |
| Zebra finch original labels | [Authors' HVC_RA folder](https://cloud.biohpc.swmed.edu/index.php/s/nLicEtkmjGGmRF8?dir=/HVC_RA) | HVC_RA.qs (merged Seurat v3, about 2.1 GB); HVC_RA_GLUT.qs (glutamatergic subset, about 940 MB) | Smaller subset loaded locally; all 11,689 zebra HVC nuclei matched to the original GEO libraries; all 17,430 gene labels reconciled; sampled counts verified |
| Bengalese finch | [GSE150486](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE150486) | GSE150486_metadata.txt.gz and GSE150486_umi_counts.txt.gz | Available; pilot complete |
| Human hippocampus | [GSE268609](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE268609); [Nature paper](https://doi.org/10.1038/s41586-026-10169-4) | Supplementary Table 9 (AD vs HA DE results) and full tested-gene information | Published Supplementary Table 9 retrieved and preliminarily inspected; full tested-gene universe pending |
| Zebra finch reference | [GCF_048771995.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_048771995.1/) | T2T reference FASTA and matched annotation | Identified; download and identifier reconciliation pending |

## Zebra finch counts

Download the supplementary archive from GEO's series page, or use:

```bash
mkdir -p data/raw
curl -L --fail 'https://ftp.ncbi.nlm.nih.gov/geo/series/GSE153nnn/GSE153665/suppl/GSE153665_RAW.tar' -o data/raw/GSE153665_RAW.tar
tar -tf data/raw/GSE153665_RAW.tar
```

The original study integrated Bengalese and zebra finch cells via Seurat. Use the original metadata fields `species`, `position2`, `cluster_int_sub2`, and `orig.ident` to isolate zebra HVC data and identify the source library plus barcode. Completed matching using the compound library/barcode key, not suffix alone. Verified mapping: HVC_AV_C_seurat (_2) → HVC_1; HVC_CTRL_C_seurat (_1) → HVC_3; HVC_X_C_seurat (_3) → HVC_2. See [audit outputs](../results/preliminary/zebra_audit/README.md). A six-nucleus count spot-check (104,580 expression values) found no differences. Full per-nucleus metadata and data outputs are regenerated locally and not committed.

## Human data

Published Supplementary Table 9 was retrieved from the publication's supplementary files ([archive](https://pmc-oa-opendata.s3.amazonaws.com/PMC13048220.2/41586_2026_10169_MOESM9_ESM.zip)). The immature-neuron AD vs healthy-ager contrast has only two reported genes at q < 0.05; full tested-gene information is still required. Confirm gene identifiers and eligible tested genes before analysis. A list containing only significant genes cannot serve as the full tested gene background. No protected participant data or nonpublic datasets are needed for the initial project.

## Reference

Get the exact T2T reference and matching annotation from NCBI Datasets. Existing count tables were generated with an older reference; remapping symbols/accessions to the T2T annotation does not re-quantify reads.
