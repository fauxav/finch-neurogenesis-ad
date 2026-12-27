# Planned annotation export. Not yet tested on the author object.
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 2L) {
  stop("Usage: Rscript scripts/R/export_metadata.R INPUT.qs OUTPUT.tsv")
}
if (!file.exists(args[1])) stop("Input Seurat object not found")
if (!requireNamespace("qs", quietly = TRUE)) stop("Install the R package qs")
if (!requireNamespace("Seurat", quietly = TRUE)) stop("Install a compatible Seurat version")
obj <- qs::qread(args[1])
md <- obj@meta.data
wanted <- c("species", "position2", "cluster_int_sub2", "orig.ident")
missing <- setdiff(wanted, names(md))
if (length(missing)) stop("Missing metadata fields: ", paste(missing, collapse = ", "))
stopifnot(!is.null(rownames(md)), !anyDuplicated(rownames(md)))
print(with(md, table(species, position2, cluster_int_sub2, useNA = "ifany")))
print(with(md, table(species, orig.ident, useNA = "ifany")))
out <- data.frame(cell_id = rownames(md), md, check.names = FALSE)
dir.create(dirname(args[2]), recursive = TRUE, showWarnings = FALSE)
write.table(out, args[2], sep = "\t", quote = FALSE, row.names = FALSE, na = "NA")
