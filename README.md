# synthesis_item_bank

## Repository Structure

```text
synthesis_item_bank/
│
├── R/
│   ├── analysis.qmd              # Main Quarto analysis document (figures, statistics)
│   ├── datapage.qmd              # Interactive data page (DT + crosstalk)
│   └── run_all.R                 # Runs the analysis, then the data page
│
├── R.data/                       # Saved model fits, R data objects and the udpipe English model
│
├── data/
│   ├── item_bank_reporting_guideline.csv            # Guideline-level metadata
│   ├── item_bank_reporting_guideline_compiled.csv   # Item-level data (wide format)
│   ├── item_bank_reporting_guideline_concepts.csv   # Concept-level data (long format)
│   ├── tables_by_section.xlsx                       # Item tables organised by section
│   ├── concept_tables_by_section.xlsx               # Concept tables organised by section
│   └── datapage/                                    # Tables offered for download on the data page
│
├── figures/                      # Output figures and their source tables
├── output/
│   ├── paper_results.xlsx                           # All results for the paper and supplement, one sheet each
│   ├── paper_numbers.csv                            # Numbers reported in the paper
│   ├── table_1_concepts_in_50pct_of_guidelines.csv  # Table 1
│   ├── model_diagnostics.csv                        # Convergence of the Bayesian models
│   ├── model_checks.pdf                             # Posterior predictive checks and trace plots
│   ├── Figure_*.jpg / .png                          # Figures 1 to 3 and S4
│   ├── Supplementary_File_*.xlsx                    # Supplementary Files 2 and 3
│   └── session_info.txt                             # R and package versions
├── index.html                    # Rendered data page (GitHub Pages)
├── literature_search/            # Records from each search (abstracts removed)
├── literature_screen/            # Screening records (abstracts removed)
│
├── synthesis_item_bank.Rproj          # RStudio project file
├── .gitignore
├── LICENSE
└── README.md
```

## Reproducing the Results

Open `synthesis_item_bank.Rproj` in RStudio and run:

```r
source("R/run_all.R")
```

Close any of the Excel files first. This runs `analysis.qmd` (tables, figures, models and everything in `output/`) and then `datapage.qmd`. The four Bayesian models are fitted again only when their data, formula or priors have changed. After changing sampler settings (`iter`, `warmup`, `chains`, `seed`, `control`), delete `R.data/fit_*.rds` first, because those changes are not noticed. The analysis stops with a message if the three data files do not agree with each other.

## Data Description

All datasets cover synthesis-relevant reporting guidelines and are the primary (non-pilot) versions.

| File | Unit of observation | Key variables |
|---|---|---|
| `item_bank_reporting_guideline.csv` | Guideline | `study_id`, `year`, `DOI`, `methodology_category`, `discipline`, `guideline_extension` |
| `item_bank_reporting_guideline_compiled.csv` | Reporting item | `study_id`, `checklist`, `checklist_item_id`, `reporting_item_number`, `reporting_item`, `section`, `topic`, `standardised_section`, `language` |
| `item_bank_reporting_guideline_concepts.csv` | Concept per item | `study_id`, `checklist`, `checklist_item_id`, `standardised_reporting_item_elements`, `standardised_section`, `standardised_subsection` |
| `tables_by_section.xlsx` | Item | Items tabulated by standardised section |
| `concept_tables_by_section.xlsx` | Concept | Concepts tabulated by standardised section |



Abstracts have been removed from the files in `literature_search/` and `literature_screen/` because publishers and databases may hold rights to them. All other fields are unchanged.

## Citation

If you use these data or code, please cite this repository until a formal publication is available:

> Morrison, K. (2026). *Synthesis Item Bank* [Data and code]. GitHub. https://github.com/KyleMorrison99/synthesis_item_bank

## License

This project is licensed under the terms of the [MIT License](LICENSE).

## Contact

**Kyle Morrison**  
PhD Candidate, Environmental Health & Evidence Synthesis  
University of Alberta, Edmonton, AB, Canada  
GitHub: [@KyleMorrison99](https://github.com/KyleMorrison99)
