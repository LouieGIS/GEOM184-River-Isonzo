#################################################################
## Global.R
## GEOM184 - Practical 6
#################################################################

# 1. Load large wood, river and bridge data
lw_points <- st_read("LW.shp")
river <- st_read("RiverIsonzo.shp")
bridges <- st_read("BridgesIsonzo.shp")
# 2. Load proposed large wood catchers
woodcatchers <- st_read("Woodcatchers.shp")
woodcatchers <- st_transform(woodcatchers, 4326)

# Convert spatial data to CRS 4326
lw_points <- st_transform(lw_points, 4326)
river <- st_transform(river, 4326)
bridges <- st_transform(bridges, 4326)


# 2. Load large wood clusters
clusters <- st_read("clustering.shp")
clusters <- st_transform(clusters, 4326)

num_clusters <- length(unique(clusters$CLUSTER_ID))

pal_clusters <- colorFactor(
  palette = colorRampPalette(brewer.pal(12, "Paired"))(num_clusters),
  domain = clusters$CLUSTER_ID
)


# 3. Load nearest distance lines
distances <- st_read("DistancetoHubs/distancetobridges.gpkg")
distances <- st_transform(distances, 4326)


# 4. Load heatmap raster
heatmap <- rast("heatmap.tif")
heatmap <- project(heatmap, crs(river))

# Reduce raster resolution
heatmap <- aggregate(heatmap, fact = 2)

pal_heatmap <- colorNumeric(
  palette = "inferno",
  domain = na.omit(values(heatmap)),
  na.color = "transparent"
)


# 5. Load aspect raster
aspect <- rast("Outputs/Aspect.tif")
aspect <- project(aspect, crs(river))

# Reduce raster resolution
aspect <- aggregate(aspect, fact = 2)

pal_aspect <- colorNumeric(
  palette = "viridis",
  domain = na.omit(values(aspect)),
  na.color = "transparent"
)


# 6. Load tree cover raster
tree_cover <- rast("Outputs/Tree_Cover_Isonzo.tif")
tree_cover <- project(tree_cover, crs(river))

# Reduce raster resolution
tree_cover <- aggregate(tree_cover, fact = 2)

pal_tree_cover <- colorNumeric(
  palette = "Greens",
  domain = na.omit(values(tree_cover)),
  na.color = "transparent"
)

