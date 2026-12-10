test_that("ntest(), ntest_by() and vtest() are deprecated in favour of tidycomp", {
  withr::local_options(lifecycle_verbosity = "warning")

  expect_snapshot(res <- ntest(mtcars, mpg))
  expect_snapshot(res <- ntest_by(mtcars, mpg, am))
  expect_snapshot(res <- vtest(mtcars, mpg, am))
})

test_that("the deprecated functions still return results", {
  withr::local_options(lifecycle_verbosity = "quiet")

  expect_s3_class(ntest(mtcars, mpg), "tbl_df")
  expect_s3_class(ntest_by(mtcars, mpg, am), "tbl_df")
  expect_s3_class(vtest(mtcars, mpg, am), "tbl_df")
})
