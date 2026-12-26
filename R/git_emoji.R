#' Get emojis for Git commit messages
#'
#' Get emoji(s) for Git commit messages by name.
#'
#' @param name A character vector of emoji names (e.g., \code{"fire"}, \code{"heart"}, or country names). Case-insensitive.
#'
#' @return A named list of emojis. If a name is not found, the error suggests similar names.
#' @export
#'
#' @examples
#' git_emoji("fire")
#' git_emoji(c("fire", "heart"))
#' git_emoji(c("Ethiopia", "UK", "Kenya"))
git_emoji <- function(name) {
  key <- tolower(name)
  missing <- name[!key %in% names(emoji_dict)]

  if (length(missing) > 0) {
    stop(not_found_message(missing))
  }

  return(emoji_dict[key])
}
