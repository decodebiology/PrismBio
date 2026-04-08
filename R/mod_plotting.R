mod_plotting_ui <- function(id) {
  ns <- shiny::NS(id)
  shiny::tagList(
    selectInput(ns("x"), "X", NULL),
    selectInput(ns("y"), "Y", NULL),
    checkboxInput(ns("stats"), "Show Significance", TRUE),
    plotOutput(ns("plot"))
  )
}

mod_plotting_server <- function(id, data) {
  shiny::moduleServer(id, function(input, output, session) {
    
    observe({
      updateSelectInput(session, "x", choices = names(data()))
      updateSelectInput(session, "y", choices = names(data()))
    })
    
    plot_reactive <- shiny::reactive({
      df <- data()
      
      p <- ggplot2::ggplot(df, ggplot2::aes_string(input$x, input$y)) +
        ggplot2::geom_boxplot()
      
      if (input$stats) {
        p <- p + ggpubr::stat_compare_means(label = "p.signif")
      }
      
      p
    })
    
    output$plot <- renderPlot(plot_reactive())
    
    return(shiny::reactive(list(plot_reactive())))
  })
}