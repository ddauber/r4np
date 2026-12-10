dirs <- c(
  "00_raw_data",
  "01_tidy_data",
  "02_r_scripts",
  "03_plots",
  "04_reports",
  "99_other"
)

test_that("create_project_folder creates all directories", {
  withr::local_dir(withr::local_tempdir())

  expect_message(created <- create_project_folder(), "Created 6 folders")

  expect_true(all(dir.exists(dirs)))
  expect_identical(created, dirs)
})

test_that("create_project_folder leaves existing directories alone", {
  withr::local_dir(withr::local_tempdir())
  dir.create("00_raw_data")
  writeLines("keep me", file.path("00_raw_data", "data.csv"))

  expect_message(
    expect_message(created <- create_project_folder(), "Created 5 folders"),
    "1 folder already existed"
  )

  expect_identical(created, dirs[-1])
  expect_true(file.exists(file.path("00_raw_data", "data.csv")))
})

test_that("create_project_folder does not claim to create anything on a rerun", {
  withr::local_dir(withr::local_tempdir())
  suppressMessages(create_project_folder())

  msgs <- testthat::capture_messages(created <- create_project_folder())

  expect_length(created, 0)
  expect_false(any(grepl("Created", msgs)))
  expect_true(any(grepl("6 folders already existed", msgs)))
})
