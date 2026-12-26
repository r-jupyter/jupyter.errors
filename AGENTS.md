# AGENTS.md

Instructions for coding agents and contributors.

## What this is

The R package `jupyter.errors`: errors as panels, from R, through the
[xeus-r](https://github.com/jupyter-xeus/xeus-r) kernel. The JupyterLab
extension
[jupyterlab-r-errors](https://github.com/r-jupyter/jupyterlab-r-errors)
shows them. Design:
[r-jupyter/roadmap#18](https://github.com/r-jupyter/roadmap/issues/18).

- `R/last_error.R`: `last_error()`, and the handlers that record errors,
  registered when the package is loaded.
- `R/show_error.R`: `show_error()`, for conditions that code caught.
- `vignettes/articles/errors.Rmd`: the article of the website. Its figures are
  the cells of a notebook, in JupyterLab's light and dark themes, at twice the
  pixel density.
- `R/error.R`: the `jupyter_error` class: the structure of an error, shown
  as a panel or as text.

## Build and check

```r
devtools::document()
devtools::test()
devtools::check()
```

Format with [Air](https://posit-dev.github.io/air/) (`air format .`); CI
checks it.

## Invariants

- The kernel builds the structure of errors: no copy of that code here. The
  package gets it with `hera::error_data()`, and uses the kernel only
  through [hera](https://github.com/r-jupyter/hera)'s exported functions.
- The format is specified with the extension, in its
  [design](https://github.com/r-jupyter/jupyterlab-r-errors/blob/main/docs/design.md).
  A field that R doesn't know is `null` in JSON: `json_nulls()` sees to it,
  and the extension refuses data without it.
- Panels of uncaught errors don't need this package. Its handlers only
  observe: they never display, and never change how an error is reported.
- The structure of an uncaught error is made in its handler, while the calls
  that led to it are on the stack. It doesn't keep the condition, nor the
  environments it may hold.
- It must load and work outside a kernel, where errors are text.
- `R (>= 4.6.0)` in DESCRIPTION and the oldest R in
  `.github/workflows/R-CMD-check.yaml` change together.
