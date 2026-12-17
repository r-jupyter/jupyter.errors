# outside the kernel, show_error() prints text

    Code
      show_error(simpleError("boom", quote(f(x))))
    Output
      Error in `f()`:
      ! boom
    Code
      tryCatch(cli::cli_abort("Can't.", call = NULL), error = show_error)
    Output
      Error:
      ! Can't.

# show_error() needs a condition

    Code
      show_error("boom")
    Condition
      Error in `show_error()`:
      ! `cnd` must be a condition, not a string.

