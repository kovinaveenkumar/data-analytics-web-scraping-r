# clean.R — tidy and transform the scraped data.

library(dplyr)
library(tidyr)
library(stringr)

clean_data <- function(path = "output/scraped_raw.csv") {
  raw <- read.csv(path, stringsAsFactors = FALSE)

  raw |>
    filter(!is.na(text), text != "") |>
    mutate(
      text = str_squish(text),
      author = str_squish(author),
      n_tags = ifelse(tags == "", 0L, str_count(tags, ";") + 1L),
      length_chars = nchar(text)
    ) |>
    distinct(text, .keep_all = TRUE)
}

if (sys.nframe() == 0) {
  df <- clean_data()
  write.csv(df, "output/scraped_clean.csv", row.names = FALSE)
  message("Cleaned -> ", nrow(df), " rows -> output/scraped_clean.csv")
}
