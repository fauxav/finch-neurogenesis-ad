# Reconcile original GEO labels and Seurat names, without altering either.
original_genes <- geo_genes$HVC_1
gene_map <- setNames(original_genes, original_genes)
missing_genes <- setdiff(original_genes, rownames(rna_counts))
converted_names <- gsub(".", "-", missing_genes, fixed = TRUE)
# Only the observed NKX period-to-hyphen discrepancy is authorized here.
if (length(missing_genes) && !all(grepl("^NKX[1236]\\.[0-9]+$", missing_genes))) {
    stop("Unexpected unmatched labels: inspect before mapping.")
}
print(data.frame(original = missing_genes, converted = converted_names,
                 found = converted_names %in% rownames(rna_counts)))
gene_map[missing_genes] <- converted_names
stopifnot(all(gene_map %in% rownames(rna_counts)), !anyDuplicated(gene_map))
extra_genes <- setdiff(rownames(rna_counts), unname(gene_map))
extra_nonzero <- sum(Matrix::rowSums(
    rna_counts[extra_genes, rownames(zf_hvc), drop = FALSE]) > 0)
cat("Additional Seurat features:", length(extra_genes),
    "; with nonzero zebra HVC counts:", extra_nonzero, "\n")
if (extra_nonzero != 0L) stop("Unexpected additional expressed features: investigate.")

read_geo_cells <- function(path, barcodes, genes) {
    con <- gzfile(path, "rt")
    on.exit(close(con))
    readLines(con, n = 1)
    result <- setNames(vector("list", length(barcodes)), barcodes)
    repeat {
        lines <- readLines(con, n = 200)
        if (!length(lines)) break
        line_ids <- barcode_prefix(lines)
        hits <- which(line_ids %in% barcodes)
        for (j in hits) {
            fields <- strsplit(trimws(lines[j]), "[[:space:]]+")[[1]]
            id <- gsub('"', "", fields[1], fixed = TRUE)
            stopifnot(length(fields) == length(genes) + 1L,
                      id %in% barcodes)
            values <- as.numeric(fields[-1])
            stopifnot(!anyNA(values))
            result[[id]] <- setNames(values, genes)
        }
        if (all(lengths(result) == length(genes))) break
    }
    stopifnot(all(lengths(result) == length(genes)))
    result
}
count_audit <- data.frame()
# Deterministic sample: first target and first GLUT-1 in each library,
# preserving author metadata ordering (same selection as the session).
for (lib in names(library_map)) {
    ids <- unlist(lapply(c("HVC_GLUT-2", "HVC_GLUT-1"), function(cl) {
        head(rownames(zf_hvc)[zf_hvc$orig.ident == lib &
                              zf_hvc$cluster_int_sub2 == cl], 1)
    }))
    stopifnot(length(ids) == 2, !anyNA(ids))
    barcodes <- sub("_[123]$", "", ids)
    geo_lib <- library_map[[lib]]
    raw <- read_geo_cells(geo_paths[[geo_lib]], barcodes, geo_genes[[geo_lib]])
    for (i in seq_along(ids)) {
        mismatches <- sum(raw[[barcodes[i]]][names(gene_map)] !=
            as.numeric(rna_counts[unname(gene_map), ids[i]]))
        count_audit <- rbind(count_audit, data.frame(
            library = lib, nucleus = ids[i], genes_compared = length(gene_map),
            mismatches = mismatches))
    }
}
print(count_audit)
if (anyNA(count_audit$mismatches) || any(count_audit$mismatches != 0L)) {
    stop("Spot-check found differences. Investigate before downstream analysis.")
}
cat("Expression values spot-checked:", sum(count_audit$genes_compared), "\n")
