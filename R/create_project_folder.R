#' Automatically create folders for a project
#'
#' @description Creates a standard folder structure for a research project in
#'   the working directory of your R session. The following folders are
#'   created:
#'
#'   * `00_raw_data`
#'   * `01_tidy_data`
#'   * `02_r_scripts`
#'   * `03_plots`
#'   * `04_reports`
#'   * `99_other`
#'
#' @details Folders that already exist are left untouched, so it is safe to
#'   run the function more than once. Use [getwd()] to check which folder
#'   your R session is currently working in. If you work with RStudio
#'   projects, this is the folder of your project.
#'
#' @return Called for its side effect of creating folders. Invisibly returns
#'   a character vector with the names of the folders that were created
#'   (empty if all folders already existed).
#' @examples
#' # Create the folders in a temporary directory
#' old_wd <- setwd(tempdir())
#' create_project_folder()
#' setwd(old_wd)
#' @importFrom cli cli_abort cli_inform
#' @export
create_project_folder <- function() {
  dirs <- c(
    "00_raw_data",
    "01_tidy_data",
    "02_r_scripts",
    "03_plots",
    "04_reports",
    "99_other"
  )

  existing <- dirs[dir.exists(dirs)]
  to_create <- setdiff(dirs, existing)

  for (d in to_create) {
    dir.create(d, showWarnings = FALSE)
  }

  failed <- to_create[!dir.exists(to_create)]
  created <- setdiff(to_create, failed)

  if (length(failed) > 0) {
    cli::cli_abort(c(
      "Could not create {length(failed)} folder{?s} in {.path {getwd()}}: {.file {failed}}.",
      "i" = "Check that you have permission to write to this folder."
    ))
  }

  if (length(created) > 0) {
    cli::cli_inform(c(
      "v" = "Created {length(created)} folder{?s} in {.path {getwd()}}:",
      purrr::set_names(created, rep("*", length(created)))
    ))
  }

  if (length(existing) > 0) {
    cli::cli_inform(c(
      "i" = "{length(existing)} folder{?s} already existed and {?was/were} left untouched: {.file {existing}}."
    ))
  }

  invisible(created)
}
