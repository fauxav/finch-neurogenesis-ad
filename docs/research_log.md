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

## Next decision gate

Acquire and inspect the author-annotated zebra object and human supplementary results. Confirm candidate immature cluster representation and comparator counts by HVC library; establish a defensible gene universe before any disease-enrichment test. Review design limitations with a research mentor.
