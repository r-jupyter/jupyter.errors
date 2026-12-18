test_that("last_error() is the last error that ended a cell", {
  kernel <- local_kernel()
  kernel$uncaught_error(simpleError("first"))
  kernel$uncaught_error(simpleError("second", quote(f(x))))
  error <- last_error()
  expect_s3_class(error, "jupyter_error")
  expect_identical(error$evalue, "second")
  expect_snapshot(error)
})

test_that("a cell that R can't parse is the last error", {
  kernel <- local_kernel()
  kernel$uncaught_error(simpleError("first"))
  cnd <- tryCatch(parse(text = "1 +* 2"), error = identity)
  class(cnd) <- c("xeusr_parse_error", class(cnd))
  kernel$uncaught_error(cnd)
  error <- last_error()
  expect_match(error$evalue, "unexpected '*'", fixed = TRUE)
  expect_null(error$conditions[[1]]$call)
})

test_that("without an error, last_error() says why", {
  errors_stop()
  expect_snapshot(expect_null(last_error()))
  local_kernel()
  expect_snapshot(expect_null(last_error()))
})

test_that("a kernel without the capabilities records nothing", {
  local_kernel(capabilities = c("display", "uncaught_error"))
  expect_null(the$stop)
})
