test_that("errors have a text version", {
  expect_snapshot(print(full_error()))
})

test_that("the panel's data has null where R doesn't know", {
  kernel <- local_kernel()
  hera::display(full_error())
  data <- kernel$outputs()[[1]]$data
  expect_named(data, c("text/plain", errors_mime_type))

  panel <- data[[errors_mime_type]]
  cause <- panel$conditions[[2]]
  expect_true("call" %in% names(cause))
  expect_null(cause$call)
  expect_null(cause$location)
  expect_null(panel$frames[[1]]$namespace)
  # Arrays stay arrays, even of one element or none.
  expect_identical(cause$class, list("simpleError"))
  expect_identical(cause$bullets, list())
  expect_identical(
    panel$conditions[[1]]$message[[2]],
    list(text = "x", classes = list("arg"))
  )
})

test_that("the feature declared in DESCRIPTION is the one the code speaks", {
  desc <- utils::packageDescription("jupyter.errors")
  expect_identical(desc[["Config/jupyter/feature"]], "Errors")
  expect_identical(desc[["Config/jupyter/capability"]], errors_capability)
  protocols <- trimws(strsplit(desc[["Config/jupyter/protocols"]], ",")[[1]])
  expect_true(as.character(errors_format_version) %in% protocols)
  expect_identical(desc[["Config/jupyter/extension"]], "jupyterlab-r-errors")
})
