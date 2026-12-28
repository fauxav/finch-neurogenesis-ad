# Run from the extracted bundle root, not from the audit/ subdirectory.
# RStudio: source("scripts/R/audit/run_audit.R"), then select the QS and TAR files.
# Terminal: Rscript scripts/R/audit/run_audit.R path/to/HVC_RA_GLUT.qs path/to/GSE153665_RAW.tar [output_dir]
main <- function() {
    args <- commandArgs(trailingOnly = TRUE)
    if (interactive()) {
        message("Select HVC_RA_GLUT.qs (the smaller glutamatergic object).")
        qs_path <- file.choose()
        message("Select GSE153665_RAW.tar.")
        geo_tar <- file.choose()
        out_dir <- file.path(getwd(), "data", "processed", "zebra_audit")
    } else {
        if (length(args) < 2L || length(args) > 3L) {
            stop("Usage: Rscript scripts/R/audit/run_audit.R <HVC_RA_GLUT.qs> <GSE153665_RAW.tar> [output_dir]")
        }
        qs_path <- args[[1]]
        geo_tar <- args[[2]]
        out_dir <- if (length(args) == 3L) args[[3]] else file.path(getwd(), "data", "processed", "zebra_audit")
    }
    stopifnot(file.exists(qs_path), file.exists(geo_tar))
    if (basename(qs_path) != "HVC_RA_GLUT.qs") {
        stop("Select the smaller author-provided HVC_RA_GLUT.qs file for this checkpoint.")
    }
    if (!requireNamespace("qs", quietly = TRUE) ||
        !requireNamespace("Seurat", quietly = TRUE)) {
        stop("Run scripts/R/audit/00_setup.R in a fresh R session first, or install compatible packages.")
    }
    on.exit({
        if (exists("geo_dir", inherits = FALSE)) unlink(geo_dir, recursive = TRUE)
    }, add = TRUE)
    for (script in c("01_load_annotations.R", "02_reconcile_geo.R",
                     "03_gene_and_count_audit.R", "04_export.R")) {
        message("Running ", script)
        source(file.path("scripts", "R", "audit", script), local = TRUE)
    }
    message("Audit complete. Outputs: ", normalizePath(out_dir))
}
main()
