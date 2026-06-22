# scrape.R — collect academic publication data from the web with rvest/xml2.
#
# Uses a quotes sandbox (https://quotes.toscrape.com) as a stand-in scraping
# target so the script runs without hitting a real publisher site. Swap the URL
# and CSS selectors to point at your actual source.

library(rvest)
library(xml2)
library(dplyr)

scrape_page <- function(url) {
  page <- read_html(url)
  tibble(
    text   = page |> html_elements(".quote .text") |> html_text2(),
    author = page |> html_elements(".quote .author") |> html_text2(),
    tags   = page |> html_elements(".quote") |>
             sapply(\(node) node |> html_elements(".tag") |> html_text2() |>
                      paste(collapse = ";"))
  )
}

scrape_all <- function(base = "https://quotes.toscrape.com/page/%d/", pages = 1:5) {
  urls <- sprintf(base, pages)
  bind_rows(lapply(urls, function(u) {
    message("scraping: ", u)
    Sys.sleep(0.5)              # be polite — throttle requests
    tryCatch(scrape_page(u), error = function(e) tibble())
  }))
}

if (sys.nframe() == 0) {
  df <- scrape_all()
  dir.create("output", showWarnings = FALSE)
  write.csv(df, "output/scraped_raw.csv", row.names = FALSE)
  message("Saved ", nrow(df), " rows -> output/scraped_raw.csv")
}
