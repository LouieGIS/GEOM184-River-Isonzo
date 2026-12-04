server <- function(input, output, session) {
  
  # Create the map
  output$map <- renderLeaflet({
    
    leaflet() %>%
      setView(lng = 13.533545, lat = 45.850065, zoom = 11) %>%
      addProviderTiles(providers$OpenStreetMap) %>%
      
      # River
      addPolylines(
        data = river,
        color = "blue",
        weight = 2,
        opacity = 0.8,
        group = "River"
      ) %>%
      
      # Nearest distance lines
      addPolylines(
        data = distances,
        color = "black",
        opacity = 0.8,
        group = "Nearest distances"
      ) %>%
      
      # Heatmap
      addRasterImage(
        heatmap,
        colors = pal_heatmap,
        opacity = 0.7,
        group = "Heatmap",
        maxBytes = 10 * 1024 * 1024
      ) %>%
      
      # Aspect
      addRasterImage(
        aspect,
        colors = pal_aspect,
        opacity = 0.7,
        group = "Aspect",
        maxBytes = 10 * 1024 * 1024
      ) %>%
      
      # Tree cover
      addRasterImage(
        tree_cover,
        colors = pal_tree_cover,
        opacity = 0.7,
        group = "Tree Cover",
        maxBytes = 10 * 1024 * 1024
      )
    
  })
  
  
  # Add interactive vector layers
  observe({
    
    leafletProxy("map") %>%
      clearMarkers() %>%
      
      # Large wood clusters
      addCircleMarkers(
        data = clusters,
        fillColor = ~pal_clusters(CLUSTER_ID),
        color = "black",
        weight = 1,
        radius = 5,
        fillOpacity = 0.7,
        popup = ~paste(
          "<b>Large wood type:</b>", LW_Type,
          "<br><b>Cluster ID:</b>", CLUSTER_ID,
          "<br><b>Cluster size:</b>", CLUSTER_SI
        ),
        group = "Large Wood"
      ) %>%
      
      # Bridges
      addCircleMarkers(
        data = bridges,
        color = "black",
        weight = 1,
        radius = 3,
        popup = ~paste(
          "<b>Bridge name:</b>", Name
        ),
        group = "Bridges"
      ) %>%
      
      # Large wood catchers
      addMarkers(
        data = woodcatchers,
        popup = ~paste(
          "<b>Large wood catcher</b>",
          "<br><b>Catcher ID:</b>", id
        ),
        group = "Wood Catchers"
      ) %>%
      
      # Layer controls
      addLayersControl(
        baseGroups = c("OpenStreetMap"),
        overlayGroups = c(
          "River",
          "Nearest distances",
          "Large Wood",
          "Bridges",
          "Wood Catchers",
          "Heatmap",
          "Aspect",
          "Tree Cover"
        ),
        options = layersControlOptions(collapsed = FALSE)
      )
    
  })
  
}
