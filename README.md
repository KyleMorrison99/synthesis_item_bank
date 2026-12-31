# Evidence synthesis reporting item bank

This repository holds the data and code for *An item bank of reporting items and concepts in evidence synthesis reporting guidelines*. We collected the checklists of reporting guidelines for evidence syntheses (such as PRISMA and its extensions), copied out every reporting item word for word, and broke each English-language item down into standardised reporting concepts so that guidelines can be compared.

**Browse, search and download the item bank: <https://kylemorrison99.github.io/synthesis_item_bank/>**

| The item bank contains | |
|---|---|
| Reporting guidelines | 58 (from 82 publications) |
| Checklists | 67 |
| Reporting items | 2,318 (2,183 in English, 81 in Portuguese, 54 in Spanish) |
| Distinct reporting concepts | 362 (requested 4,621 times) |

## Where to start

| If you want to | Go to |
|---|---|
| Look up items or concepts | the [data page](https://kylemorrison99.github.io/synthesis_item_bank/) |
| Use the data | the three main files in [`data/`](data) |
| See the results reported in the paper | [`output/paper_results.xlsx`](output/paper_results.xlsx) |
| Check or rerun the analysis | [`R/analysis.qmd`](R/analysis.qmd) and [Rerunning the analysis](#rerunning-the-analysis) |

## Folder structure

```text
synthesis_item_bank/
│
├── data/                    The item bank
│   ├── item_bank_reporting_guideline.csv                  Guidelines (one row per publication)
│   ├── item_bank_reporting_guideline_compiled.csv         Reporting items (one row per item)
│   ├── item_bank_reporting_guideline_concepts.csv         Concepts (one row per concept per item)
│   ├── item_bank_reporting_guideline_directive_verbs.csv  Verb that opens each item *
│   ├── directive_verbs_*.csv                              Verb list, unusual cases and check sample *
│   ├── tables_by_section.xlsx                             Items, one sheet per manuscript section *
│   ├── concept_tables_by_section.xlsx                     Concepts, one sheet per manuscript section *
│   └── datapage/                                          CSV files offered on the data page *
│
├── R/                       Code
│   ├── run_all.R                                          Runs everything below, in order
│   ├── analysis.qmd                                       Data checks, tables, figures and models
│   ├── datapage.qmd                                       Builds the data page
│   └── index.html                                         The data page *
│
├── R.data/                  Files the analysis saves or loads
│   ├── fit_*.rds                                          The four fitted Bayesian models *
│   ├── english-ewt-ud-2.5-191206.udpipe                   English language model for word types
│   └── *.rds                                              Intermediate data *
│
├── output/                  Results for the paper *
│   ├── paper_results.xlsx                                 All results, one sheet per topic
│   ├── paper_numbers.csv                                  Every number, with its description
│   ├── table_1_concepts_in_50pct_of_guidelines.csv        Table 1
│   ├── Figure_1.jpg, Figure_2.png, Figure_3.png           Figures 1 to 3
│   ├── Figure_S4.png                                      Supplementary Figure S4
│   ├── Supplementary_File_2_items.xlsx                    Supplementary File 2
│   ├── Supplementary_File_3_concepts.xlsx                 Supplementary File 3
│   ├── model_diagnostics.csv, model_checks.pdf            Checks of the Bayesian models
│   └── session_info.txt                                   R and package versions
│
├── figures/                 All figures made by the analysis, with the tables behind them *
│
├── literature_search/       Records found by the literature search
│   ├── Scopus_*.bib, WOS_*.bib, PubMed_*.bib              Exports from each database
│   ├── EQUATOR.*.csv, Page.et.al.2020.csv,
│   │   Morrison.et.al.2026.csv                            Records from the other sources
│   ├── all_searches_7099.csv                              The three databases combined
│   └── all_searches_deduplicated_3754.csv                 The same, with duplicates removed
│
├── literature_screen/       Records screened for inclusion
│   ├── deduplication.R                                    Removes duplicates and splits the records
│   ├── abstract/                                          Title and abstract screening
│   └── full_text/                                         Full-text screening
│
├── index.html               Copy of the data page that the website shows *
├── synthesis_item_bank.Rproj                              RStudio project: open this first
└── LICENSE
```

Files and folders marked \* are written by the code. Don't edit them by hand, because the next run replaces them. The one exception is `data/directive_verbs_manual_check_sample_100.csv`, which has columns to fill in by hand.

## The main data files

The three files share identifiers, so they can be joined: `study_id` identifies a guideline and `checklist_item_id` identifies an item.

**Guidelines: `item_bank_reporting_guideline.csv`**

| Column | Meaning |
|---|---|
| `study_id` | Guideline, usually the first author and year of first publication (e.g. `page_2021`) |
| `title`, `journal`, `year`, `DOI` | Publication details |
| `guideline_extension` | Whether it is an original guideline, an extension, an update or a translation |
| `guideline_extension_id` | The guideline it extends, updates or translates |
| `methodology_category` | Type of evidence synthesis it covers |
| `discipline` | Field it was written for |

Some guidelines were published in several journals and have one row for each. Keep one row per `study_id` before joining this file to the others.

**Reporting items: `item_bank_reporting_guideline_compiled.csv`**

| Column | Meaning |
|---|---|
| `study_id`, `checklist`, `checklist_item_id` | Guideline, checklist and item; a guideline can have several checklists |
| `reporting_item_number` | Item number printed in the checklist |
| `reporting_item` | The item, word for word |
| `section`, `topic` | Headings used by the guideline |
| `standardised_section` | Manuscript section we assigned, in the same terms for every guideline |
| `language` | Language of the checklist |

**Concepts: `item_bank_reporting_guideline_concepts.csv`**

| Column | Meaning |
|---|---|
| `study_id`, `checklist`, `checklist_item_id` | The item the concept comes from |
| `standardised_section`, `standardised_subsection` | Where in a manuscript the concept belongs |
| `standardised_reporting_item_elements` | The concept, in standard wording |

An item that asks for several things has several rows. The concept is blank for the 135 Portuguese and Spanish items, which were not broken down, and for 14 English items with no concept.

The remaining columns (`initials_extractor`, `check`, `JCR`, `comment`) were used while collecting the data.

## Rerunning the analysis

You need [R](https://cran.r-project.org/) and [Quarto](https://quarto.org/), which comes with RStudio. The results were produced with R 4.6.1; all package versions are in [`output/session_info.txt`](output/session_info.txt). Missing packages are installed for you.

1. Download or clone the repository and open `synthesis_item_bank.Rproj` in RStudio.
2. Close any of the project's Excel files.
3. Run:

   ```r
   source("R/run_all.R")
   ```

This runs the analysis and then rebuilds the data page. It stops with a message if the three main data files disagree with each other.

**The Bayesian models.** The saved models in `R.data/` are reused unless their data, formula or priors have changed. Refitting them takes longer and needs a C++ compiler ([Rtools](https://cran.r-project.org/bin/windows/Rtools/) on Windows). If you change the sampler settings (`iter`, `warmup`, `chains`, `seed` or `control`), delete `R.data/fit_*.rds` first, because those changes are not detected.

**Only the data page.** To rebuild it without running the analysis:

```r
quarto::quarto_render("R/datapage.qmd")
file.copy("R/index.html", "index.html", overwrite = TRUE)
```

## Citation

If you use the data or code, please cite:

> Morrison K, Ivimey-Cook ER, Lagisz M, Mizuno A, Santana MS, Santos ESA, Sánchez-Tójar A, Simpson ZP, Grainger M, Macura B, Nakagawa S (2026). *Evidence synthesis reporting item bank* [data set and code]. <https://github.com/KyleMorrison99/synthesis_item_bank>

The items are quoted from the published guidelines, so please also cite the original guideline when you reuse its items. The study was registered on the Open Science Framework: <https://doi.org/10.17605/OSF.IO/ZWCN2>.

## Licence

The data and code are released under the [MIT License](LICENSE).

## Questions and corrections

Found a mistake, or a guideline we missed? Please [open an issue](https://github.com/KyleMorrison99/synthesis_item_bank/issues).

**Kyle Morrison** ([@KyleMorrison99](https://github.com/KyleMorrison99)), University of Alberta, Edmonton, Canada
