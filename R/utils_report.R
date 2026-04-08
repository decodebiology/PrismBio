generate_report <- function(plot, output_file) {
  
  temp <- tempfile(fileext = ".Rmd")
  
  file.copy(
    system.file("rmarkdown/report_template.Rmd", package = "PrismBio"),
    temp
  )
  
  rmarkdown::render(
    temp,
    output_file = output_file,
    params = list(plot_object = plot)
  )
}