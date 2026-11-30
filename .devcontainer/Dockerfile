FROM mcr.microsoft.com/devcontainers/base:noble
WORKDIR /home

# --- System packages & R ---
RUN apt update \
    && apt -y install \
        python3-venv \
        python3-pip \
        pandoc \
        r-base \
        r-base-dev \
        libxml2-dev \
        libcurl4-openssl-dev \
        libssl-dev \
        r-cran-dplyr \
        r-cran-ggplot2 \
        r-cran-ggrepel \
        r-cran-patchwork \
        r-cran-rcolorbrewer \
        r-cran-readr \
        r-cran-rmarkdown \
        r-cran-tibble \
        r-cran-tidyr \
        r-cran-tidyverse \
        r-cran-bookdown \
        r-cran-vegan \
        r-cran-plotly \
    && ln -s /usr/bin/python3 /usr/bin/python

# --- Jupyter + R kernel (IRkernel) ---
# Install Jupyter SYSTEM-WIDE (not in a venv). A venv install puts the R kernelspec
# where VS Code's Jupyter extension does not look, so in a fresh Codespace "Select
# Kernel" shows no R and the .ipynb notebooks can't run. Installing system-wide (as
# the dsp_transcriptomics_27200 course does) registers the kernel in a path VS Code
# discovers. --break-system-packages is required on Ubuntu noble (PEP 668).
RUN pip3 install --no-cache-dir --break-system-packages jupyterlab notebook ipykernel \
    && python3 -m ipykernel install --name python3 --display-name "Python 3" --sys-prefix

# Install IRkernel and register the R kernel system-wide (name: ir).
RUN R -e "install.packages('IRkernel', repos='https://cloud.r-project.org'); IRkernel::installspec(name = 'ir', displayname = 'R', user = FALSE)"

# --- Copy and install your R packages safely ---
COPY install_packages.R /tmp/install_packages.R
RUN Rscript /tmp/install_packages.R \
    && rm /tmp/install_packages.R