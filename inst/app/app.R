library(shiny)
ui <- PrismBio:::app_ui()
server <- PrismBio:::app_server
shinyApp(ui, server)