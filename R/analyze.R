# analyze.R — exploratory analysis + ggplot2 visualizations.

library(dplyr)
library(tidyr)
library(stringr)
library(ggplot2)

analyze <- function(path = "output/scraped_clean.csv") {
  df <- read.csv(path, stringsAsFactors = FALSE)
  dir.create("output", showWarnings = FALSE)

  # 1) Top authors by number of entries
  top_authors <- df |>
    count(author, sort = TRUE) |>
    slice_head(n = 10)

  p1 <- ggplot(top_authors, aes(x = reorder(author, n), y = n)) +
    geom_col(fill = "#1D9E75") +
    coord_flip() +
    labs(title = "Top authors by number of entries", x = NULL, y = "Count") +
    theme_minimal()
  ggsave("output/top_authors.png", p1, width = 8, height = 5, dpi = 150)

  # 2) Most frequent tags
  tag_counts <- df |>
    filter(tags != "") |>
    separate_rows(tags, sep = ";") |>
    count(tags, sort = TRUE) |>
    slice_head(n = 15)

  p2 <- ggplot(tag_counts, aes(x = reorder(tags, n), y = n)) +
    geom_col(fill = "#534AB7") +
    coord_flip() +
    labs(title = "Most frequent tags", x = NULL, y = "Count") +
    theme_minimal()
  ggsave("output/top_tags.png", p2, width = 8, height = 5, dpi = 150)

  # 3) Distribution of entry length
  p3 <- ggplot(df, aes(x = length_chars)) +
    geom_histogram(bins = 30, fill = "#D85A30") +
    labs(title = "Distribution of text length", x = "Characters", y = "Frequency") +
    theme_minimal()
  ggsave("output/length_distribution.png", p3, width = 8, height = 5, dpi = 150)

  message("Saved 3 charts to output/. Summary:")
  print(summary(df$length_chars))
  print(top_authors)
}

if (sys.nframe() == 0) analyze()
