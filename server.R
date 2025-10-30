library(shiny)

# Define server logic
shinyServer(function(input, output) {
  
  # Reactive expression to filter selected variable
  dataset <- reactive({
    mtcars[, c("mpg", input$var)]
  })
  
  # Render plot
  output$mpgPlot <- renderPlot({
    var <- input$var
    plot(mtcars[[var]], mtcars$mpg,
         xlab = var,
         ylab = "Miles Per Gallon (MPG)",
         main = paste("MPG vs", var),
         pch = 19, col = "steelblue")
    
    if (input$fit) {
      abline(lm(mpg ~ mtcars[[var]], data = mtcars), col = "red", lwd = 2)
    }
  })
  
  # Render summary
  output$summary <- renderPrint({
    summary(lm(mpg ~ mtcars[[input$var]], data = mtcars))
  })
})
