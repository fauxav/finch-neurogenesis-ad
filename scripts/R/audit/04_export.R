# Save independent metadata, maps, QC reports, and environment provenance.
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
verified_metadata <- data.frame(
    nucleus_id = rownames(zf_hvc),
    geo_barcode = sub("_[123]$", "", rownames(zf_hvc)),
    geo_library = unname(library_map[as.character(zf_hvc$orig.ident)]),
    zf_hvc, row.names = NULL
)
write.csv(verified_metadata, file.path(out_dir, "zebra_hvc_metadata.csv"), row.names = FALSE)
write.csv(data.frame(geo_gene = names(gene_map), seurat_gene = unname(gene_map)),
          file.path(out_dir, "gene_id_mapping.csv"), row.names = FALSE)
write.csv(match_counts, file.path(out_dir, "barcode_match_counts.csv"))
write.csv(match_percent, file.path(out_dir, "barcode_match_percent.csv"))
write.csv(count_audit, file.path(out_dir, "expression_count_audit.csv"), row.names = FALSE)
write.csv(cluster_counts, file.path(out_dir, "cluster_by_library.csv"))
write.csv(data.frame(seurat_library = names(library_map),
                     geo_library = unname(library_map)),
          file.path(out_dir, "library_map.csv"), row.names = FALSE)
write.csv(data.frame(gene = extra_genes),
          file.path(out_dir, "extra_seurat_features.csv"), row.names = FALSE)
write.csv(data.frame(geo_library = names(geo_barcodes),
                     original_nuclei = lengths(geo_barcodes)),
          file.path(out_dir, "geo_library_inventory.csv"), row.names = FALSE)
capture.output(sessionInfo(), file = file.path(out_dir, "R_session_info.txt"))
write.csv(data.frame(file = basename(c(qs_path, geo_tar)),
                     bytes = file.info(c(qs_path, geo_tar))$size),
          file.path(out_dir, "input_files.csv"), row.names = FALSE)
writeLines(c(
    paste("Audited:", Sys.Date()),
    paste("Metadata rows:", nrow(md)),
    paste("Zebra HVC nuclei:", nrow(zf_hvc)),
    paste("Matched original gene labels:", length(gene_map)),
    paste("Additional Seurat features:", length(extra_genes)),
    paste("Additional nonzero features:", extra_nonzero),
    paste("Spot-checked expression values:", sum(count_audit$genes_compared)),
    paste("Observed mismatches:", sum(count_audit$mismatches)),
    "Six-nucleus spot-check only; not a full matrix equality test. No marker analysis."
), file.path(out_dir, "audit_summary.txt"))
print(list.files(out_dir))
