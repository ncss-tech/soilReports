# test_high_cardinality.R - scaffolding test for categorical collapse and long output
library(testthat)

context("High-cardinality categorical handling")

test_that("top-K selection reduces classes when exceeding MAX_CATEGORICAL_CLASSES", {
  # simulate freq.tab with values and counts
  num_total <- 100
  freq.tab <- data.frame(value = as.character(1:num_total), count = rev(1:num_total), stringsAsFactors = FALSE)
  MAX_CATEGORICAL_CLASSES <- 10

  ord <- order(-freq.tab$count)
  top_values <- as.character(freq.tab$value[ord][seq_len(min(MAX_CATEGORICAL_CLASSES, nrow(freq.tab)))])

  expect_equal(length(top_values), MAX_CATEGORICAL_CLASSES)
  expect_true(all(top_values %in% freq.tab$value))
})

# Placeholder for an integration test that would run the report in 'long' mode and verify output files.
# test_that("long-format output is produced", {
#   skip("Integration test - run manually")
# })
