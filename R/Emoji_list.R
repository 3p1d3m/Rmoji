#' Print all available emojis
#'
#' Prints every emoji name with its emoji in the console.
#'
#' @return No return value, called to print the list.
#' @export
#'
#' @examples
#' emoji_list()
#'
emoji_list <- function() {
  cat("Available Emojis in Rmoji\n\n")
  for (name in names(emoji_dict)) {
    cat(sprintf("%-15s %s\n", name, emoji_dict[[name]]))
  }
}

