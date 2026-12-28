# jupyter.errors <img src="man/figures/logo.png" align="right" height="139" alt="" />

R errors as panels in notebooks of the
[xeus-r](https://github.com/jupyter-xeus/xeus-r) kernel, and the last
error again, from R.

The error that ends a cell shows as a panel without this package: the kernel
gives its structure, and the
[jupyterlab-r-errors](https://github.com/r-jupyter/jupyterlab-r-errors)
JupyterLab extension shows it, the message and its causes on the left, the
backtrace on the right.

The article [Errors as
panels](https://paon.science/jupyter.errors/articles/errors.html) shows
them.

## The last error, again

```r
library(jupyter.errors)

last_error()
```

shows the panel of the last error that ended a cell, with the calls that led
to it, once the cell has run again or its output is gone. It is known from
when the package is loaded.

![last_error() in JupyterLab: the panel of the error of an earlier cell, with its message and its backtrace](man/figures/last_error.png)

Frontends without the extension show text, as does R outside the kernel.

## What stays in the kernel

xeus-r builds the structure of errors, while the calls that led to them are
on the stack. This package gets it through
[`hera::error_data()`](https://github.com/r-jupyter/hera), without a copy of
that code. The design is in
[r-jupyter/roadmap#18](https://github.com/r-jupyter/roadmap/issues/18).

## Installation

jupyter.errors is on conda-forge, as `r-jupyter.errors`, and so is the
JupyterLab extension that shows the panels, `jupyterlab-r-errors`. With
[Pixi](https://pixi.sh), in a project that uses conda-forge:

```bash
pixi add xeus-r jupyterlab r-jupyter.errors jupyterlab-r-errors
```

or with conda:

```bash
conda install -c conda-forge xeus-r jupyterlab r-jupyter.errors jupyterlab-r-errors
```

For the development version, from R:

```r
pak::pak("r-jupyter/jupyter.errors")
```

It needs xeus-r 1.0.0 and hera 1.0.0, or later.

In [JupyterLite](https://jupyterlite.readthedocs.io), both come from
conda-forge too: add `r-jupyter.errors` to the environment of the kernel, and
install `jupyterlab-r-errors` where you build the site.
[r-jupyter/notebooks](https://github.com/r-jupyter/notebooks/blob/main/1.0.0/pixi.toml)
is an example.
