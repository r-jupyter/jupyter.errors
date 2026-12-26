# jupyter.errors (development version)

# jupyter.errors 0.1.0

First release: R errors as panels in Jupyter notebooks, for xeus-r 1.0.0 and
hera 1.0.0. It needs R 4.6.0 or later. JupyterLab shows the panels with the
[jupyterlab-r-errors](https://github.com/r-jupyter/jupyterlab-r-errors)
extension; elsewhere, errors show as text.

* `last_error()` shows the last error that ended a cell again, with its causes
  and the calls that led to it.

* `show_error()` shows an error that code catches, as in
  `tryCatch(expr, error = show_error)`, and the code goes on.
