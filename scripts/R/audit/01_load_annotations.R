# Inputs set by run_audit.R: qs_path, geo_tar, out_dir.
library(qs)
library(Seurat)
obj <- qs::qread(qs_path, nthreads = 1)
md <- obj@meta.data
required <- c("nCount_RNA", "nFeature_RNA", "percent.mito", "species",
              "position2", "cluster_int_sub2", "orig.ident")
stopifnot(all(required %in% names(md)))
zf_hvc <- subset(md, species == "zf" & position2 == "hvc")
stopifnot(nrow(zf_hvc) > 0, !anyDuplicated(rownames(zf_hvc)))
print(dim(md))
print(dim(zf_hvc))
print(table(zf_hvc$cluster_int_sub2))
print(table(zf_hvc$orig.ident))
cluster_counts <- table(zf_hvc$cluster_int_sub2, zf_hvc$orig.ident)
print(cluster_counts)
print(round(prop.table(cluster_counts, margin = 2) * 100, 2))
print(Assays(obj))
print(DefaultAssay(obj))
# Do not use the default integrated assay for counts.
rna_counts <- GetAssayData(obj, assay = "RNA", layer = "counts")
stopifnot(nrow(rna_counts) > 0, ncol(rna_counts) > 0,
          !anyDuplicated(rownames(rna_counts)),
          all(rownames(zf_hvc) %in% colnames(rna_counts)))
print(dim(rna_counts))
print(head(rownames(rna_counts)))
print(lapply(split(rownames(zf_hvc), zf_hvc$orig.ident, drop = TRUE), head, 3))
suffix <- sub("^.*_", "", rownames(zf_hvc))
print(table(zf_hvc$orig.ident, suffix))
stopifnot(all(grepl("^[ACGT]{16}_[123]$", rownames(zf_hvc))))
