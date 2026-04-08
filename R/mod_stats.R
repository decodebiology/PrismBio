mod_stats_ui <- function(id) {
  ns <- shiny::NS(id)
  shiny::tagList(
    selectInput(ns("x"), "Numeric Variable", NULL),
    selectInput(ns("group"), "Group", NULL),
    verbatimTextOutput(ns("result"))
  )
}

mod_stats_server <- function(id, data) {
  shiny::moduleServer(id, function(input, output, session) {
    
    observe({
      updateSelectInput(session, "x", choices = names(data()))
      updateSelectInput(session, "group", choices = names(data()))
    })
    
    output$result <- renderPrint({
      df <- data()
      t.test(df[[input$x]] ~ as.factor(df[[input$group]]))
    })
  })
}