# Rmoji (development version)

- Corrected 69 inaccurate flag emojis and removed a conflicting `Antarctica` entry (#1).
- Added flags for Andorra, Antigua and Barbuda, the Faroe Islands, Martinique and the US Minor Outlying Islands, plus `uk` as a short name for the United Kingdom.
- Added the `poop` emoji (#2).
- `git_emoji()` is now case-insensitive, so `git_emoji("Ghana")` works.
- The `emoji_dict` dataset now contains the full emoji list instead of an old 42-emoji subset.
- Removed duplicate names from `emoji_dict`.
- The RStudio addin "Insert Emoji by Name" now prompts for the name instead of failing.

# Rmoji 0.1.0

## New features
- Initial release of Rmoji 🎉
- Search emoji with `emoji_search()`
- View emoji dictionary with `emoji_dict()`
- Insert emoji into clipboard with `insert_emoji()`
- Shiny add-in: `insert_emoji_shiny()` for inserting emojis via GUI

## Improvements
- Clean and minimal UI in the shiny add-in
- Shiny addin has now updated to insert emoji and stop shiny without wasting time to click insert emoji button and clossing shiny app mannualy by clicking ❌ 
