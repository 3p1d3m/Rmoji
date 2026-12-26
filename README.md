# ![](inst/images/package_logo.png)

The **Rmoji** package makes it easy to insert emojis 😎 into your R scripts, R Markdown, Quarto documents and your shiny dashboards and websites. It’s a fun and expressive way to enhance your code, reports, and git commits!

# 🚀 Installation

To install the released version from CRAN:

``` r
install.packages("Rmoji")
```

To install the development version from your local folder or GitHub:

``` r

# From local (path in your computer after downloading the development version)

 devtools::install("path/to/Rmoji") 

# From GitHub 

 devtools::install_github("3p1d3m/Rmoji")
```

# ✨ Features

| Function | What it does |
|----------------------------|--------------------------------------------|
| `inline_emoji("fire")` | Returns an emoji as text, for inline R code, plot titles, `paste()` and shiny apps |
| `insert_emoji("fire")` | Inserts an emoji at the cursor. Without a name, `insert_emoji()` opens the drop-down |
| `shiny_emoji()` | Opens a searchable drop-down and inserts your choice at the cursor |
| `git_emoji("bug")` | Gets one or more emojis for Git commit messages |
| `emoji_list()` | Prints all emoji names with their emojis |

The dataset `emoji_dict` holds all names and emojis. The RStudio Addins menu has one entry, `Insert Emoji`, which opens the drop-down.

Names are not case-sensitive. If you mistype one, the error suggests similar names.

# 🔧 Example Usage

``` r
library(Rmoji)

insert_emoji("star")
⭐
insert_emoji("cake")
🍰
git_emoji("gift")
🎁

emoji_list() # show all emojis

check           ✅
cross           ❌
warning         ⚠️
info            ℹ️
question        ❓
stop            🛑
...
```

# ✍️ Inline R code

Use `inline_emoji()` in the middle of a sentence in R Markdown or Quarto:

``` md
This analysis is on fire `r Rmoji::inline_emoji("fire")`
```

A single name can also be written without quotes, as in `inline_emoji(fire)`. Names with spaces need quotes, as in `inline_emoji("South Korea")`. If you mistype a name, the error suggests similar ones.

Windows has no pictures for country flags, so RStudio, Word, Chrome and Edge show letters there, such as KR for South Korea. The flag itself is correct and shows on other systems. The drop-down shows real flags everywhere.

In Quarto, inline R code only runs if the document has an R code chunk or `engine: knitr` in its header.

# ⌨️ Drop-down and keyboard shortcut 🎉

With about 800 emojis, the names can be hard to remember. In RStudio, choose `Insert Emoji` from the Addins menu to open a searchable drop-down. Start typing a name, press Enter to pick a suggestion, and press Enter again to insert the emoji at the cursor.

To open it with a keyboard shortcut, go to `Tools` > `Modify Keyboard Shortcuts`, search for `Insert Emoji` and press the keys you want. Mine is `Cmd + E`.

You can also print all the names in the console with `emoji_list()`.

![](inst/images/shiny_example.png)

# 💻🔧 Adding the Emoji to Your Commit Message

Now, you can include the emoji in your Git commit message. Here’s an example of how to make a commit in Git, using the system() function to execute Git commands directly from R console:

``` r
system("git status") # to check the git status 

system("git add {file}")  # Replace with your file name

system("git add -A") # To add all changes at once, less recommended

bug_emoji <- git_emoji("bug") # the emoji you want in the message

commit_message <- paste("Fixed the issue with user authentication", bug_emoji)

system(paste("git commit -m", shQuote(commit_message)))
```

## Pushing the Commit to GitHub

If you want to push the commit to your GitHub repository, you can do so by executing the following command from R:

``` r
# Push the commit to the remote repository

system("git push origin main")  # Replace "main" with your branch if different
```

![](inst/images/git_example.png)

If you wanted to put them all together as well

``` r
system("git add {Path/..} && git commit -m 'update' && git push") # replace the path with yours
```

# 🧠 About

This package is developed by **Berhe Etsay Tesfay** with the inspiration of the 🤰 moment. Stress, Smile, Hope, Pain, celebration etc all are the shuffles during 🤰.

# 📂Citation

To cite the {Rmoji} package in publications, use: Tesfay, BE. (2025). {Rmoji}: A package for inserting emojis in RStudio. R package version 0.2.0. Available at: <https://github.com/3p1d3m/Rmoji>

🥲 can I be cited though❓ I ’m an emoji 😄
