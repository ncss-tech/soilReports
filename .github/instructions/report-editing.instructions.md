---
description: "Use when editing report templates, markdown files, configuration files, or custom R functions for reports in soilReports."
name: "Report Editing Guidelines"
applyTo: ["inst/reports/**/report.Rmd", "inst/reports/**/custom.R", "inst/reports/**/config.R"]
---
# Report Editing Guidelines

When you modify existing report components (like `report.Rmd`, `custom.R`, or `config.R`) under `inst/reports/`, abide by the following conventions:

1. **Record your changes:** 
   - ALWAYS append a brief note describing the modification to the `changes.txt` file located in the same report directory.
   - Summarize the change in the package-level `NEWS.md` file if the modification introduces a substantial new feature or fixes a bug.

2. **Testing workflow:**
   - Instead of testing edits directly within `inst/reports/`, the updated report should be evaluated locally using sample data.
   - Example local test: initialize the report in a temporary test directory via `soilReports::reportInit("<report-name>", outputDir="<test-dir>")`, then run `rmarkdown::render()` on the cloned `report.Rmd`.

3. **Data access standards (terra / sf):**
   - R spatial data access should generally favor `terra`, `sf`, or `stars`. 
   - Observe existing packages loaded to see if legacy `sp`/`raster` use is desired for backward compatibility, but favor modern packages for any *new* functions.

4. **Paths are relative:**
   - Inside report templates like `report.Rmd` and `custom.R`, always use relative paths for reading/writing data based off the report directory. This is because users will copy the report folder to their local machine and work within it.