#' @keywords internal
"_PACKAGE"

# State of the package: the last error, and the functions that stop the
# handlers.
the <- new.env(parent = emptyenv())

.onLoad <- function(libname, pkgname) {
  errors_record()
}

.onUnload <- function(libpath) {
  errors_stop()
}
