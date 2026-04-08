mod_data_upload_ui <- function(id) {
  ns <- shiny::NS(id)
  shiny::tagList(
    fileInput(ns("file"), "Upload CSV"),
    DT::DTOutput(ns("table"))
  )
}

mod_data_upload_server <- function(id) {
  shiny::moduleServer(id, function(input, output, session) {
    
    data <- shiny::reactive({
      if (is.null(input$file)) return(PrismBio::example_data)
      read.csv(input$file$datapath)
    })
    
    output$table <- DT::renderDT(data())
    
    return(data)
  })
}