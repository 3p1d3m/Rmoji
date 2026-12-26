# Rmoji 0.2.0

- Corrected 69 inaccurate flag emojis and removed a conflicting `Antarctica` entry (#1).
- Added flags for Andorra, Antigua and Barbuda, the Faroe Islands, Martinique and the US Minor Outlying Islands, plus `uk` as a short name for the United Kingdom.
- Added the `poop` emoji (#2).
- `git_emoji()` is now case-insensitive, so `git_emoji("Ghana")` works.
- The `emoji_dict` dataset now contains the full emoji list instead of an old 42-emoji subset.
- Removed duplicate names from `emoji_dict`, and an entry that had no name.
- Country names can now be written with correct spacing, such as `South Korea`, `Sri Lanka` and `Costa Rica`, and by current official names, such as `Eswatini`, `Czechia` and `Cabo Verde`. The old spellings still work.
- The Addins menu now has one entry, "Insert Emoji", which opens the searchable drop-down, so emojis are suggested while you type. It replaces "Insert Emoji Addin", "Shiny Emoji" and "Insert Emoji by Name", which failed. If you had a keyboard shortcut for "Insert Emoji Addin", please assign it again to "Insert Emoji".
- `insert_emoji_addin()` and `emoji_shortcut()` are deprecated, because they do the same as `shiny_emoji()`. They still work, with a warning.
- The drop-down lists each name in one spelling.
- The drop-down shows each emoji next to its name, starts in the search box, and has a Cancel button. Country flags are now shown as flags on Windows too, where they used to appear as letters.
- New function `inline_emoji()` returns an emoji as text, for inline R code in R Markdown and Quarto, such as `` `r Rmoji::inline_emoji("poop")` ``.
- `insert_emoji()` now also works in inline code when a document is rendered, and opens the drop-down when no name is given.
- `git_emoji()`, `inline_emoji()` and `insert_emoji()` suggest similar names when a name is not found.
- Symbols such as `"warning"`, `"sun"` and `"red_heart"` now include the variation selector U+FE0F, so they appear as colored emojis.

# Rmoji 0.1.0

## New features
- Initial release of Rmoji 🎉
- View all emojis with `emoji_list()`
- Insert an emoji at the cursor with `insert_emoji()`
- Get emojis for commit messages with `git_emoji()`
- Shiny add-in: `shiny_emoji()` for inserting emojis via GUI

## Improvements
- Clean and minimal UI in the shiny add-in
- The shiny add-in closes by itself after inserting an emoji
