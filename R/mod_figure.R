mod_figure_ui <- function(id) {
  ns <- shiny::NS(id)
  shiny::tagList(
    actionButton(ns("make"), "Generate Figure"),
    plotOutput(ns("fig"))
  )
}

mod_figure_server <- function(id, plots) {
  shiny::moduleServer(id, function(input, output, session) {
    
    fig <- shiny::eventReactive(input$make, {
      p <- plots()[[1]]
      (p | p) + patchwork::plot_annotation(tag_levels = "A")
    })
    
    output$fig <- renderPlot(fig())
  })
}