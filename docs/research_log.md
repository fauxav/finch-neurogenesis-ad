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

## 2026-12-27 — Zebra annotation and RNA provenance audit completed

- Confirmed all nine published HVC clusters represented in all three libraries. Full counts are recorded in [cluster_by_library.csv](../results/preliminary/zebra_audit/cluster_by_library.csv). HVC_GLUT-4 was particularly sparse in HVC_X (23 nuclei); comparator composition warrants sensitivity analysis.
- Inspected RNA, SCT, and integrated assays. Integrated was default; selected the original RNA count layer (19,857 features × 13,297 profiles). Every filtered zebra HVC nucleus had an RNA count column.
- Streamed the three compressed GEO HVC tables in small chunks rather than loading dense matrices. Discovered the tables were space-delimited (not tab-delimited), with quoted row identifiers handled during parsing. All raw barcodes were 16 A/C/G/T bases with zero duplicates within each library.
- Compared library-specific barcode overlaps, not numeric suffixes. The initial hypothetical suffix-based mapping was wrong. Corrected mapping:

| Author library | Seurat suffix | GEO library | Matches | Original GEO rows |
|---|---|---|---:|---:|
| HVC_AV_C_seurat | _2 | HVC_1 (GSM4649016) | 5,056 | 10,554 |
| HVC_CTRL_C_seurat | _1 | HVC_3 (GSM4649018) | 2,313 | 9,612 |
| HVC_X_C_seurat | _3 | HVC_2 (GSM4649017) | 4,320 | 9,467 |

All 11,689 filtered nuclei matched their empirically verified library. Small off-diagonal barcode overlaps reflect barcode reuse across separate libraries; use the library and barcode together. The precise attrition by individual filtering stage has not been reconstructed.

- Identical GEO headers across three HVC tables: 17,430 unique labels. 17,416 matched exactly; the remaining 14 NKX labels differed solely by periods vs hyphens. Mapped all labels one-to-one to the Seurat names with no duplicates. The 2,427 additional author-object features had zero nonzero counts in the selected zebra HVC nuclei.
- Compared raw GEO and RNA assay counts for the first HVC_GLUT-2 and HVC_GLUT-1 nucleus in each library (six nuclei × 17,430 genes = 104,580 expression values): **zero mismatches**. This is a deterministic sample-based spot-check, not full matrix equality. Independently confirmed the sampled raw barcode positions and row widths in the available GEO TAR during preparation of the research notebook; no separate author-QS rerun was performed.
- Wrote a dated checkpoint bundle with R scripts, compact observed-results summaries and a reproducible export procedure. Full per-nucleus metadata and expression datasets remain local; no raw datasets are committed.
- Discussed scientific significance: a conserved maturation program disproportionately dysregulated in AD could prioritize hypotheses, but overlap is neither a causal mechanism nor direct equivalence of HVC and hippocampal cells. A null finding is scientifically informative.

## Next decision gate

Acquire the complete human immature-neuron AD vs healthy ager tested-gene universe and signed differential expression statistics. The filtered Table 9 result alone cannot provide this. Evaluate feasibility of directional ranked enrichment versus threshold-based ORA; freeze marker, orthology, and statistical criteria before overlap testing. Estimate zebra markers with library-aware/pseudobulk approaches (only three pooled libraries), check cross-library consistency, and add healthy-human immature vs mature and mature-neuron AD controls if feasible. No zebra markers, orthology, enrichment, or T2T realignment have been performed.
