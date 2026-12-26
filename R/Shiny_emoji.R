#' Searchable emoji drop-down for RStudio
#'
#' Opens a small window with a searchable drop-down of all emojis. Matching
#' emojis are suggested while you type. The one you choose is inserted at the
#' cursor position in the active R script, R Markdown or Quarto document.
#'
#' Run it with \code{shiny_emoji()} or choose "Insert Emoji" from the RStudio
#' Addins menu. To use a keyboard shortcut, go to Tools, Modify Keyboard
#' Shortcuts in RStudio and assign one to "Insert Emoji".
#'
#' @return The inserted emoji, invisibly, or \code{NULL} if nothing was chosen.
#' @export
#' @importFrom shiny fluidPage titlePanel selectizeInput verbatimTextOutput actionButton
#' @importFrom shiny renderText observeEvent req runGadget dialogViewer stopApp
#' @importFrom shinyjs useShinyjs runjs
#' @importFrom rstudioapi insertText
#'
#' @examples
#' if (interactive()) {
#'   shiny_emoji()
#' }
shiny_emoji <- function() {
  if (!rstudioapi::isAvailable()) {
    stop("shiny_emoji() requires RStudio. Use inline_emoji() to get an emoji by name.")
  }
  emoji <- shiny::runGadget(
    emoji_picker_ui(),
    emoji_picker_server,
    viewer = shiny::dialogViewer("Insert Emoji"),
    stopOnCancel = FALSE
  )
  invisible(emoji)
}

# Drop-down choices, shown as "emoji name"
emoji_choices <- function() {
  choices <- distinct_names()
  names(choices) <- paste(unlist(emoji_dict[choices]), choices)
  choices
}

# Windows has no pictures for country flags and shows letters instead, so the
# drop-down brings its own font for them. All other text keeps its usual font.
flag_font_css <- function() {
  font <- system.file("fonts", package = "Rmoji")
  if (!nzchar(font)) {
    return(NULL)
  }
  shiny::addResourcePath("rmoji-fonts", font)
  shiny::tags$style(shiny::HTML("
    @font-face {
      font-family: 'Rmoji Flags';
      src: url('rmoji-fonts/TwemojiCountryFlags.woff2') format('woff2');
      unicode-range: U+1F1E6-1F1FF, U+1F3F4, U+E0062-E007F;
    }
    body, .selectize-input, .selectize-input input, .selectize-dropdown {
      font-family: 'Rmoji Flags', 'Helvetica Neue', Helvetica, Arial, sans-serif;
    }
    #emoji_preview {
      font-family: 'Rmoji Flags', Menlo, Consolas, monospace;
      font-size: 28px;
    }
  "))
}

emoji_picker_ui <- function() {
  shiny::fluidPage(
    flag_font_css(),
    shinyjs::useShinyjs(),
    shiny::titlePanel("Insert Emoji"),
    shiny::selectizeInput(
      inputId = "emoji_select",
      label = "Search for an emoji:",
      choices = c("", emoji_choices()),
      options = list(placeholder = "Type to search...", maxOptions = 1000)
    ),
    shiny::verbatimTextOutput("emoji_preview"),
    shiny::actionButton("insert_button", "Insert Emoji"),
    shiny::actionButton("cancel_button", "Cancel")
  )
}

emoji_picker_server <- function(input, output, session) {
  output$emoji_preview <- shiny::renderText({
    shiny::req(input$emoji_select)
    emoji_dict[[input$emoji_select]]
  })

  shiny::observeEvent(input$insert_button, {
    shiny::req(input$emoji_select)
    emoji <- emoji_dict[[input$emoji_select]]
    rstudioapi::insertText(text = emoji)
    shiny::stopApp(emoji)
  })

  shiny::observeEvent(input$cancel_button, shiny::stopApp(NULL))

  # Start in the search box. Enter picks the highlighted suggestion, and Enter
  # again inserts it. Buttons already react to Enter themselves.
  shinyjs::runjs("
    $('#emoji_select')[0].selectize.focus();
    $(document).on('keypress', function(e) {
      if (e.which == 13 && !$(e.target).is('button')) {
        $('#insert_button').click();
      }
    });
  ")
}
