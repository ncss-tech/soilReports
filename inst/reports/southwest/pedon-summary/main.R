

##
## TODO: 
## 3. use PO-logistic regression for horizon probability depth-functions
## 4. on component reports, use textural triangle density plot 
## 5. coallate TODO items from local_functions.R
## 6. generalize functions, move to sharpshootR package

## Notes:
## 1. pedons must be defined in report-rules
## 2. pedons must have WGS84 coordinates


# Load rmarkdown
library(rmarkdown)
  
## reports
# Avoid using setwd(); use an explicit output directory and write outputs there
output_dir <- if (exists("output_dir")) output_dir else file.path(getwd(), "report_output")
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

comp <- 'Nedsgulch'
path <- file.path(output_dir, 'reports')
dir.create(path, recursive = TRUE, showWarnings = FALSE)
filename <- file.path(path, paste0(comp, '.html'))

save(comp, file=file.path(output_dir,'this.component.Rda'))
render('component-report.Rmd', output_format='html_vignette', output_file=filename, quiet = TRUE, clean=TRUE)


## generate component reports, one for each with gen hz rules
source('report-rules.R')
# iterate over components with gen hz rules and make reports
for(comp in names(gen.hz.rules)) {
	filename <- paste(gsub(' ', '_', comp), '.html', sep='')
	save(comp, file='this.component.Rda')
	render('component-report.Rmd', output_format='html_vignette', output_file=filename, quiet=TRUE, clean=TRUE)
}

