# Configuration for Map Unit Comparison Report

##  Raster Data Sources ----

# Replace raster file paths as needed. Local file paths are recommended for efficient sampling and extraction.
#
#   You can comment out any data sources you wish to exclude from the summary.
#
#   When making edits, ensure that:
#    - there are no trailing commas after the last item in each list 
#    - file extensions are correct and are for the data file itself (i.e. .tif not .tif.aux.xml)
raster.list <- list(
  continuous = list(
    `Mean Annual Air Temperature (degrees C)` = "D:/Geodata/project_data/MUSum_PRISM/final_MAAT_800m.tif",
    `Mean Annual Precipitation (mm)` = "D:/Geodata/project_data/MUSum_PRISM/final_MAP_mm_800m.tif",
    `Effective Precipitation (mm)` = "D:/Geodata/project_data/MUSum_PRISM/effective_precipitation_800m.tif",
    `Frost-Free Days` = "D:/Geodata/project_data/MUSum_PRISM/ffd_50_pct_800m.tif",
    `Growing Degree Days (degrees C)` = "D:/Geodata/project_data/MUSum_PRISM/gdd_mean_800m.tif",
    `Elevation (m)` = "D:/Geodata/project_data/MUSum_30m_SSR2/DEM_30m_SSR2.tif",
    `Slope Gradient (%)` = "D:/Geodata/project_data/MUSum_30m_SSR2/Slope_30m_SSR2.tif",
    `NLCD Impervious Surface (%)` = "D:/Geodata/project_data/nlcd_impervious_2011_cropped.tif"
  ),
  categorical = list(
    `Geomorphon Landforms` = "D:/Geodata/project_data/MUSum_Geomorphon/forms30_region2.tif",
    `Curvature Classes` = "D:/Geodata/project_data/MUSum_Curvature/curvature_classes_30_class_region2.tif",
    `NLCD (2011)` = "D:/Geodata/project_data/nlcd_2011_cropped.tif"
  ),
  circular = list(
    `Slope Aspect (degrees)` = "D:/Geodata/project_data/MUSum_30m_SSR2/Aspect_30m_SSR2.tif"
  )
)

## Map unit (polygon) data source ----

# For file geodatabase, specify mu.dsn as path to the .gdb folder and mu.layer as the layer name within the GDB
# For shapefile, specify mu.dsn as path to parent folder and mu.layer as the shapefile name (without .shp extension)
mu.dsn <- "D:/path/to/PlayaMapUnits.gdb"
mu.layer <- "PlayaMapUnits"
mu.set <- c("9901", "9902", "9903", "9904", "9905")
mu.col <- "musym"

### Optional: hierarchy for summary groups ----
# - Format: named list(parent_group = c(child_group_or_mapunit, ...)).
# - If mu.hierarchy is NULL and mu.include.all.group is FALSE, summaries are made for individual mapunits only
mu.hierarchy <- list(
  subgroup_1 = c("9901", "9902"),
  subgroup_2 = c("9903", "9904", "9905")
)
mu.group.all.name <- "all"
mu.summary.col <- "musym_group"
mu.include.all.group <- TRUE

## Sampling Parameters ----
pts.per.acre <- 0.01
cache.samples <- FALSE

## Summary and Output Parameters ----
p.quantiles <- c(0, 0.01, 0.05, 0.1, 0.25, 0.5, 0.75, 0.9, 0.95, 0.99, 1)
correct.sample.size <- FALSE

## Display Parameters ----
interactive.map <- FALSE
scaleDensityCurves <- TRUE