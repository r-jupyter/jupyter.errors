# last_error() is the last error that ended a cell

    Code
      error
    Output
      Error in `f()`:
      ! second

# without an error, last_error() says why

    Code
      expect_null(last_error())
    Message
      i The last error is only known in the xeus-r kernel, 1.0.0 or later.

---

    Code
      expect_null(last_error())
    Message
      i No error has ended a cell since jupyter.errors was loaded.

