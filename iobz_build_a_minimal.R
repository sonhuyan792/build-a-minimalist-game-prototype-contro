# iobz_build_a_minimal.R

# Minimalist Game Prototype Controller

# Load required libraries
library(shiny)

# User Interface
ui <- fluidPage(
  # Game title
  h1("Minimalist Game Prototype"),
  
  # Game controls
  div(
    actionButton("left", "Left"),
    actionButton("right", "Right"),
    actionButton("up", "Up"),
    actionButton("down", "Down")
  ),
  
  # Game output
  textOutput("game_output")
)

# Server logic
server <- function(input, output) {
  # Initialize game state
  game_state <- reactiveValues(
    player_x = 0,
    player_y = 0
  )
  
  # Update game state based on user input
  observeEvent(input$left, {
    game_state$player_x <- game_state$player_x - 1
  })
  observeEvent(input$right, {
    game_state$player_x <- game_state$player_x + 1
  })
  observeEvent(input$up, {
    game_state$player_y <- game_state$player_y - 1
  })
  observeEvent(input$down, {
    game_state$player_y <- game_state$player_y + 1
  })
  
  # Render game output
  output$game_output <- renderText({
    paste0("Player position: (", game_state$player_x, ", ", game_state$player_y, ")")
  })
}

# Run the application
shinyApp(ui = ui, server = server)