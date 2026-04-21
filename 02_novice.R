library(shiny)
library(ggplot2)

# Example dataset with 10 numeric variables
set.seed(123)
df <- data.frame(
  var1 = rnorm(200),
  var2 = rnorm(200, mean = 2),
  var3 = rnorm(200, sd = 2),
  var4 = rnorm(200, mean = 5, sd = 1),
  var5 = rnorm(200, mean = -1),
  var6 = rnorm(200, sd = 0.5),
  var7 = rnorm(200, mean = 3, sd = 3),
  var8 = rnorm(200, mean = 10),
  var9 = rnorm(200, sd = 4),
  var10 = rnorm(200, mean = 0.5)
)

ui <- navbarPage(
  title = "Density Explorer",
  
  # ------------------ WELCOME TAB ------------------
  tabPanel("Welcome",
           fluidPage(
             tags$h2("Welcome to the Density Explorer App"),
             tags$p("Use the navigation bar to explore density plots of different variables.")
           )
  ),
  
  # ------------------ MAIN APP TAB ------------------
  tabPanel("Density Plot",
           fluidPage(
             # Gray background
             tags$head(
               tags$style(HTML("
                 body { background-color: #e0e0e0; }
               "))
             ),
             
             sidebarLayout(
               sidebarPanel(
                 selectInput(
                   inputId = "variable",
                   label = "Select variable for density:",
                   choices = names(df),
                   selected = names(df)[1]
                 ),
                 
                 selectInput(
                   inputId = "colorVar",
                   label = "Select variable to color by:",
                   choices = names(df),
                   selected = names(df)[2]
                 )
               ),
               
               mainPanel(
                 plotOutput("densityPlot")
               )
             )
           )
  )
)

server <- function(input, output) {
  
  output$densityPlot <- renderPlot({
    
    x <- df[[input$variable]]
    color_var <- df[[input$colorVar]]
    
    # Create a data frame for ggplot
    plot_df <- data.frame(
      x = x,
      color = input$colorVar
    )
    
    ggplot(plot_df, aes(x = x, color = color)) +
      geom_density(size = 1.2) +
      labs(
        title = paste("Density of", input$variable),
        x = input$variable,
        color = input$colorVar
      ) +
      theme_minimal(base_size = 14) +
      theme(
        plot.background = element_rect(fill = "#e0e0e0", color = NA),
        panel.background = element_rect(fill = "#e0e0e0", color = NA)
      )
  })
}

shinyApp(ui = ui, server = server)
