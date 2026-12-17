# A mock kernel that records errors, as the package does in a real one when
# it is loaded.
local_kernel <- function(..., .env = parent.frame()) {
  kernel <- hera::local_mock_kernel(..., .local_envir = .env)
  errors_record()
  withr::defer(errors_stop(), envir = .env)
  kernel
}

# An error with all that the kernel gives, which the mock simplifies.
full_error <- function() {
  text <- function(text, ...) list(text = text, ...)
  new_jupyter_error(list(
    version = 1L,
    ename = "rlang_error",
    evalue = "Can't use `x`.",
    conditions = list(
      list(
        class = I(c("rlang_error", "error", "condition")),
        call = "outer(x, y = 1)",
        location = NULL,
        message = list(
          text("Can't use "),
          text("x", classes = I("arg")),
          text(" with "),
          text("mean", classes = I("fn")),
          text(".")
        ),
        bullets = list(
          list(type = "info", text = list(text("Some info."))),
          list(type = "text", text = list(text("Unmarked.")))
        ),
        footer = list()
      ),
      list(
        class = I("simpleError"),
        call = NULL,
        location = NULL,
        message = list(text("inner")),
        bullets = list(),
        footer = list()
      )
    ),
    frames = list(
      list(
        call = "outer(x, y = 1)",
        parent = 0L,
        namespace = NA_character_,
        scope = "global",
        visible = TRUE,
        error = FALSE,
        location = list(cell = 3L, line = 2L, column = 1L)
      ),
      list(
        call = "hidden()",
        parent = 1L,
        namespace = "base",
        scope = "::",
        visible = FALSE,
        error = FALSE,
        location = NULL
      ),
      list(
        call = "inner({\n  1\n})",
        parent = 1L,
        namespace = "pkg",
        scope = ":::",
        visible = TRUE,
        error = TRUE,
        location = list(file = "/tmp/script.R", line = 7L, column = 1L)
      )
    ),
    frames_omitted = 0L
  ))
}
