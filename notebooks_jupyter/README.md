<!--
Maintainer note: these .ipynb notebooks are GENERATED from the chapters in project/ by
make_jupyter_notebooks.R (run `Rscript make_jupyter_notebooks.R` from the repo root). They
are the Jupyter/R-kernel twin of the .Rmd files in notebooks/. Don't hand-edit them — edit
the matching project/NN_*.Rmd chapter and regenerate both, so nothing drifts.
-->

# Workshop notebooks — Jupyter (R kernel) version 📓

These are the **same exercises** as in [`../notebooks/`](../notebooks), but as **Jupyter
notebooks** that run on the **R kernel**. Use these if you'd rather run cells the Jupyter
way — **your plots appear right under each cell**, and there's nothing to set up.

## How to use them

1. Open a notebook here (start with `01_get_the_data.ipynb`).
2. If VS Code asks you to **"Select Kernel"**, choose **R** (the `ir` kernel) — it's already
   installed in this Codespace.
3. Run each cell with **▶** (or press **Shift + Enter**). Output and plots show inline.
4. Fill in the **👉 Your turn** cells yourself. The explanations and the **answers** are on
   the course website.

<!-- The .ipynb path avoids the vscode-R "Run Chunk" setup (it never asks to install a
     helper like `arf`), so it's the smoothest option if the .Rmd notebooks prompt you. -->

| Notebook | Question |
|---|---|
| `01_get_the_data.ipynb` | What are we working with? |
| `02_first_plot.ipynb` | What does our experiment look like? *(the grammar of graphics)* |
| `03_question_distributions.ipynb` | Can I compare my samples? |
| `04_question_pca.ipynb` | Do biofilm and planktonic separate? |
| `05_question_gene.ipynb` | How does a single gene behave? |
| `06_question_volcano.ipynb` | What changed between biofilm and planktonic? |
| `07_question_heatmap.ipynb` | What's the pattern across the top genes? |
| `08_save_and_combine.ipynb` | How do I save & combine my plots? |
| `09_challenge.ipynb` | Build a publication-ready volcano *(the challenge)* |

Each notebook is **self-contained**: run its **Setup** cell first and it loads the data it
needs. Prefer R Markdown instead? Use the `.Rmd` files in [`../notebooks/`](../notebooks).
