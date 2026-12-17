#' Show an error that code caught
#'
#' `show_error()` shows a condition as a panel in the cell's output, as the
#' errors that end a cell are, and the code goes on. Give it to
#' [tryCatch()], for example to report errors in a loop without stopping
#' it.
#'
#' The panel has the calls that led to the error when the condition carries
#' them, as rlang's errors do, such as those of `cli::cli_abort()`. The
#' errors of [stop()] don't.
#'
#' Frontends without the
#' [jupyterlab-r-errors](https://github.com/r-jupyter/jupyterlab-r-errors)
#' extension show text. Outside the xeus-r kernel, the text is printed.
#'
#' @param cnd A condition, usually an error.
#' @returns `cnd`, invisibly.
#'
#' @seealso [last_error()] for the error that ended a cell.
#'
#' @examples
#' for (x in list(1, "a", 3)) {
#'   tryCatch(print(log(x)), error = show_error)
#' }
#' @export
show_error <- function(cnd) {
  if (!inherits(cnd, "condition")) {
    cli::cli_abort(
      "{.arg cnd} must be a condition, not {.obj_type_friendly {cnd}}."
    )
  }
  if (
    hera::xeusr_has_capability("error_data") &&
      hera::xeusr_has_capability("display")
  ) {
    hera::display(new_jupyter_error(hera::error_data(cnd)))
  } else {
    cli::cat_line(rlang::cnd_message(cnd, prefix = TRUE))
  }
  invisible(cnd)
}
