# Run the workshop on your own computer 💻

The workshop is designed to run in the **Codespace**, where R and every package are already
installed — nothing to set up (see [`../START_HERE.md`](../START_HERE.md)).

This folder is for the other case: you want to run everything **locally**, on your own laptop,
in **RStudio**. It takes ~15 minutes to set up the first time.

> **New to R?** The Codespace is easier — use that if you can. Come here only if you'd rather
> work on your own machine.

---

## 1. Install R and RStudio

Both are free.

1. **R** — https://cloud.r-project.org (pick your operating system, install the latest version).
2. **RStudio Desktop** — https://posit.co/download/rstudio-desktop (install R *first*).

Open **RStudio** when both are installed.

## 2. Get the workshop files

Pick **one** of the two ways below. Put the folder somewhere easy to find, e.g. your
**Downloads** or **Desktop**.

**Option A — Download a ZIP (no Git needed):**

1. Go to https://github.com/biosustain/dsp_workshop_datavizR
2. Click the green **Code** button → **Download ZIP**.
3. **Unzip** it. You get a folder called `dsp_workshop_datavizR-main`.

**Option B — Clone with Git** (if you have Git installed — handy for pulling updates later).
In a terminal (macOS/Linux) or **Git Bash** (Windows):

```bash
git clone https://github.com/biosustain/dsp_workshop_datavizR.git
cd dsp_workshop_datavizR
```

Either way, you now have the workshop folder. Two things inside it matter:

```
dsp_workshop_datavizR/
├── notebooks/            👈 the exercises you'll open (R Markdown — see step 5)
└── project/data/         👈 the data you'll point R at (step 4)
    ├── gene_counts.tsv
    ├── metadata.tsv
    └── DE_biofilm_vs_planktonic_24h.tsv
```

## 3. Install the R packages (one time)

In the RStudio **Console** (bottom-left), paste this and press **Enter**. It takes a few minutes:

```r
install.packages(c(
  "tidyverse",   # ggplot2, dplyr, readr, tidyr … the core toolkit
  "readxl",      # read Excel files
  "pheatmap",    # clustered heatmaps (heatmap chapter)
  "plotly",      # interactive plots (volcano chapter)
  "patchwork",   # combine several plots (save & combine chapter)
  "ggrepel",     # non-overlapping labels (volcano chapter)
  "svglite"      # save figures as .svg
))
```

> If RStudio asks *"Do you want to install from sources…?"*, answering **No** is fine and faster.

## 4. Tell R where your data is  👈 the important step

In the Codespace, the notebooks find the data automatically with `here()`. On your own computer
there's no fixed project root, so **you point R at the data yourself** — in **one place**.

Open [`setup_local.R`](setup_local.R) in RStudio and edit the single line near the top:

```r
data_dir <- ""      # 👈 put YOUR path between the quotes
```

Paste the path to the **`project/data`** folder from step 2. For example:

| Your system | Example (use *your* real path) |
|-------------|--------------------------------|
| **Windows** | `data_dir <- "C:/Users/you/Downloads/dsp_workshop_datavizR/project/data"` |
| **macOS**   | `data_dir <- "/Users/you/Downloads/dsp_workshop_datavizR/project/data"` |
| **Linux**   | `data_dir <- "/home/you/dsp_workshop_datavizR/project/data"` |

> **Finding the path quickly**
> - **Windows:** open the `data` folder in File Explorer, **Shift + right-click** a `.tsv` file →
>   *Copy as path*, paste it, delete the file name at the end and the surrounding quotes.
>   **Then swap every `\` for `/`** (R dislikes single backslashes).
> - **macOS:** right-click the `data` folder → hold **Option** → *Copy "data" as Pathname*.

**Save the file**, then run it once in the Console:

```r
source("run_local/setup_local.R")
```

You should see **✅ Loaded: counts … meta … de …**. That means `counts`, `meta` and `de` are now
in memory — exactly the three tables the chapters use.

## 5. Work through the chapters

Use the **R Markdown notebooks** in the [`../notebooks/`](../notebooks) folder — these are the
ones that open directly in RStudio. (Ignore `notebooks_jupyter/`; those are for the Codespace and
need extra setup locally.)

In RStudio: **File → Open File…**, go to the `notebooks/` folder, and open
**`01_get_the_data.Rmd`**. Work through them in order (`01` → `09`).

For each chapter:

- **Skip the "Setup" chunk's data-loading lines** — the ones that say
  `library(here)` and `read_tsv(here("project/data", ...))`. You already loaded the data in
  step 4, so running those again isn't needed (and `here()` won't find the project root here).
- Run the rest of the chunks as normal: click the green **▶** at the top-right of a chunk, or put
  your cursor in it and press **Ctrl + Enter** (**Cmd + Enter** on Mac).

> **Tip:** if you ever restart R, just run `source("run_local/setup_local.R")` again to get
> `counts`, `meta` and `de` back.

## 6. Where your saved figures go

Some chapters save plots. On your own machine they'll be written **relative to your current
working directory** (see it with `getwd()`), under a `results/plots/` folder. To choose a
specific place instead, give `ggsave()` a full path, e.g.:

```r
ggsave("C:/Users/you/Desktop/my_volcano.png", plot = volcano, width = 16, height = 10, units = "cm")
```

---

## Troubleshooting

| Problem | Fix |
|---|---|
| `could not find function "%>%"` or `ggplot` | You didn't load the toolkit. Run `library(tidyverse)` first. |
| `cannot open file … No such file or directory` | `data_dir` is wrong. Re-check step 4 — on Windows use `/`, not `\`. |
| `there is no package called 'xxx'` | That package didn't install. Re-run the `install.packages(...)` line for it (step 3). |
| `could not find function "here"` | You're running a chapter's `here()` line locally — skip it (step 5); you don't need `here` on your own machine. |
| Plots don't appear | In an `.Rmd`, plots show under the chunk. Make sure you clicked **▶** on the chunk, not just the Preview button. |

Stuck? The full explanations and the answers to every **👉 Your turn** task are on the course
website: **https://biosustain.github.io/dsp_workshop_datavizR/**
