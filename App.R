#################################################################
## Practical 6 - Creating a Shiny App
## app.R
#################################################################

# Load packages
library(shiny)
library(leaflet)
library(sf)
library(raster)
library(ggplot2)
library(ggiraph)
library(RColorBrewer)
library(terra)
library(leafem)

# Set maximum upload size
options(shiny.maxRequestSize = 1000 * 1024^2)

# Load global data
source("Global.R")

# Load UI
source("UI.R")

# Load server
source("Server.R")

# Run application
shinyApp(ui = ui, server = server)

