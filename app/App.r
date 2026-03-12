library(shiny)
library(shinydashboard)
library(tidyverse)
library(plotly)
library(DT)
library(h2o)

# Load data
heart <- read.csv("D:/Projects/P2/data/heart.csv")
lb    <- read.csv("D:/Projects/P2/models/leaderboard.csv")

# UI
ui <- dashboardPage(
  skin = "red",
  dashboardHeader(title = "Heart Disease AutoML"),
  dashboardSidebar(
    sidebarMenu(
      menuItem("Overview",    tabName = "overview",    icon = icon("heart")),
      menuItem("Leaderboard", tabName = "leaderboard", icon = icon("trophy")),
      menuItem("ROC Curve",   tabName = "roc",         icon = icon("chart-line")),
      menuItem("Predict",     tabName = "predict",     icon = icon("stethoscope"))
    )
  ),
  dashboardBody(
    tabItems(

      # Tab 1: Overview
      tabItem(tabName = "overview",
        fluidRow(
          valueBox(nrow(heart), "Total Patients", icon = icon("users"),     color = "red"),
          valueBox(sum(heart$target == 1), "Heart Disease Cases", icon = icon("heart"), color = "orange"),
          valueBox(sum(heart$target == 0), "Healthy Cases", icon = icon("check"), color = "green")
        ),
        fluidRow(
          box(title = "Target Distribution", width = 6, plotlyOutput("plot_target")),
          box(title = "Age Distribution",    width = 6, plotlyOutput("plot_age"))
        )
      ),

      # Tab 2: Leaderboard
      tabItem(tabName = "leaderboard",
        fluidRow(
          box(title = "Model Leaderboard", width = 12, DTOutput("leaderboard_table"))
        )
      ),

      # Tab 3: ROC Curve
      tabItem(tabName = "roc",
        fluidRow(
          box(title = "ROC Curve", width = 12,
              imageOutput("roc_plot", height = "500px"))
        )
      ),

      # Tab 4: Predict
      tabItem(tabName = "predict",
        fluidRow(
          box(title = "Patient Input", width = 4,
              numericInput("age",      "Age",            value = 55),
              selectInput("sex",       "Sex",            choices = c("Male" = 1, "Female" = 0)),
              numericInput("trestbps", "Resting BP",     value = 130),
              numericInput("chol",     "Cholesterol",    value = 250),
              numericInput("thalach",  "Max Heart Rate", value = 150),
              selectInput("cp",        "Chest Pain Type", choices = c("0","1","2","3")),
              selectInput("fbs",       "Fasting Blood Sugar > 120?", choices = c("Yes"=1,"No"=0)),
              selectInput("exang",     "Exercise Induced Angina?",   choices = c("Yes"=1,"No"=0)),
              numericInput("oldpeak",  "Oldpeak",        value = 1.0),
              selectInput("slope",     "Slope",          choices = c("0","1","2")),
              selectInput("ca",        "CA",             choices = c("0","1","2","3")),
              selectInput("restecg",   "Rest ECG",       choices = c("0","1","2")),
              selectInput("thal",      "Thal",           choices = c("0","1","2","3")),
              actionButton("predict_btn", "Predict", class = "btn-danger btn-lg")
          ),
          box(title = "Prediction Result", width = 8,
              uiOutput("prediction_result"))
        )
      )
    )
  )
)

# Server
server <- function(input, output, session) {

  # Target Distribution
  output$plot_target <- renderPlotly({
    df <- heart %>% count(target) %>%
      mutate(label = ifelse(target == 1, "Heart Disease", "No Disease"))
    plot_ly(df, x = ~label, y = ~n, type = "bar",
            marker = list(color = c("#2ECC71", "#E74C3C")))
  })

  # Age Distribution
  output$plot_age <- renderPlotly({
    df <- heart %>% mutate(label = ifelse(target == 1, "Heart Disease", "No Disease"))
    plot_ly(df, x = ~age, color = ~label, type = "histogram",
            colors = c("#2ECC71", "#E74C3C"), alpha = 0.7) %>%
      layout(barmode = "overlay")
  })

  # Leaderboard
  output$leaderboard_table <- renderDT({
    datatable(lb, options = list(pageLength = 10), rownames = FALSE)
  })

  # ROC Curve
  output$roc_plot <- renderImage({
    list(src = "D:/Projects/P2/report/roc_curve.png", width = "100%")
  }, deleteFile = FALSE)

  # Prediction
  observeEvent(input$predict_btn, {
    output$prediction_result <- renderUI({
      h2o.init(nthreads = -1, max_mem_size = "2G")
      h2o.no_progress()
      model_id   <- readRDS("D:/Projects/P2/models/best_model_id.rds")
      best_model <- h2o.loadModel(paste0("D:/Projects/P2/models/", model_id))

      new_data <- data.frame(
        age = input$age, sex = as.numeric(input$sex),
        cp = as.numeric(input$cp), trestbps = input$trestbps,
        chol = input$chol, fbs = as.numeric(input$fbs),
        restecg = as.numeric(input$restecg), thalach = input$thalach,
        exang = as.numeric(input$exang), oldpeak = input$oldpeak,
        slope = as.numeric(input$slope), ca = as.numeric(input$ca),
        thal = as.numeric(input$thal)
      )

      pred <- as.data.frame(h2o.predict(best_model, as.h2o(new_data)))
      result <- as.character(pred$predict[1])

      if (result == "HEART DISEASE") {
        div(style = "text-align:center; padding:30px;",
            h2("⚠️ High Risk!", style = "color:#E74C3C;"),
            p("This patient shows signs of heart disease.", style = "font-size:16px;"))
      } else {
        div(style = "text-align:center; padding:30px;",
            h2("✅ Low Risk!", style = "color:#2ECC71;"),
            p("No significant risk indicators found.", style = "font-size:16px;"))
      }
    })
  })
}

shinyApp(ui, server)