# The structure of an error, as the kernel gives it (hera::error_data()), in
# version 1 of the format of jupyterlab-r-errors, which shows it as a panel.
errors_mime_type <- "application/vnd.r-jupyter.error+json"
errors_capability <- "r-jupyter.errors"
errors_format_version <- 1L

new_jupyter_error <- function(data) {
  structure(data, class = "jupyter_error")
}

#' @export
print.jupyter_error <- function(x, ...) {
  cli::cat_line(format(x))
  invisible(x)
}

# The error as rlang shows errors in a console: each condition of the chain,
# then the backtrace.
#' @export
format.jupyter_error <- function(x, ...) {
  conditions <- lapply(seq_along(x$conditions), function(i) {
    format_condition(x$conditions[[i]], cause = i > 1L)
  })
  c(unlist(conditions), format_frames(x$frames, x$frames_omitted))
}

format_condition <- function(condition, cause = FALSE) {
  header <- if (cause) "Caused by error" else "Error"
  if (!is.null(condition$call)) {
    header <- paste0(header, " in `", call_name(condition$call), "`")
  }
  c(
    paste0(header, ":"),
    paste("!", spans_text(condition$message)),
    format_bullets(condition$bullets),
    format_bullets(condition$footer)
  )
}

# The function of a call, as rlang names it: f() for f(x, y). Other calls
# are kept, on one line.
call_name <- function(call) {
  name <- regmatches(
    call,
    regexpr(
      "^([A-Za-z.][A-Za-z0-9._]*:::?)?[A-Za-z.][A-Za-z0-9._]*(?=\\()",
      call,
      perl = TRUE
    )
  )
  if (length(name)) paste0(name, "()") else first_line(call)
}

first_line <- function(call) {
  lines <- strsplit(call, "\n", fixed = TRUE)[[1]]
  if (length(lines) > 1L) paste(trimws(lines[[1]], "right"), "...") else call
}

spans_text <- function(spans) {
  paste(
    vapply(spans, function(span) decorate(span), character(1)),
    collapse = ""
  )
}

# cli's decorations, which tell code from words in plain text. The data has
# the raw values.
decorate <- function(span) {
  class <- if (length(span$classes)) {
    span$classes[[length(span$classes)]]
  } else {
    ""
  }
  switch(
    class,
    arg = ,
    code = ,
    envvar = ,
    run = ,
    var = paste0("`", span$text, "`"),
    fn = ,
    fun = paste0("`", span$text, "()`"),
    cls = ,
    type = paste0("<", span$text, ">"),
    span$text
  )
}

format_bullets <- function(bullets) {
  symbols <- c(
    info = cli::symbol$info,
    cross = cli::symbol$cross,
    tick = cli::symbol$tick,
    bullet = cli::symbol$bullet,
    warning = "!",
    arrow = cli::symbol$arrow_right,
    indent = " "
  )
  vapply(
    bullets,
    function(bullet) {
      text <- spans_text(bullet$text)
      if (bullet$type %in% names(symbols)) {
        paste(symbols[[bullet$type]], text)
      } else {
        text
      }
    },
    character(1)
  )
}

format_frames <- function(frames, omitted = 0L) {
  visible <- vapply(frames, function(f) isTRUE(f$visible), logical(1))
  frames <- frames[visible]
  if (length(frames) == 0L) {
    return(character())
  }
  lines <- vapply(frames, format_frame, character(1))
  c(
    "Backtrace:",
    paste0(
      " ",
      format(paste0(seq_along(lines), "."), justify = "right"),
      " ",
      lines
    ),
    if (isTRUE(omitted > 0L)) sprintf(" (%d frames omitted)", omitted)
  )
}

format_frame <- function(frame) {
  call <- first_line(frame$call)
  scope <- if (is.null(frame$scope)) NA else frame$scope
  namespace <- if (is.null(frame$namespace)) NA else frame$namespace
  if (!is.na(namespace) && !grepl("::", call, fixed = TRUE)) {
    if (scope %in% c("::", ":::")) {
      call <- paste0(namespace, scope, call)
    } else if (scope %in% "local") {
      call <- paste(namespace, "(local)", call)
    }
  }
  paste0(call, format_location(frame$location))
}

format_location <- function(location) {
  if (is.null(location)) {
    ""
  } else if (!is.null(location$cell)) {
    sprintf(" (In [%d], line %d)", location$cell, location$line)
  } else {
    sprintf(" (%s:%d)", basename(location$file), location$line)
  }
}

#' @exportS3Method hera::mime_types
mime_types.jupyter_error <- function(x) {
  c("text/plain", errors_mime_type)
}

#' @exportS3Method hera::mime_bundle
mime_bundle.jupyter_error <- function(
  x,
  mimetypes = hera::mime_types(x),
  ...
) {
  data <- list()
  metadata <- list()
  if ("text/plain" %in% mimetypes) {
    data[["text/plain"]] <- paste(cli::ansi_strip(format(x)), collapse = "\n")
  }
  if (errors_mime_type %in% mimetypes) {
    data[[errors_mime_type]] <- json_nulls(unclass(x))
    # The kernel's own panels replace the error output that comes with them.
    # These come with none: the extension leaves what follows them alone, also
    # an error with the same message.
    metadata[[errors_mime_type]] <- list(standalone = TRUE)
  }
  list(data = data, metadata = metadata)
}

# The format has null where R doesn't know, such as the call of an error
# without one. The kernel writes NA as null in displayed data, and NULL in a
# list as {}, which the extension refuses.
json_nulls <- function(x) {
  if (is.null(x)) {
    NA
  } else if (is.list(x)) {
    x[] <- lapply(x, json_nulls)
    x
  } else {
    x
  }
}
