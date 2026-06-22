# Data Analytics & Web Scraping (R)

> Automated web scraping and statistical analysis in R — from `rvest` collection to clean data and `ggplot2` visualizations.

![R](https://img.shields.io/badge/R-276DC3?style=flat&logo=r&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green)

## Overview

An end-to-end analytics workflow in **R**: scrape structured data from the web, clean and tidy it, run exploratory analysis, and produce publication-quality charts. The scripts are modular (`scrape → clean → analyze`) and reproducible.

The repo targets a public scraping sandbox (`quotes.toscrape.com`) so it runs without hitting a real publisher — swap the URL and CSS selectors in `R/scrape.R` to point at your own source (e.g., an academic publications listing).

## Key Features

- **Automated scraping** with `rvest` + `xml2` (paginated, throttled to be polite)
- **Tidy data cleaning** with `dplyr` / `tidyr` / `stringr` (dedup, normalize, derive features)
- **Exploratory analysis** — top authors, most frequent tags, length distribution
- **`ggplot2` visualizations** exported as PNGs
- Reproducible, script-driven pipeline

## Tech Stack

R · rvest · xml2 · dplyr · tidyr · stringr · ggplot2

## Workflow

```
Web pages ──► scrape.R (rvest/xml2) ──► clean.R (tidy) ──► analyze.R (EDA + ggplot2) ──► output/*.png
```

## Project Structure

```
.
├── R/
│   ├── scrape.R     # collect data (paginated)
│   ├── clean.R      # tidy + feature derivation
│   └── analyze.R    # EDA + ggplot2 charts
├── output/          # CSVs + PNG charts (created on run)
└── README.md
```

## Getting Started

```r
install.packages(c("rvest", "xml2", "dplyr", "tidyr", "stringr", "ggplot2"))

# Run the pipeline end to end
Rscript R/scrape.R     # -> output/scraped_raw.csv
Rscript R/clean.R      # -> output/scraped_clean.csv
Rscript R/analyze.R    # -> output/top_authors.png, top_tags.png, length_distribution.png
```

## Outputs

- `output/top_authors.png` — top authors by number of entries
- `output/top_tags.png` — most frequent tags
- `output/length_distribution.png` — histogram of text length

## Notes

To analyze a real source, edit `scrape_page()` in `R/scrape.R`: change the URL and
the `html_elements()` CSS selectors to match the target page's structure. The
clean/analyze steps work on any data with `text` / `author` / `tags` columns.

## License

MIT
