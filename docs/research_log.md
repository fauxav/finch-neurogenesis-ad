# Research log

## 2026-12-26 — Project initiation

- Selected a comparative adult neurogenesis question connecting finch genomics and human Alzheimer's-associated changes.
- Downloaded GSE150486 processed counts and metadata; completed a descriptive Bengalese pilot (19,857 genes; 4,110 cells, 244 candidate immature vs 380 comparator HVC glutamatergic cells; 86 exploratory candidates).
- Downloaded GSE153665 count archive. Inspected files: 3 HVC libraries, 1 RA library; no annotated per-cell metadata in the archive.
- Identified the human hippocampal neurogenesis study and Supplementary Table 9. Acquisition attempts did not yield a complete human gene table.

## 2026-12-27 — Primary dataset selection and audit

- Chose zebra finch snRNA-seq as primary because the human dataset also uses snRNA-seq; Bengalese scRNA-seq becomes cross-species validation.
- Audited the zebra count tables: 35,534 nucleus rows total, 29,633 HVC and 5,901 RA, 17,430 gene labels per header. Counts are before our QC and annotation filtering.
- Located the authors' HVC_RA.qs object and README documenting species, position2, cluster_int_sub2 and orig.ident metadata. Data retrieval and annotation extraction remain pending.
- Selected Galaxy as a preferred tool platform where feasible. T2T reference use initially focuses on annotation/orthology; raw-read realignment is optional.
- Initialized private GitHub repository; recorded pilot code, candidate list, audit summaries, sources, methodology and workflow plan.

## 2026-12-27 — Annotated zebra finch dataset loaded

- Galaxy RStudio remained in the starting state; switched to local RStudio Desktop (Apple silicon, 8 GB RAM, R 4.5.0). Galaxy remains an option for later processing.
- Resolved legacy `qs` installation by using compatible `stringfish` 0.18.0 with `qs` 0.27.3. Both `library(qs)` and `library(Seurat)` loaded successfully.
- Opened the authors' smaller glutamatergic subset `HVC_RA_GLUT.qs`; inspected `obj@meta.data` (13,297 rows, seven columns). Filtered metadata with `species == "zf" & position2 == "hvc"`, yielding 11,689 zebra HVC nuclei. Counts below are from the user's RStudio output, not re-estimated clusters.

| Author cluster | Nuclei | Proposed identity |
|---|---:|---|
| HVC_GLUT-1 | 4,672 | RA-projecting |
| HVC_GLUT-2 | 2,472 | Candidate immature neurons |
| HVC_GLUT-3 | 1,340 | Area X-projecting |
| HVC_GLUT-4 | 730 | RA-projecting |
| HVC_GLUT-5 | 219 | Putative Avalanche-projecting |
| Pre-1 | 767 | Neural precursor lineage |
| Pre-2 | 592 | Neural precursor lineage |
| Pre-3 | 468 | Neural precursor lineage |
| Pre-4 | 429 | Neural precursor lineage |
| **Total** | **11,689** | |

Original library totals: `HVC_AV_C_seurat` 5,056; `HVC_CTRL_C_seurat` 2,313; `HVC_X_C_seurat` 4,320. Cluster-by-library counts still pending; the libraries pool individuals, so nuclei are not independent biological replicates.

Primary target: HVC_GLUT-2 (2,472); comparator: HVC_GLUT-1/-3/-4/-5 (6,961); precursor populations (2,256) reserved for secondary work. The identities are inferred from the [original paper](https://doi.org/10.1126/science.abd9704), Figure 2; the proposed neurogenic lineage ends in HVC_GLUT-2, but a mature alternative identity remains possible. A narrower RA-projecting comparator is planned as a sensitivity analysis.

- Human Supplementary Table 9 retrieved and preliminarily inspected. In the AD versus healthy ager immature-neuron contrast, 45 genes are reported, two with q < 0.05 (SCN1A-AS1 and MLIP, both downregulated). The reported table is a filtered list, not the complete tested-gene universe; no enrichment test has been run.

## Next decision gate

Tabulate cluster-by-library counts, inspect expression assays, verify library/barcode matching with GEO counts, and define a reproducible sample-aware finch marker procedure. Obtain full human tested-gene statistics before disease enrichment. Review design limitations with a research mentor.
