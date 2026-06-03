# soilReports AI Agent Instructions

This document provides essential knowledge for AI coding agents to be immediately productive in the `soilReports` codebase.

## Project Overview
`soilReports` is an R package "container" designed to accommodate the maintenance, documentation, and distribution of R-based reporting tools (leveraging R Markdown). 
The package organizes these reports, allowing users to easily initialize, copy, configure, and knit them on their local machines. 

## Codebase Architecture
- **R package code**: Helper functions for the package live in `R/` (e.g., `listReports.R`, `reportInit.R`, `reportSetup.R`).
- **Reports**: Stored under `inst/reports/` and categorized by region/scope (e.g., `national`, `northcentral`, `southwest`).
- **Example data**: Scripts or test data in `misc/` or `lrutest/`.
- **Tests**: Standard testthat tests are located in `tests/testthat/`.

## Working with Reports (Focus: southwest/mu-comparison)
Reports are R Markdown templates built to extract and summarize raster/vector data. When asked to modify or add features to the `southwest/mu-comparison` report (or similar reports), pay attention to the following component files in `inst/reports/southwest/mu-comparison/`:

- **`report.Rmd`**: The main R Markdown template. Any display changes, markdown text, or new visualization chunks go here.
- **`config.R`**: Configuration template. Defines input data paths (rasters, polygons) and parameters. Raster data must be GDAL-compatible, not ESRI FGDB.
- **`custom.R`**: Report-specific R functions. If you need to write complex data manipulation or plotting code for the report, put it here and call it from `report.Rmd`.
- **`categorical_definitions.R`**: Metadata/color mapping for categorical raster data.
- **`setup.R`**: Installs missing dependencies required by the report.

### Development Workflow for Reports
When users want to test changes to the report:
1. They generally use the helper tool `reportInit("southwest/mu-comparison", "output_folder")` locally instead of testing within the `inst/reports/` tree directly, or they test within an example directory (like `lrutest/`).
2. Changes to report templates must be made under `inst/reports/` so they propagate clearly when the R package is rebuilt.

## Build/Test Commands
This is a standard R package using `devtools` and `roxygen2`.
- **Test**: `Rscript -e "devtools::test()"`
- **Document**: `Rscript -e "devtools::document()"`
- **Check**: `R CMD check` or `Rscript -e "devtools::check()"`

## Important Conventions
- Always append updates to `changes.txt` and `NEWS.md` when modifying an existing report. 
- Ensure that raster reading and processing in reports uses methods compatible with current R spatial ecosystems (`terra`/`sf`), or conforms to existing package usage like `raster`/`sp` if legacy code is still present in that report template. Check imports or `custom.R` to see what is currently utilized.
- Link instead of embed: For further instructions, point users to standard workflow documentation within the repo.
