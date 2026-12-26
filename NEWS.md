# jupyter.errors 0.1.0

First release. It needs hera 1.0.0, and shows panels in the xeus-r 1.0.0 kernel,
in JupyterLab with the
[jupyterlab-r-errors](https://github.com/r-jupyter/jupyterlab-r-errors)
extension. Elsewhere, errors show as text.

* `last_error()` shows the last error that ended a cell again, with its causes and
  the calls that led to it.

* `show_error()` shows an error that code caught, and the code goes on. Give it to
  `tryCatch()`, for example in a loop.
