#' Get an emoji as text, for inline R code
#'
#' Returns the emoji itself, so it can be used in inline R code in R Markdown
#' and Quarto documents, in plot titles, in \pkg{shiny} apps or in
#' \code{\link{paste}}. It works in any R session, with or without RStudio.
#'
#' In a document, write \verb{`r Rmoji::inline_emoji("poop")`} in the middle of a sentence.
#'
#' @param name One or more emoji names (case-insensitive). A single name can also
#'   be written without quotes, such as \code{inline_emoji(poop)}. If a text
#'   variable with that name exists, its value is used instead.
#'
#' @return A character vector of emojis. If a name is not found, the error
#'   suggests similar names.
#' @export
#'
#' @examples
#' inline_emoji("poop")
#' inline_emoji(poop)
#' inline_emoji(c("fire", "South Korea"))
#' paste("Great work", inline_emoji("party_popper"))
inline_emoji <- function(name) {
  name <- emoji_name(substitute(name), parent.frame())
  unlist(git_emoji(name), use.names = FALSE)
}

# Allow a single unquoted name: a symbol stands for itself unless it is a
# variable holding text. Other objects do not count, because some share a name
# with an emoji (for example the function `cat` and the dataset `rock`).
emoji_name <- function(expr, env) {
  if (is.symbol(expr) && nzchar(as.character(expr))) {
    symbol <- as.character(expr)
    value <- get0(symbol, envir = env, ifnotfound = NULL)
    return(if (is.character(value)) value else symbol)
  }
  eval(expr, env)
}
