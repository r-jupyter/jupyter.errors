# errors have a text version

    Code
      print(full_error())
    Output
      Error in `outer()`:
      ! Can't use `x` with `mean()`.
      i Some info.
      Unmarked.
      Caused by error:
      ! inner
      Backtrace:
       1. outer(x, y = 1) (In [3], line 2)
       2. pkg:::inner({ ... (script.R:7)

