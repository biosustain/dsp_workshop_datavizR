#!/usr/bin/env Rscript
# Generate Jupyter (R kernel) student notebooks from the website chapters.
#
# Parallel to make_notebooks.R: same content, same answer-stripping, but the
# output is .ipynb notebooks that run on the R Jupyter kernel (IRkernel) — plots
# render inline and there is no vscode-R interactive-session setup. Students who
# prefer Jupyter open these; everyone else uses the .Rmd ones in notebooks/.
# Both folders come from the one source of truth: the chapters in project/.
#
# Run from the repo root:   Rscript make_jupyter_notebooks.R

if (!requireNamespace("jsonlite", quietly = TRUE))
  stop("jsonlite is required (install.packages('jsonlite'))")

chapters_dir <- "project"
out_dir      <- "notebooks_jupyter"
dir.create(out_dir, showWarnings = FALSE)

files <- list.files(chapters_dir, pattern = "^[0-9]{2}_.*\\.Rmd$", full.names = TRUE)
reference_only <- c("10_getting_help.Rmd")                 # no "Your turn" -> no notebook
files <- files[!basename(files) %in% reference_only]

empty_obj <- structure(list(), names = character(0))      # serialises to {}

to_source <- function(v) {
  if (!length(v)) return(list(""))
  s <- paste0(v, "\n")
  s[length(s)] <- sub("\n$", "", s[length(s)])            # last line: no trailing newline
  as.list(s)
}
md_cell   <- function(v) list(cell_type = "markdown", metadata = empty_obj, source = to_source(v))
code_cell <- function(v) list(cell_type = "code", metadata = empty_obj,
                              execution_count = NULL, outputs = list(), source = to_source(v))

build_cells <- function(lines) {
  cells <- list(); md <- character(0)
  flush <- function() {
    while (length(md) && !nzchar(trimws(md[1])))              md <<- md[-1]
    while (length(md) && !nzchar(trimws(md[length(md)])))     md <<- md[-length(md)]
    if (length(md)) cells[[length(cells) + 1]] <<- md_cell(md)
    md <<- character(0)
  }
  i <- 1; n <- length(lines)
  while (i <= n) {
    if (grepl("^```\\{r", lines[i])) {                       # an R code chunk -> code cell
      flush()
      i <- i + 1; code <- character(0)
      while (i <= n && !grepl("^```\\s*$", lines[i])) { code <- c(code, lines[i]); i <- i + 1 }
      i <- i + 1                                             # skip the closing ```
      cells[[length(cells) + 1]] <- code_cell(code)
    } else {                                                 # prose (incl. non-r fences) -> markdown
      md <- c(md, lines[i]); i <- i + 1
    }
  }
  flush()
  cells
}

for (f in files) {
  one <- paste(readLines(f, warn = FALSE), collapse = "\n")
  one <- gsub("(?s)<!--.*?-->\\s*", "", one, perl = TRUE)              # drop maintainer notes
  blank <- "```{r}\n# your code here\n\n```"
  one <- gsub("(?s)<details>.*?</details>", blank, one, perl = TRUE)   # strip answers

  lines <- strsplit(one, "\n", fixed = TRUE)[[1]]

  intro <- md_cell(c(
    "> **Run each cell with ▶ (or Shift+Enter).** If VS Code asks for a kernel, pick **R**.",
    ">",
    "> The full explanations and the **answers** to the \U0001F449 Your turn tasks are on the course website."
  ))

  cells <- c(list(intro), build_cells(lines))
  for (i in seq_along(cells)) cells[[i]]$id <- sprintf("cell%03d", i)   # nbformat 4.5 needs ids

  nb <- list(
    cells = cells,
    metadata = list(
      kernelspec    = list(name = "ir", display_name = "R", language = "R"),
      language_info = list(name = "R")
    ),
    nbformat = 4L, nbformat_minor = 5L
  )

  out <- file.path(out_dir, sub("\\.Rmd$", ".ipynb", basename(f)))
  writeLines(jsonlite::toJSON(nb, auto_unbox = TRUE, pretty = TRUE, null = "null"), out)
  cat("wrote", out, "\n")
}

cat("\nDone. Generated", length(files), "Jupyter notebooks in", out_dir, "/\n")
