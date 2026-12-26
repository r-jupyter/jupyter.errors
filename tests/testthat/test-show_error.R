test_that("show_error() shows a caught error, and the code goes on", {
  kernel <- local_kernel()
  value <- withVisible(tryCatch(stop("boom"), error = show_error))
  expect_false(value$visible)
  expect_s3_class(value$value, "simpleError")

  outputs <- kernel$outputs()
  expect_length(outputs, 1L)
  panel <- outputs[[1]]$data[[errors_mime_type]]
  expect_identical(panel$version, 1L)
  expect_identical(panel$evalue, "boom")
  # No error output comes with it, for the extension to hide.
  expect_true(outputs[[1]]$metadata[[errors_mime_type]]$standalone)
  # Caught: not the last error that ended a cell.
  expect_null(the$last_error)
})

test_that("outside the kernel, show_error() prints text", {
  expect_snapshot({
    show_error(simpleError("boom", quote(f(x))))
    tryCatch(cli::cli_abort("Can't.", call = NULL), error = show_error)
  })
})

test_that("show_error() needs a condition", {
  expect_snapshot(show_error("boom"), error = TRUE)
})
