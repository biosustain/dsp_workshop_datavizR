#!/usr/bin/env Rscript
# Generate Jupyter (R kernel) student notebooks from the website chapters.
#
# Parallel to make_notebooks.R: same content, same answer-stripping, but the
# output is .ipynb notebooks that run on the R Jupyter kernel (IRkernel) — plots
# render inline and there is no vscode-R interactive-session setup. Modelled on the
# dsp_transcriptomics_27200 course's util/rmd_to_ipynb.py so the two behave the same.
# Both folders come from one source of truth: the chapters in project/.
#
# Run from the repo root:   Rscript make_jupyter_notebooks.R

if (!requireNamespace("jsonlite", quietly = TRUE))
  stop("jsonlite is required (install.packages('jsonlite'))")

chapters_dir <- "project"
out_dir      <- "notebooks_jupyter"
dir.create(out_dir, showWarnings = FALSE)

files <- list.files(chapters_dir, pattern = "^[0-9]{2}_.*\\.Rmd$", full.names = TRUE)
reference_only <- c("10_getting_help.Rmd")
files <- files[!basename(files) %in% reference_only]

empty_obj <- structure(list(), names = character(0))      # serialises to {}

# Inline styles for the callout classes (same palette as the website / the 27200 course),
# so the boxes render in Jupyter, which otherwise shows the bare <div> text.
CLASS_STYLE <- c(
  boxy      = "background:#f0f4f8;border:1px solid #c9d6e3;border-radius:4px;padding:10px 20px;margin:10px 0;",
  note      = "background:#eaf4fd;border-left:5px solid #3498db;border-radius:4px;padding:10px 16px;margin:10px 0;",
  important = "background:#fdf2e9;border-left:5px solid #e67e22;border-radius:4px;padding:10px 16px;margin:10px 0;",
  tip       = "background:#fff3cd;border-left:4px solid #ffc107;border-radius:4px;padding:10px 16px;margin:10px 0;",
  remember  = "background:#d1ecf1;border-left:4px solid #0c5460;border-radius:4px;padding:10px 16px;margin:10px 0;",
  question  = "background:#f2efff;border-left:5px solid #6c5ce7;border-radius:6px;padding:10px 16px;margin:10px 0;"
)
style_for <- function(cls) {
  s <- CLASS_STYLE[[cls]]; if (is.null(s) || is.na(s)) CLASS_STYLE[["boxy"]] else s
}

to_source <- function(v) {
  if (!length(v)) return(list(""))
  s <- paste0(v, "\n"); s[length(s)] <- sub("\n$", "", s[length(s)])
  as.list(s)
}

# Rewrite R-Markdown-only syntax Jupyter can't render: :::class / <div class> callouts
# become inline-styled <div>s with blank lines inside (CommonMark needs them to parse the
# markdown within an HTML block).
convert_md <- function(lines) {
  out <- character(0)
  for (ln in lines) {
    if (grepl("^\\s*<!--.*-->\\s*$", ln)) next
    mdiv <- regmatches(ln, regexec('^\\s*<div\\s+class="([^" ]+)[^"]*"\\s*>\\s*$', ln))[[1]]
    if (length(mdiv) == 2) { out <- c(out, sprintf('<div style="%s">', style_for(mdiv[2])), ""); next }
    if (grepl("^\\s*</div>\\s*$", ln)) { out <- c(out, "", "</div>"); next }
    mf <- regmatches(ln, regexec('^:::+\\s*\\{?\\.?([A-Za-z0-9_-]+)\\}?\\s*$', ln))[[1]]
    if (length(mf) == 2) { out <- c(out, sprintf('<div style="%s">', style_for(mf[2])), ""); next }
    if (grepl("^:::+\\s*$", ln)) { out <- c(out, "", "</div>"); next }
    out <- c(out, sub("\\s+$", "", ln))
  }
  txt <- paste(out, collapse = "\n")
  txt <- gsub("\n{3,}", "\n\n", txt); txt <- gsub("^\n+|\n+$", "", txt)
  strsplit(txt, "\n", fixed = TRUE)[[1]]
}

md_cell   <- function(v) list(cell_type = "markdown", metadata = empty_obj, source = to_source(convert_md(v)))
code_cell <- function(v) list(cell_type = "code", metadata = empty_obj,
                              execution_count = NULL, outputs = list(), source = to_source(v))

# fig.width/fig.height -> options(repr.plot.*) so plots keep the author's size inline.
fig_opts <- function(header) {
  w <- regmatches(header, regexec("fig\\.width\\s*=\\s*([0-9.]+)", header))[[1]]
  h <- regmatches(header, regexec("fig\\.height\\s*=\\s*([0-9.]+)", header))[[1]]
  o <- character(0)
  if (length(w) == 2) o <- c(o, sprintf("options(repr.plot.width = %s)", w[2]))
  if (length(h) == 2) o <- c(o, sprintf("options(repr.plot.height = %s)", h[2]))
  o
}

build_cells <- function(lines) {
  cells <- list(); md <- character(0)
  flush <- function() {
    while (length(md) && !nzchar(trimws(md[1])))          md <<- md[-1]
    while (length(md) && !nzchar(trimws(md[length(md)]))) md <<- md[-length(md)]
    if (length(md)) cells[[length(cells) + 1]] <<- md_cell(md)
    md <<- character(0)
  }
  i <- 1; n <- length(lines)
  while (i <= n) {
    if (grepl("^```\\{r", lines[i])) {
      flush()
      fig <- fig_opts(lines[i]); i <- i + 1; code <- character(0)
      while (i <= n && !grepl("^```\\s*$", lines[i])) { code <- c(code, lines[i]); i <- i + 1 }
      i <- i + 1
      cells[[length(cells) + 1]] <- code_cell(c(fig, code))
    } else { md <- c(md, lines[i]); i <- i + 1 }
  }
  flush(); cells
}

HEADER <- c(
  "> **This notebook is yours.** Edit it, break it, re-run it — changing a cell and seeing what happens is the point. To keep your version, save a copy under a new name (a `git pull` can overwrite this one).",
  ">",
  "> The full explanations and the **answers** to the \U0001F449 Your turn tasks are on the course website.",
  "",
  "**First time here? Four things to expect:**",
  "",
  "- \U0001F310 **Browser:** use **Chrome, Firefox or Edge** — Codespaces is unreliable in Safari.",
  "- \U0001F9EE **Kernel:** when VS Code asks you to *Select Kernel*, choose **Jupyter Kernel… → R** (these run R, not Python).",
  "- ⚠️ **“No text editor active” pop-up:** a harmless warning from the R extension — your code still runs, just close it.",
  "- ▶️ **Running cells:** use **Shift+Enter** or the ▶ button, **not Ctrl+Enter** (the R extension intercepts it). The first cell takes a moment while the R kernel starts."
)

KERNELSPEC <- list(display_name = "R", language = "R", name = "ir")
LANGINFO   <- list(codemirror_mode = "r", file_extension = ".r",
                   mimetype = "text/x-r-source", name = "R", pygments_lexer = "r")

for (f in files) {
  one <- paste(readLines(f, warn = FALSE), collapse = "\n")
  one <- gsub("(?s)<!--.*?-->\\s*", "", one, perl = TRUE)              # drop maintainer notes
  blank <- "```{r}\n# your code here\n\n```"
  one <- gsub("(?s)<details>.*?</details>", blank, one, perl = TRUE)   # strip answers
  lines <- strsplit(one, "\n", fixed = TRUE)[[1]]

  intro <- list(cell_type = "markdown", metadata = empty_obj, source = to_source(HEADER))
  cells <- c(list(intro), build_cells(lines))
  for (i in seq_along(cells)) cells[[i]]$id <- sprintf("cell%03d", i)   # nbformat 4.5 ids

  nb <- list(
    cells = cells,
    metadata = list(kernelspec = KERNELSPEC, language_info = LANGINFO),
    nbformat = 4L, nbformat_minor = 5L
  )
  out <- file.path(out_dir, sub("\\.Rmd$", ".ipynb", basename(f)))
  writeLines(jsonlite::toJSON(nb, auto_unbox = TRUE, pretty = TRUE, null = "null"), out)
  cat("wrote", out, "\n")
}

cat("\nDone. Generated", length(files), "Jupyter notebooks in", out_dir, "/\n")
