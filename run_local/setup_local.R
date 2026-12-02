# ─────────────────────────────────────────────────────────────────────────────
# Run the workshop on YOUR OWN computer (not the Codespace)
#
# HOW TO USE:
#   1. Edit the ONE line marked 👇 below so it points to the "data" folder
#      on your computer (the folder that holds the three .tsv files).
#   2. In R / RStudio, run this whole file once:  source("run_local/setup_local.R")
#   3. That loads `counts`, `meta` and `de`. Now work through the notebook
#      chunks as usual — but SKIP each chapter's own "Setup" data-loading lines
#      (the ones that use `here(...)`), because this script already did that part.
# ─────────────────────────────────────────────────────────────────────────────

# 👇 PASTE YOUR PATH HERE (between the quotes), then save the file.
#    It must point to the folder that contains:
#      gene_counts.tsv, metadata.tsv, DE_biofilm_vs_planktonic_24h.tsv
data_dir <- ""      # 👈 EDIT THIS — e.g. "C:/Users/you/Downloads/dsp_workshop_datavizR/project/data"

# ── Examples (copy the shape, use YOUR real path) ────────────────────────────
#   Windows : data_dir <- "C:/Users/juliana/Downloads/dsp_workshop_datavizR/project/data"
#             (use forward slashes "/", or double backslashes "\\" — never single "\")
#   macOS   : data_dir <- "/Users/juliana/Downloads/dsp_workshop_datavizR/project/data"
#   Linux   : data_dir <- "/home/juliana/dsp_workshop_datavizR/project/data"
# ─────────────────────────────────────────────────────────────────────────────


# ── You don't need to change anything below this line ────────────────────────
library(readr)

if (!nzchar(data_dir)) {
  stop("Please set `data_dir` at the top of run_local/setup_local.R to the folder ",
       "that holds the .tsv files, then run this file again.")
}
if (!dir.exists(data_dir)) {
  stop("That folder does not exist:\n  ", data_dir,
       "\nCheck the path (and on Windows use forward slashes '/').")
}

counts <- read_tsv(file.path(data_dir, "gene_counts.tsv"),                  show_col_types = FALSE)
meta   <- read_tsv(file.path(data_dir, "metadata.tsv"),                     show_col_types = FALSE)
de     <- read_tsv(file.path(data_dir, "DE_biofilm_vs_planktonic_24h.tsv"), show_col_types = FALSE)

message("✅ Loaded: counts (", nrow(counts), " genes), meta (", nrow(meta),
        " samples), de (", nrow(de), " genes). You're ready — start plotting!")
