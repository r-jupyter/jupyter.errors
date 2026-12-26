# jupyter.errors <img src="man/figures/logo.png" align="right" height="139" alt="" />

R errors as panels in notebooks of the
[xeus-r](https://github.com/jupyter-xeus/xeus-r) kernel, from R: the last
error again, and errors that code catches.

**Experimental, and not released yet.** It needs xeus-r 1.0.0 and hera 1.0.0,
which are on conda-forge.

The error that ends a cell shows as a panel without this package: the kernel
gives its structure, and the
[jupyterlab-r-errors](https://github.com/r-jupyter/jupyterlab-r-errors)
JupyterLab extension shows it, the message and its causes on the left, the
backtrace on the right.

The article [Errors as
panels](https://paon.science/jupyter.errors/articles/errors.html) shows them
all.

## The last error, again

```r
library(jupyter.errors)

last_error()
```

shows the panel of the last error that ended a cell, with the calls that led
to it, once the cell has run again or its output is gone. It is known from
when the package is loaded.

![last_error() in JupyterLab: the panel of the error of an earlier cell, with its message and its backtrace](man/figures/last_error.png)

## Errors that code catches

```r
for (file in files) {
  tryCatch(process(file), error = show_error)
}
```

`show_error()` shows the panel of each error, and the loop goes on. The
panel has the calls that led to the error when the error carries them, as
those of `cli::cli_abort()` and `rlang::abort()` do.

Frontends without the extension show text, as does R outside the kernel.

## What stays in the kernel

xeus-r builds the structure of errors, while the calls that led to them are
on the stack. This package gets it through
[`hera::error_data()`](https://github.com/r-jupyter/hera), without a copy of
that code. The design is in
[r-jupyter/roadmap#18](https://github.com/r-jupyter/roadmap/issues/18).

## Installation

```r
pak::pak("r-jupyter/jupyter.errors")
```
