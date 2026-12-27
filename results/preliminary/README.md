# Preliminary results

These outputs are checkpoints, not final statistical results.

- `bengalese/audit_summary.json`: counts, cluster sizes and input-file SHA-256 checksums.
- `bengalese/exploratory_candidates.tsv`: 86 candidate labels passing the original descriptive filters. These are not FDR-controlled markers. Run the pilot to regenerate the full 19,857-row `marker_audit.tsv`.
- `zebra_inventory.tsv`: row counts and gene-header sizes obtained from the four gzip members inside GSE153665_RAW.tar. Header has gene labels; each subsequent row represents a nucleus barcode and expression values. Counts precede our quality filtering and are not verified mature/immature cell counts. Barcodes from different libraries must not be conflated.

No human DEGs, orthology results, enrichment statistics, or new T2T alignment results are yet available.
