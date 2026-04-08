app_server <- function(input, output, session) {
  
  data <- mod_data_upload_server("data")
  plots <- mod_plotting_server("plot", data)
  
  mod_stats_server("stats", data)
  mod_figure_server("fig", plots)
}