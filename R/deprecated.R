#' Deprecated functions
#'
#' These functions open the same drop-down as \code{\link{shiny_emoji}}. They
#' still work, but give a warning and will be removed in a future version. Use
#' \code{shiny_emoji()} instead.
#'
#' @param test_input An emoji name. If supplied, the matching emoji is returned
#'   and the drop-down is not opened. Use \code{\link{inline_emoji}} instead.
#' @return The chosen emoji, or \code{NULL} if none was chosen.
#' @name Rmoji-deprecated
#' @keywords internal
NULL

#' @rdname Rmoji-deprecated
#' @export
insert_emoji_addin <- function(test_input = NULL) {
  if (!is.null(test_input)) {
    .Deprecated("inline_emoji")
    return(emoji_dict[[tolower(test_input)]])
  }
  .Deprecated("shiny_emoji")
  shiny_emoji()
}

#' @rdname Rmoji-deprecated
#' @export
emoji_shortcut <- function() {
  .Deprecated("shiny_emoji")
  shiny_emoji()
}
