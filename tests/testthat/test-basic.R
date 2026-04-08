
```r
test_that("run_app exists", {
  expect_true(is.function(PrismBio::run_app))
})