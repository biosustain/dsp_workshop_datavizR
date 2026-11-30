<!--
Maintainer note: these notebooks are GENERATED from the chapters in project/ by
make_notebooks.R (run `Rscript make_notebooks.R` from the repo root). Don't hand-edit
them — edit the matching project/NN_*.Rmd chapter and regenerate, so the notebooks and
the website never drift.
-->

# Workshop notebooks — work here 👩‍💻

These are the files **you work in** during the workshop — one per chapter. Open one,
run each chunk (click ▶), and fill in the **👉 Your turn** blanks.

The explanations and the **answers** are on the course website.

> 💡 **The first time you run a chunk**, VS Code asks where to run R — pick
> **New R Interactive window**. If it instead asks to install a helper (e.g. `arf`), don't
> bother: open the **same exercises as Jupyter notebooks** in
> [`../notebooks_jupyter/`](../notebooks_jupyter) — they run on the R kernel with plots
> inline and need no setup.

| Notebook | Question |
|---|---|
| `01_get_the_data.Rmd` | What are we working with? |
| `02_first_plot.Rmd` | What does our experiment look like? *(the grammar of graphics)* |
| `03_question_distributions.Rmd` | Can I compare my samples? |
| `04_question_pca.Rmd` | Do biofilm and planktonic separate? |
| `05_question_gene.Rmd` | How does a single gene behave? |
| `06_question_volcano.Rmd` | What changed between biofilm and planktonic? |
| `07_question_heatmap.Rmd` | What's the pattern across the top genes? |
| `08_save_and_combine.Rmd` | How do I save & combine my plots? |
| `09_challenge.Rmd` | Build a publication-ready volcano *(the challenge)* |

Each notebook is **self-contained**: run its **Setup** chunk first and it loads the data
it needs. Start with `01_get_the_data.Rmd`.
