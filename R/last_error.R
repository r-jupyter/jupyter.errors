#' Show the last error again
#'
#' @description
#' `last_error()` is the last error that ended a cell, with its causes and
#' the calls that led to it. As the value of a cell, it shows as a panel in
#' frontends with the
#' [jupyterlab-r-errors](https://github.com/r-jupyter/jupyterlab-r-errors)
#' extension, and as text in others.
#'
#' It is also there once the cell that failed has run again, or its output
#' was cleared.
#'
#' @details
#' The last error is known from when jupyter.errors is loaded, in the xeus-r
#' kernel. Cells whose code R can't parse count: the error is then R's
#' parse error, which has no calls. Errors that code catches don't: show
#' them with [show_error()].
#'
#' rlang has a `last_error()` too, which knows rlang's errors only, such as
#' those of `cli::cli_abort()`.
#'
#' @returns An object of class `jupyter_error`, a list with the structure of
#'   the error that [hera::error_data()] describes, or `NULL`, invisibly,
#'   with a message, when there was no error.
#'
#' @examples
#' last_error()
#' @export
last_error <- function() {
  if (is.null(the$last_error)) {
    cli::cli_inform(c(
      i = if (is_recording()) {
        "No error has ended a cell since {.pkg jupyter.errors} was loaded."
      } else {
        "The last error is only known in the xeus-r kernel, 1.0.0 or later."
      }
    ))
    return(invisible())
  }
  the$last_error
}

is_recording <- function() {
  hera::xeusr_has_capability("error_data") &&
    hera::xeusr_has_capability("uncaught_error")
}

# Records errors from now on. The structure is made in the handler, while
# the calls that led to the error are on the stack.
errors_record <- function() {
  errors_stop()
  if (!is_recording()) {
    return(invisible())
  }
  the$stop <- list(
    hera::on_uncaught_error(function(cnd) {
      the$last_error <- if (inherits(cnd, "xeusr_parse_error")) {
        parse_error(cnd)
      } else {
        new_jupyter_error(hera::error_data(cnd))
      }
    })
  )
  invisible()
}

errors_stop <- function() {
  for (stop_handler in the$stop) {
    stop_handler()
  }
  the$stop <- NULL
  the$last_error <- NULL
  invisible()
}

# The kernel signals the error of a cell that R can't parse with the class
# xeusr_parse_error. Its call is the kernel's, to parse(): it says nothing
# about the cell.
parse_error <- function(cnd) {
  cnd["call"] <- list(NULL)
  new_jupyter_error(hera::error_data(cnd))
}
