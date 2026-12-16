# jupyter.errors

The R side of R errors as panels in notebooks of the
[xeus-r](https://github.com/jupyter-xeus/xeus-r) kernel: the message on the
left, the backtrace on the right, shown by the
[jupyterlab-r-errors](https://github.com/r-jupyter/jupyterlab-r-errors)
JupyterLab extension.

> [!NOTE]
> This repository holds the anticipated design. There is no code yet. The
> design is in
> [r-jupyter/roadmap#18](https://github.com/r-jupyter/roadmap/issues/18).

## What stays in the kernel

Panels need no R package. xeus-r builds the structure of each uncaught
error in its error handler, before the stack unwinds, and sends it when the
extension asks for it. jupyter.errors doesn't copy that code: it gets the
same structure through the kernel's API, with the `error_data` capability
([jupyter-xeus/xeus-r#357](https://github.com/jupyter-xeus/xeus-r/pull/357)),
by way of [hera](https://github.com/r-jupyter/hera).

## Anticipated design

- **Tracebacks:** `last_error()` shows the last error's panel again, with
  its full trace.
- **Caught conditions as panels**, for example
  `tryCatch(..., error = show_error)`.
- **Declare itself** as the Errors feature of
  [`jupyter`](https://github.com/r-jupyter/jupyter), with the
  `Config/jupyter/*` fields, so that `jupyter_sitrep()` reports it from
  here rather than from `jupyter` itself.

## License

MIT, see [LICENSE.md](LICENSE.md).
