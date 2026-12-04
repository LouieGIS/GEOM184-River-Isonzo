#################################################################
## Practical 6 for GEOM184 - Open Source GIS ##
## 05/11/2026 ##
## Creating a ShinyApp ##
## UI.R ##
## code by Diego Panici (d.panici@exeter.ac.uk) ##
#################################################################
ui <- navbarPage(
  "Instream large wood on the River Isonzo",
  id = "nav",
  tabPanel(
    "Map",
    leafletOutput("map", height = "700px")
  )
)

