---
name: test-report
description: 'Use when you need to test or render a soilReports R Markdown report locally. Automates the reportInit cycle, dummy data setup, and rmarkdown::render to verify HTML output without polluting the package source.'
argument-hint: 'Name of the report to test (e.g. southwest/mu-comparison)'
---
# Local Report Testing Workflow

## When to Use
- You've modified an existing report template (e.g., `report.Rmd`, `custom.R`, `config.R`) under `inst/reports/`.
- You want to verify that the report compiles correctly without errors after edits.
- The user requests to "test the report" or "run a test render".

## Procedure
1. **Identify the Report:** Ensure you have the `reportName` (e.g., `southwest/mu-comparison`).
2. **Initialize locally:** Create a temporary test directory out of the way (e.g., `test-render-<reportName>/`).
3. **Copy Template:** Execute R command: `soilReports::reportInit(reportName='<reportName>', outputDir='<test-dir>')` to extract the template into the test directory.
4. **Configure Data (If required):**
   - Review the local test copy's `config.R`. 
   - Point the data paths to example datasets if the user has provided them, or leverage existing test directories like `lrutest/` or `misc/` if applicable.
5. **Render Report:** 
   - Execute the R terminal command: `Rscript -e "rmarkdown::render('<test-dir>/report.Rmd', envir=new.env())"`
6. **Verify Output:** 
   - Check the terminal execution output for knitting errors, warnings, or missing dependencies. 
   - Verify that an HTML document is successfully produced at `<test-dir>/report.html`.
7. **Cleanup (Optional):** Inform the user about the test results and ask if the test directories should be deleted.
