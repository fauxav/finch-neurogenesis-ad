# Proposed methodology (draft)

## Primary question

Are adult zebra finch candidate immature neuron-associated markers overrepresented among genes differentially expressed in human immature hippocampal neurons in AD compared with healthy agers?

## Avian gene-set definition

- Recovered the published integrated Seurat metadata and selected zebra finch HVC only. [Annotation and count audit](../results/preliminary/zebra_audit/README.md) completed on 2026-12-27: all 11,689 nuclei and 17,430 GEO gene labels reconciled; a six-nucleus spot-check found zero mismatches. Use raw RNA counts, not the integrated assay. This is label/count provenance, not orthology or formal marker validation.
- Primary contrast: candidate immature glutamatergic population HVC_Glut-2 vs other HVC glutamatergic neurons; validate cluster identity and sample counts before use. Consider HVC_Glut-1/-4 mature projection groups as a narrower reference in sensitivity analysis.
- Keep counts and the empirically verified sample membership. Three HVC libraries were made from pooled individuals; individual nuclei are not independent biological replicates. Prefer paired library-level pseudobulk counts (target and reference in each library) when feasible and report limited inference, effect sizes and cross-library consistency. A library covariate in a nucleus-level model alone does not resolve pseudoreplication. The HVC_GLUT-4 representation differs across libraries; use a narrower RA-projecting reference as a sensitivity analysis and treat precursors separately.
- Use Bengalese finch as cross-species corroboration, not independent evidence of the age or birth date of individual cells. Technical differences (scRNA-seq vs snRNA-seq) and integrated labeling can affect apparent conservation.
- Do not use AD results to select finch markers; freeze marker criteria first.

## Existing pilot (Bengalese only)

Using published labels in GSE150486, compare 244 HVC_Glut-2 cells with 380 cells from HVC_Glut-1, -3, -4, and -5. Compute mean counts per 10,000 from library totals and fraction detected. Exploratory filter: target detection >= 25%, detection difference >= 10 percentage points, descriptive log2 mean ratio >= 0.5 (pseudocount 0.1). 86 labels pass. This is not an FDR-controlled test or definitive marker list. Separate from the future zebra analysis.

## Human DEG contrast and orthology

- Confirm the published AD vs healthy ager contrast specifically in immature hippocampal neurons, obtain full tested-gene background, signed test statistics, effect sizes and adjusted p-values. Preliminary Table 9 includes 45 reported rows and only 2 genes at q < 0.05 (both downregulated). It is a filtered report, not complete tested-gene data; ORA may be severely underpowered even with the correct universe.
- Map bird stable gene IDs (reconcile older annotation with T2T annotation if applicable) to a documented one-to-one human orthology release. Do not infer orthology from a shared symbol alone. Track ambiguous and unmapped loci, versions and deduplication.
- Define an eligible gene universe as unique human orthologs adequately detected/tested in both relevant datasets. If no full human tested set is recoverable, do not calculate a misleading enrichment p-value.

## Statistical analysis plan (not yet frozen)

- If full signed human test statistics become available, consider directional ranked gene-set enrichment as the primary approach because the significant immature-neuron DEG list is small. Rank the complete eligible set; do not rank a filtered supplement. Predefine how signed statistics and avian marker directions will be used and interpret the different biological contrasts separately.
- If a valid tested-gene universe is available, threshold-based ORA can assess overrepresentation via a one-sided Fisher exact test: avian marker vs non-marker crossed with human AD DEG vs non-DEG, using a predeclared FDR cutoff. Report observed/expected overlap, odds ratio, confidence interval, p-value, query and background sizes, matched/unmatched genes; state limitations of the scarce significant genes. Do not compute an ORA or GSEA from the filtered list alone.
- Secondary checks: separate up/down directions; test sensitivity to expression/detection bias, orthology coverage, alternative reference populations, marker definition and universe; benchmark against established GO neurogenesis sets and healthy human immature vs mature neurons; compare disease contrast in mature/non-neurogenic human populations if feasible and use expression/detection-matched null sets. Bengalese replication remains secondary. Adjust for multiplicity across secondary analyses. A null result is valid.

No enrichment test has been run. The original question remains intact, and the final primary analysis must be specified before examining overlap results.

## Interpretation

The HVC and human hippocampus are different anatomical systems. An overlap could reflect a broad neuronal maturation program, not a direct equivalence of cell types or an AD mechanism. Cell identity is inferred from transcriptomic clustering. Results cannot establish causation or clinical utility. Reanalysis against T2T is optional and requires raw sequencing reads, not just updated annotations.
