# app.R
# template borrowed from class GitHub

library(shiny)
library(tidyverse)
library(readxl)
library(sf)
library(bslib)


# The Data ---------------------------------------------------------------------------------------

# Save your cleaned data in app/data/, then delete the # below.
# Yes, you will have cleaned data in two places in your repo.

budget_per_student <- read_csv("data/budget_per_student.csv")

atlantic_town_master <- read_rds("data/atlantic_town_master.rds")

# Benchmark avg. per student in Atlantic County
benchmark_bps <- mean(budget_per_student$per_student_total)


# The UI (what the reader sees) ------------------------------------------------------------------

ui <- fluidPage(
  
  theme = bs_theme(
    base_font = font_google("Google Sans"),
    heading_font = font_google("Google Sans"),
    code_font = font_google("Fira Code")
  ),
  
  titlePanel("Time for school! Making a decision of what Atlantic County schools to apply to."),
  p("For newly certified high school teachers in the Atlantic County region"),
  p("Which high schools should teachers apply to when searching for their first placement, based on starting salary and district budgets?"),

selectInput(inputId = "district", label = "Pick one:", choices = c("Atlantic City", "Buena Regional", "Egg Harbor Twp", "Greater Egg Harbor Reg", "Hammonton Town", "Mainland Regional", "Pleasantville City")),
   
  h3("Figure 1. Budget per student by school district", style = "font-weight: bold"),
  plotOutput(outputId = "fig_1"),
  p("Bar chart displaying budget per student for every school district in Atlantic County. From the NJ Department of Education, 2024. Benchmark of $33407.24 is the average budget per student for all New Jersey school districts."),
  
selectInput(inputId = "salarystep", label = "Pick one:", choices = c("Bachelor's Step 1", "Bachelor's Max Step", "Master's Step 1", "Bachelor's progression", "Master's salary bonus")),
  
  h3("Figure 2. Salary statistics by school district", style = "font-weight: bold"),
  h6("Choose which salary statistic to display on the map. Bachelor's Step 1 is the starting salary for a teacher with a bachelor's degree. Bachelor's Max Step is the maximum salary for a teacher with a bachelor's degree. Master's Step 1 is the starting salary for a teacher with a master's degree. Bachelor's progression measures the net change in salary if a teacher completes the full progression. Master's salary bonus measures the reward given for holding a master's."),
  plotOutput(outputId = "fig_2"),
  p("Map of Atlantic County town boundaries. Shaded by salary amount of corresponding high school school district. Buena Regional and Mainland Regional School Districts do not have published salaries for 2023-2024 school year. Greater Egg Harbor Regional High School District uses 2024-2025 data."),
  
  h3("What this dashboard cannot tell you", style = "font-weight: bold"),
  p("This dashboard only uses three cases for salary: bachelor's degree at Step 1, bachelor's degree at the maximum step, and master's degree after step 1. It does not have the full salary progression for each step, and also does not include information on doctorate degrees. It also does not include other factors that may affect salary, such as additional certifications or extracurricular stipends (like coaching).
    Another important component of the salary progression is time required to progress one step. Generally, it takes one year to get from one step to the next, however this is not guaranteed, and later steps in the progression may take longer than a year. 
    One final important factor may be daily commute, which would be measured by distance from where they are residing. ")
  
)


# The Server (how the figures are made) ----------------------------------------------------------

server <- function(input, output) {
  
  output$fig_1 <- renderPlot({
    
    ggplot(budget_per_student, aes(x = per_student_total, y = fct_reorder(district, per_student_total))) + 
      geom_col(aes(fill = district  == input$district)) + 
      geom_vline(xintercept = benchmark_bps, linetype = "dashed") +
      labs(title = "Budget per student by Atlantic County school district",
           subtitle = "Each school district in Atlantic County is represented by a bar",
           x = "calculated total expenses per student ($)",
           y = "district",
           caption = "Source: NJ Department of Education, Taxpayers' Guide to Education Spending 2023-2024"
      ) +
      theme(legend.position = "none") # hide legend
    
  })
  
  output$fig_2 <- renderPlot({
    
    ggplot(atlantic_town_master) +
      geom_sf(aes(fill = .data[[input$salarystep]]), colour = "white") + 
      geom_sf_text(aes(label = high_school_district), size = 2) +
      scale_fill_gradient(low = "white", high = "green", limits = c(NA,NA)) +
      labs(title = paste(input$salarystep, "for instructional staff by high school"),
           subtitle = "Each shape is a school district in Atlantic County, NJ",
           caption = "Source: Teachers' Education Association agreements across districts, 2023-2025"
      ) +
      theme_void()
    
  })
  
}


# Run the App ------------------------------------------------------------------------------------

shinyApp(ui = ui, server = server)