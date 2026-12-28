# Galaxy workflow plan

Use [Galaxy US](https://usegalaxy.org/) where the required tools and resources are available. Galaxy is preferred for trackable processing and Scanpy analysis; custom scripts remain appropriate for Seurat metadata extraction and specific statistical steps.

## Proposed analysis from processed counts (first priority)

1. Import processed GEO counts (convert the dense barcode-by-gene text tables to a supported sparse format/AnnData if necessary), along with verified per-cell author metadata.
2. Ensure nucleus IDs are qualified by original library and matrix orientation is correct. Confirm gene names and count totals; preserve raw counts.
3. Use Galaxy Scanpy/AnnData tools for filtering, basic QC and visualization. Record tool versions and parameter choices. Preserve original published labels and distinguish exploratory re-clustering from the replication.
4. Subset zebra HVC and the candidate immature-vs-other-glutamatergic labels; produce sample-aware marker summaries. Use R/Python for pseudobulk or descriptive analyses if a Galaxy tool is unsuitable.
5. Export the Galaxy history/workflow and relevant summary tables. Commit exported workflow files only after running and validating them.

## Optional extension: T2T realignment

Use the original 10x FASTQs and exact T2T FASTA/GTF with STARsolo (or a suitable equivalent). Verify chemistry, barcode/UMI positions, whitelist, read pairing, intronic counting settings and storage/compute quotas before submitting. Compare mapping/count changes against the original reference with a matched pipeline; do not assume every newly annotated gene is expressed.

## Training references

- [Galaxy single-cell tutorials](https://training.galaxyproject.org/training-material/topics/single-cell/)
- [Scanpy Python notebook on Galaxy](https://training.galaxyproject.org/training-material/topics/single-cell/tutorials/scrna-case-jupyter_basic-pipeline/tutorial.html)
- [10x preprocessing with STARsolo](https://training.galaxyproject.org/training-material/topics/single-cell/tutorials/scrna-preprocessing-tenx/tutorial.html)

**Status (2026-12-27):** GEO archive and the author QS object were uploaded to the user's Galaxy history; the interactive RStudio job stayed in the starting state, so the annotation and count-provenance audit was run locally in RStudio. No validated Galaxy analysis workflow has been run or exported. The [R audit](../../scripts/R/README.md) provides verified metadata export; this Galaxy plan remains optional for subsequent processing.
