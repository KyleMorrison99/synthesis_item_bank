# Runs the whole project: analysis first, then the data page.
# In RStudio, open synthesis_item_bank.Rproj and run: source("R/run_all.R")

if (!requireNamespace("pacman", quietly = TRUE)) install.packages("pacman")
pacman::p_load(here, quarto, DT, crosstalk, htmltools)

quarto_render(here("R", "analysis.qmd"))
quarto_render(here("R", "datapage.qmd"))

# GitHub Pages serves the copy of the data page in the top folder
stopifnot(file.copy(here("R", "index.html"), here("index.html"), overwrite = TRUE))

message("Finished. All results are in output/; output/results_for_checking.zip holds them in one file.")
