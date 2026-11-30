# Data Visualization with R Workshop: Data Science Platform

We are pleased to invite you to our **Introduction to Data Visualization using R**
workshop — a hands-on session where you turn raw data into clear, insightful
visuals by *doing*, not just watching.

You'll work with a real RNA-seq dataset (*S. aureus*, biofilm vs planktonic) and
build your own plots in R — from your first chart to a publication-ready volcano —
always starting from a **biological question**. You'll use **ggplot2**,
**dplyr/tidyr** and **Plotly**, and you're welcome to use an **AI assistant**
(Claude, ChatGPT, Copilot) as a coding partner. The day finishes with a **1-hour
hands-on challenge**.

Whether you're completely new to R or already comfortable, the workshop builds up
from zero, and the final challenge will stretch the more experienced.

**Setup — your choice:** run everything in the cloud (nothing to install), or
locally on your own laptop.

## Agenda

| Time          | Session                                                              |
|---------------|---------------------------------------------------------------------|
| 9:00 – 9:10   | Welcome & pick your setup (cloud · your computer · AI)              |
| 9:10 – 9:30   | Get the data — the experiment and the questions we'll answer        |
| 9:30 – 10:00  | Your first plot — the grammar of graphics, on our own data          |
| 10:00 – 10:10 | Break                                                              |
| 10:10 – 11:00 | Answer the questions — distributions · PCA · one gene               |
| 11:00 – 11:10 | Short break                                                        |
| 11:10 – 11:50 | What changed? the volcano plot — the key result                     |
| 11:50 – 12:30 | Challenge & extras — polish your volcano; heatmap, save & combine, or your own data (as time allows) |

## Repository layout

```
dsp_workshop_datavizR/
├── START_HERE.md           ← students: open this first (opens automatically in Codespaces)
├── README.md               ← you are here (info + agenda)
├── notebooks_jupyter/      ← WHERE STUDENTS WORK (recommended) — .ipynb, run on the R kernel
├── notebooks/              ← same exercises as .Rmd (optional, R Markdown)
├── make_jupyter_notebooks.R  regenerates notebooks_jupyter/ from the chapters
├── make_notebooks.R        regenerates notebooks/ from the chapters
└── project/                ← the website (bookdown) + the data
    ├── index.Rmd           website home: welcome, setup, agenda
    ├── 01…09_*.Rmd         website chapters — the reference, WITH the answers
    ├── data/               ← INPUT FILES (the dataset)
    │   ├── gene_counts.tsv                    gene × sample counts
    │   ├── metadata.tsv                       sample → lifestyle / timepoint
    │   └── DE_biofilm_vs_planktonic_24h.tsv   differential-expression results
    ├── assets/             css, logo
    └── _bookdown.yml       book configuration
```

- **Input data:** `project/data/`
- **Work here (recommended):** `notebooks_jupyter/` — Jupyter notebooks on the **R kernel**,
  plots inline, nothing to set up. *(Prefer R Markdown? `notebooks/` has the same exercises.)*
- **Read / reference (with answers):** the rendered website (link below)

> Both notebook folders are generated from the chapters by `make_jupyter_notebooks.R` and
> `make_notebooks.R`, so they stay identical to the website (minus the answers). Edit a chapter,
> then re-run the scripts.

## Practical information

- **Prerequisites:** Bring your laptop. No prior experience with R required.
- **Material:** https://biosustain.github.io/dsp_workshop_datavizR/
- **Date:** Wednesday, 2 December 2026, 9:00–12:30
- **Location:** Building 324 (DTU Compute) – room 040
- **Capacity:** 60 people
