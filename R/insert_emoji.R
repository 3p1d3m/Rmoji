#' Insert an emoji at the cursor
#'
#' Inserts an emoji by name at the cursor position of the RStudio document.
#' Without a name, it opens the searchable drop-down from
#' \code{\link{shiny_emoji}}, which suggests emojis while you type.
#'
#' In inline R code or a code chunk of an R Markdown or Quarto document, it
#' returns the emoji when the document is rendered, like \code{\link{inline_emoji}}.
#'
#' @param name The name of the emoji (case-insensitive). It can also be written
#'   without quotes, such as \code{insert_emoji(smile)}. Leave it out to search
#'   in the drop-down.
#' @param default A default emoji to use if the name is not found.
#'
#' @return The emoji used, invisibly unless a document is being rendered.
#' @export
#'
#' @examples
#' if (interactive()) {
#'   insert_emoji("smile")
#'   insert_emoji() # search in the drop-down
#'   insert_emoji("notarealemoji", default = "?")
#' }
insert_emoji <- function(name, default = NULL) {
  if (missing(name)) {
    if (isTRUE(getOption("knitr.in.progress"))) {
      stop("insert_emoji() needs an emoji name when a document is rendered.")
    }
    return(invisible(shiny_emoji()))
  }
  name <- tolower(emoji_name(substitute(name), parent.frame()))
  if (name %in% names(emoji_dict)) {
    emoji <- emoji_dict[[name]]
  } else if (!is.null(default)) {
    emoji <- default
  } else {
    stop(not_found_message(name))
  }

  # While a document is rendered there is no cursor to insert at
  if (isTRUE(getOption("knitr.in.progress"))) {
    return(emoji)
  }
  rstudioapi::insertText(text = emoji)
  invisible(emoji)
}
