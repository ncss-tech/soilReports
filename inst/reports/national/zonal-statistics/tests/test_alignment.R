# test_alignment.R - basic checks for key-based alignment logic
library(testthat)

context("Zonal statistics alignment tests")

test_that("counts and poly acres assign correctly regardless of order", {
  # synthetic MU values and Acres
  MU_COL <- 'MU'
  mupolygon.attr <- data.frame(MU = c('A','B','C'), stringsAsFactors = FALSE)
  # create a mupolygon.sub-like structure with MU values repeated and out of order
  sub_MU <- c('B','A','B','C','A','A')
  Acres <- c(10,20,5,7,8,2)

  counts_df <- as.data.frame(table(sub_MU), stringsAsFactors = FALSE)
  colnames(counts_df) <- c(MU_COL, 'Polygon Count')
  counts_df$`Polygon Count` <- as.numeric(as.character(counts_df$`Polygon Count`))

  mupolygon.attr$`Polygon Count` <- counts_df$`Polygon Count`[match(mupolygon.attr$MU, counts_df[[MU_COL]])]

  expect_equal(mupolygon.attr$`Polygon Count`, c(3,2,1))

  # acres quantiles
  acres_list <- by(Acres, sub_MU, function(x) round(quantile(x)))
  poly_acres_df <- do.call(rbind, lapply(names(acres_list), function(g) {
    vals <- as.numeric(acres_list[[g]])
    data.frame(key = g, t(vals), stringsAsFactors = FALSE)
  }))
  colnames(poly_acres_df)[1] <- MU_COL
  colnames(poly_acres_df)[-1] <- paste('Acres', colnames(poly_acres_df)[-1])

  # match into summary
  poly_summary <- mupolygon.attr
  for (col in setdiff(colnames(poly_acres_df), MU_COL)) {
    poly_summary[[col]] <- poly_acres_df[[col]][match(mupolygon.attr$MU, poly_acres_df[[MU_COL]])]
  }

  expect_true(all(!is.na(poly_summary[[2]])))
})
