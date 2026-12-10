# Automatically create folders for a project

Creates a standard folder structure for a research project in the
working directory of your R session. The following folders are created:

- `00_raw_data`

- `01_tidy_data`

- `02_r_scripts`

- `03_plots`

- `04_reports`

- `99_other`

## Usage

``` r
create_project_folder()
```

## Value

Called for its side effect of creating folders. Invisibly returns a
character vector with the names of the folders that were created (empty
if all folders already existed).

## Details

Folders that already exist are left untouched, so it is safe to run the
function more than once. Use
[`getwd()`](https://rdrr.io/r/base/getwd.html) to check which folder
your R session is currently working in. If you work with RStudio
projects, this is the folder of your project.

## Examples

``` r
# Create the folders in a temporary directory
old_wd <- setwd(tempdir())
create_project_folder()
#> ✔ Created 6 folders in /tmp/RtmpWPN0dl:
#> • 00_raw_data
#> • 01_tidy_data
#> • 02_r_scripts
#> • 03_plots
#> • 04_reports
#> • 99_other
setwd(old_wd)
```
