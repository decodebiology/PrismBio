example_data <- data.frame(
  group = rep(c("Control", "Treatment"), each = 10),
  value = rnorm(20)
)

usethis::use_data(example_data, overwrite = TRUE)