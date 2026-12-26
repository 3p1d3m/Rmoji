simplify_name <- function(x) gsub("[^a-z0-9]", "", tolower(x))

# Emoji names without repeated spellings: of names for the same emoji that differ
# only in spaces or punctuation, the longest is kept ("south korea" rather than
# "southkorea").
distinct_names <- function() {
  all <- names(emoji_dict)
  longest_first <- all[order(-nchar(all))]
  # U+FE0F only selects the colored form of the same emoji
  symbols <- gsub("\uFE0F", "", unlist(emoji_dict[longest_first]), fixed = TRUE)
  keep <- longest_first[!duplicated(paste(simplify_name(longest_first), symbols))]
  all[all %in% keep]
}

# Up to `n` emoji names that look like `name`: near-identical spellings first,
# then names containing it, then other close spellings. Spaces, hyphens and
# other punctuation are ignored, and only one of several spellings that differ
# in nothing else is suggested.
suggest_names <- function(name, n = 3) {
  key <- simplify_name(name)
  if (is.na(key) || !nzchar(key)) {
    return(character(0))
  }

  choices <- distinct_names()
  simple <- simplify_name(choices)

  distance <- drop(utils::adist(key, simple))
  contains <- nchar(key) >= 3 & grepl(key, simple, fixed = TRUE)
  close <- distance <= max(1, ceiling(nchar(key) / 3)) & distance < nchar(key)

  group <- ifelse(distance <= 1, 1, ifelse(contains, 2, 3))
  ranked <- order(group, distance, choices)
  utils::head(choices[ranked[(contains | close)[ranked]]], n)
}

# Error text for names that were not found, with suggestions if there are any
not_found_message <- function(names) {
  lines <- vapply(names, function(name) {
    suggestions <- suggest_names(name)
    if (length(suggestions) == 0) {
      return(name)
    }
    paste0(name, " (did you mean ", paste0('"', suggestions, '"', collapse = ", "), "?)")
  }, character(1))
  paste0("Emoji name(s) not found: ", paste(lines, collapse = "; "))
}
