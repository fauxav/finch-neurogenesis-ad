# Proposed methodology (draft)

## Primary question

Are adult zebra finch candidate immature neuron-associated markers overrepresented among genes differentially expressed in human immature hippocampal neurons in AD compared with healthy agers?

## Avian gene-set definition

- Recover the published integrated Seurat metadata; choose zebra finch HVC only.
- Primary contrast: candidate immature glutamatergic population HVC_Glut-2 vs other HVC glutamatergic neurons; validate cluster identity and sample counts before use. Consider HVC_Glut-1/-4 mature projection groups as a narrower reference in sensitivity analysis.
- Keep counts and sample membership. Three HVC libraries were made from pooled individuals; individual nuclei are not independent biological replicates. Prefer sample/library-aware marker estimation when feasible; with few pooled libraries, report limited inference or descriptive effect sizes and cross-library consistency.
- Use Bengalese finch as cross-species corroboration, not independent evidence of the age or birth date of individual cells. Technical differences (scRNA-seq vs snRNA-seq) and integrated labeling can affect apparent conservation.
- Do not use AD results to select finch markers; freeze marker criteria first.

## Existing pilot (Bengalese only)

Using published labels in GSE150486, compare 244 HVC_Glut-2 cells with 380 cells from HVC_Glut-1, -3, -4, and -5. Compute mean counts per 10,000 from library totals and fraction detected. Exploratory filter: target detection >= 25%, detection difference >= 10 percentage points, descriptive log2 mean ratio >= 0.5 (pseudocount 0.1). 86 labels pass. This is not an FDR-controlled test or definitive marker list. Separate from the future zebra analysis.

## Human DEG contrast and orthology

- Confirm the published AD vs healthy ager contrast specifically in immature hippocampal neurons, obtain full tested-gene background, effect sizes and adjusted p-values.
- Map bird stable gene IDs (reconcile older annotation with T2T annotation if applicable) to a documented one-to-one human orthology release. Do not infer orthology from a shared symbol alone. Track ambiguous and unmapped loci, versions and deduplication.
- Define an eligible gene universe as unique human orthologs adequately detected/tested in both relevant datasets. If no full human tested set is recoverable, do not calculate a misleading enrichment p-value.

## Primary statistical test

Construct a 2x2 table within that universe: avian marker vs non-marker crossed with human AD DEG vs non-DEG, using a predefined FDR threshold (e.g. 0.05 if compatible with the source). Use a one-sided Fisher exact test for overrepresentation. Report observed and expected overlap, odds ratio, confidence interval, p-value, mapped/unmapped totals and all list/background sizes. A non-significant result is valid.

Secondary analyses: test up- and down-regulated DEGs separately; compare alternative reference populations/marker definitions; test specificity against mature-neuron control sets; control multiplicity for secondary comparisons. Consider ranked enrichment if full signed statistics are available. Assess sensitivity to expression/detection bias, orthology coverage and choice of universe.

## Interpretation

The HVC and human hippocampus are different anatomical systems. An overlap could reflect a broad neuronal maturation program, not a direct equivalence of cell types or an AD mechanism. Cell identity is inferred from transcriptomic clustering. Results cannot establish causation or clinical utility. Reanalysis against T2T is optional and requires raw sequencing reads, not just updated annotations.
