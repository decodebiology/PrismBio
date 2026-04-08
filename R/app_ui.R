app_ui <- function() {
  shiny::navbarPage("🧬 PrismBio",
    tabPanel("Data", mod_data_upload_ui("data")),
    tabPanel("Plot", mod_plotting_ui("plot")),
    tabPanel("Stats", mod_stats_ui("stats")),
    tabPanel("Figure", mod_figure_ui("fig"))
  )
}