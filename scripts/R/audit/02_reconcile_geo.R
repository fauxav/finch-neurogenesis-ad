# Stream compressed GEO tables in chunks; never load a dense count matrix.
members <- utils::untar(geo_tar, list = TRUE)
hvc_files <- grep("GSM[0-9]+_HVC_[123]_counttable\\.txt\\.gz$", members, value = TRUE)
stopifnot(length(hvc_files) == 3)
geo_dir <- tempfile("zebra_geo_")
dir.create(geo_dir)
status <- utils::untar(geo_tar, files = hvc_files, exdir = geo_dir)
stopifnot(status == 0L)
geo_paths <- file.path(geo_dir, hvc_files)
names(geo_paths) <- sub(".*_(HVC_[123])_counttable.*", "\\1", hvc_files)
geo_paths <- geo_paths[c("HVC_1", "HVC_2", "HVC_3")]
stopifnot(all(file.exists(geo_paths)))
print(geo_paths)

# The count tables are space-delimited and row IDs may be quoted.
# Look only at each row's prefix; no expression values are stored here.
barcode_prefix <- function(lines) {
    substr(sub('^"', "", trimws(substr(lines, 1, 25))), 1, 16)
}

read_geo_index <- function(path) {
    con <- gzfile(path, "rt")
    on.exit(close(con))
    header <- readLines(con, n = 1)
    genes <- gsub('"', "", strsplit(trimws(header), "[[:space:]]+")[[1]],
                  fixed = TRUE)
    ids <- character()
    repeat {
        lines <- readLines(con, n = 200)
        if (!length(lines)) break
        ids <- c(ids, barcode_prefix(lines))
    }
    stopifnot(all(grepl("^[ACGT]{16}$", ids)), !anyDuplicated(ids),
              !anyDuplicated(genes))
    list(barcodes = ids, genes = genes)
}

geo_index <- lapply(geo_paths, read_geo_index)
geo_barcodes <- lapply(geo_index, "[[", "barcodes")
geo_genes <- lapply(geo_index, "[[", "genes")
print(lengths(geo_barcodes))
print(lengths(geo_genes))
stopifnot(identical(geo_genes$HVC_1, geo_genes$HVC_2),
          identical(geo_genes$HVC_1, geo_genes$HVC_3))

annotated_barcodes <- split(
    sub("_[123]$", "", rownames(zf_hvc)),
    as.character(zf_hvc$orig.ident)
)
stopifnot(all(vapply(annotated_barcodes, function(x) !anyDuplicated(x),
                     logical(1))))
match_counts <- sapply(geo_barcodes, function(raw) {
    sapply(annotated_barcodes, function(annotated) sum(annotated %in% raw))
})
match_percent <- round(sweep(match_counts, 1, lengths(annotated_barcodes), "/") * 100, 2)
print(match_counts)
print(match_percent)

# Infer mapping from uniquely complete overlap, not from barcode suffix.
library_map <- setNames(vapply(seq_len(nrow(match_counts)), function(i) {
    hits <- colnames(match_counts)[match_counts[i, ] == lengths(annotated_barcodes)[i]]
    if (length(hits) != 1L) stop("Library mapping is missing or ambiguous.")
    hits
}, character(1)), rownames(match_counts))
stopifnot(!anyDuplicated(unname(library_map)))
print(library_map)
