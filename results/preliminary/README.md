# Preliminary results

These outputs are checkpoints, not final statistical results.

- `bengalese/audit_summary.json`: counts, cluster sizes and input-file SHA-256 checksums.
- `bengalese/exploratory_candidates.tsv`: 86 candidate labels passing the original descriptive filters. These are not FDR-controlled markers. Run the pilot to regenerate the full 19,857-row `marker_audit.tsv`.
- `zebra_inventory.tsv`: row counts and gene-header sizes obtained from the four gzip members inside GSE153665_RAW.tar. Header has gene labels; each subsequent row represents a nucleus barcode and expression values. Counts precede our quality filtering and are not verified mature/immature cell counts. Barcodes from different libraries must not be conflated.

The [completed zebra annotation audit](zebra_audit/README.md) includes observed summary CSVs, cluster-by-library counts, 100% GEO barcode matching across 11,689 selected nuclei, the corrected library mapping, 14 resolved NKX label discrepancies (17,430 total reconciled labels) and six-nucleus count spot-check (104,580 values, zero mismatches). These summaries are from the user's RStudio session; the audit scripts regenerate full metadata locally. No zebra marker calls have been made.

The [human Table 9 checkpoint](human_table9_checkpoint.csv) is the earlier preliminary summary of reported rows and FDR results, not a full tested-gene background.

Human Supplementary Table 9 has been preliminarily inspected; the immature-neuron AD vs healthy ager contrast reports two q < 0.05 genes, but the full tested-gene universe is not yet available. No orthology results, enrichment statistics, or new T2T alignment results are yet available.
