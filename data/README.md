# Data sources and acquisition

Raw/large datasets are retrieved independently and deliberately excluded from Git. Store them under `data/raw/`, and record source URL, download date, SHA-256 and genome annotation version.

| Source | Link | Material | Status |
|---|---|---|---|
| Zebra finch | [GSE153665](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE153665) | GSE153665_RAW.tar, 4 count tables (three HVC, one RA) | Downloaded and inventoried locally; no author cluster labels in archive |
| Zebra finch original labels | [Authors' HVC_RA folder](https://cloud.biohpc.swmed.edu/index.php/s/nLicEtkmjGGmRF8?dir=/HVC_RA) | HVC_RA.qs (merged Seurat v3, about 2.1 GB) | Confirmed available, not yet downloaded or opened |
| Bengalese finch | [GSE150486](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE150486) | GSE150486_metadata.txt.gz and GSE150486_umi_counts.txt.gz | Available; pilot complete |
| Human hippocampus | [GSE268609](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE268609); [Nature paper](https://doi.org/10.1038/s41586-026-10169-4) | Supplementary Table 9 (AD vs HA DE results) and full tested-gene information | Identified; acquisition pending |
| Zebra finch reference | [GCF_048771995.1](https://www.ncbi.nlm.nih.gov/datasets/genome/GCF_048771995.1/) | T2T reference FASTA and matched annotation | Identified; download and identifier reconciliation pending |

## Zebra finch counts

Download the supplementary archive from GEO's series page, or use:

```bash
mkdir -p data/raw
curl -L --fail 'https://ftp.ncbi.nlm.nih.gov/geo/series/GSE153nnn/GSE153665/suppl/GSE153665_RAW.tar' -o data/raw/GSE153665_RAW.tar
tar -tf data/raw/GSE153665_RAW.tar
```

The original study integrated Bengalese and zebra finch cells via Seurat. Use the original metadata fields `species`, `position2`, `cluster_int_sub2`, and `orig.ident` to isolate zebra HVC data and identify the source library plus barcode. Verify counts and cluster names against the deposited resource before proceeding.

## Human data

Obtain Supplementary Table 9 from the publication's supplementary files. Confirm the correct immature-neuron AD vs healthy-ager contrast, gene identifiers, adjusted p-values and eligible tested genes. A list containing only significant genes cannot serve as the full tested gene background. No protected participant data or nonpublic datasets are needed for the initial project.

## Reference

Get the exact T2T reference and matching annotation from NCBI Datasets. Existing count tables were generated with an older reference; remapping symbols/accessions to the T2T annotation does not re-quantify reads.
