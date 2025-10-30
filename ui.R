library(shiny)

# Define UI
shinyUI(fluidPage(
  
  # App title
  titlePanel("Miles per Gallon (MPG) Explorer - mtcars dataset"),
  
  # Sidebar layout
  sidebarLayout(
    sidebarPanel(
      helpText("Select a variable to explore its relationship with MPG."),
      
      # Input: variable selector
      selectInput("var", 
                  "Choose a variable:",
                  choices = c("Cylinders" = "cyl",
                              "Horsepower" = "hp",
                              "Weight" = "wt",
                              "Displacement" = "disp")),
      
      # Checkbox for trend line
      checkboxInput("fit", "Show trend line", TRUE)
    ),
    
    mainPanel(
      tabsetPanel(
        tabPanel("Plot", plotOutput("mpgPlot")),
        tabPanel("Summary", verbatimTextOutput("summary"))
      )
    )
  )
))
