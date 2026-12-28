# Run only if necessary, in a fresh R session. Not called by run_audit.R.
# Original successful Mac: Apple silicon, R 4.5.0, 8 GB.
# qs 0.27.3 requires an older stringfish; the current 0.19.x API is incompatible.
repo <- "https://cloud.r-project.org"
if (!requireNamespace("remotes", quietly = TRUE)) {
    install.packages("remotes", repos = repo)
}
if (!requireNamespace("Seurat", quietly = TRUE)) {
    install.packages("Seurat", repos = repo)
}
if (!requireNamespace("RcppParallel", quietly = TRUE)) {
    if (Sys.info()[["sysname"]] == "Darwin") {
        install.packages("RcppParallel", repos = repo, type = "binary")
    } else {
        install.packages("RcppParallel", repos = repo)
    }
}
for (p in c("Rcpp", "RApiSerialize", "BH")) {
    if (!requireNamespace(p, quietly = TRUE)) install.packages(p, repos = repo)
}
# Do not downgrade a loaded package; restart R first.
if ("stringfish" %in% loadedNamespaces()) {
    stop("stringfish is loaded. Restart R and run the setup again.")
}
if ("qs" %in% loadedNamespaces()) {
    stop("qs is loaded. Restart R before making package changes.")
}
if (!nzchar(system.file(package = "stringfish")) ||
    as.character(packageVersion("stringfish")) != "0.18.0") {
    remotes::install_version("stringfish", version = "0.18.0",
                            repos = repo, upgrade = "never", dependencies = FALSE)
}
if (!nzchar(system.file(package = "qs")) ||
    as.character(packageVersion("qs")) != "0.27.3") {
    remotes::install_version("qs", version = "0.27.3",
                            repos = repo, upgrade = "never", dependencies = FALSE)
}
library(qs)
library(Seurat)
print(packageVersion("qs"))
print(packageVersion("stringfish"))
print(packageVersion("Seurat"))
# If RcppParallel must compile from source, install CMake first (>=3.5).
# On Homebrew macOS: brew install cmake (Terminal, not the R console).
# If setup works already, do not rerun it or change your working library.
