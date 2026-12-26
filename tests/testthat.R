# This file is part of the standard setup for testthat.
# It is recommended that you do not modify it.
#
# Where should you do additional test configuration?
# Learn more about the roles of various files in:
# * https://r-pkgs.org/testing-design.html#sec-tests-files-overview
# * https://testthat.r-lib.org/articles/special-files.html

library(testthat)
library(Rmoji)
library(mockery)
library(shiny)

test_that("insert_emoji returns correct emoji for valid keyword", {
  mockery::stub(insert_emoji, "rstudioapi::insertText", function(text) NULL)
  expect_equal(insert_emoji("smile"), "😄")
  expect_equal(insert_emoji("heart"), "❤️")
})

test_that("insert_emoji handles unknown keywords gracefully", {
  mockery::stub(insert_emoji, "rstudioapi::insertText", function(text) NULL)
  expect_equal(insert_emoji("unknown_keyword", default = "❓"), "❓")
})

test_that("insert_emoji handles case-insensitive input", {
  mockery::stub(insert_emoji, "rstudioapi::insertText", function(text) NULL)
  expect_equal(insert_emoji("Smile"), "😄")
  expect_equal(insert_emoji("HEART"), "❤️")
})

test_that("insert_emoji throws error when no default provided", {
  mockery::stub(insert_emoji, "rstudioapi::insertText", function(text) NULL)
  expect_error(insert_emoji("nonexistent"))
})

test_that("git_emoji returns accurate flag emojis", {
  expected_flags <- c(
    `burkina faso` = "\U1F1E7\U1F1EB",
    drcongo = "\U1F1E8\U1F1E9",
    `western sahara` = "\U1F1EA\U1F1ED",
    ghana = "\U1F1EC\U1F1ED",
    mauritania = "\U1F1F2\U1F1F7",
    namibia = "\U1F1F3\U1F1E6",
    rwanda = "\U1F1F7\U1F1FC",
    senegal = "\U1F1F8\U1F1F3",
    togo = "\U1F1F9\U1F1EC",
    antarctica = "\U1F1E6\U1F1F6",
    bonaire = "\U1F1E7\U1F1F6",
    `dominican republic` = "\U1F1E9\U1F1F4",
    `french guiana` = "\U1F1EC\U1F1EB",
    `saint martin` = "\U1F1F2\U1F1EB",
    mexico = "\U1F1F2\U1F1FD",
    nicaragua = "\U1F1F3\U1F1EE",
    peru = "\U1F1F5\U1F1EA",
    `saint pierre and miquelon` = "\U1F1F5\U1F1F2",
    puertorico = "\U1F1F5\U1F1F7",
    paraguay = "\U1F1F5\U1F1FE",
    afghanistan = "\U1F1E6\U1F1EB",
    indonesia = "\U1F1EE\U1F1E9",
    kyrgyzstan = "\U1F1F0\U1F1EC",
    laos = "\U1F1F1\U1F1E6",
    lebanon = "\U1F1F1\U1F1E7",
    maldives = "\U1F1F2\U1F1FB",
    philippines = "\U1F1F5\U1F1ED",
    qatar = "\U1F1F6\U1F1E6",
    thailand = "\U1F1F9\U1F1ED",
    germany = "\U1F1E9\U1F1EA",
    georgia = "\U1F1EC\U1F1EA",
    gibraltar = "\U1F1EC\U1F1EE",
    hungary = "\U1F1ED\U1F1FA",
    ireland = "\U1F1EE\U1F1EA",
    jersey = "\U1F1EF\U1F1EA",
    liechtenstein = "\U1F1F1\U1F1EE",
    luxembourg = "\U1F1F1\U1F1FA",
    montenegro = "\U1F1F2\U1F1EA",
    sweden = "\U1F1F8\U1F1EA",
    england = "\U1F3F4\UE0067\UE0062\UE0065\UE006E\UE0067\UE007F",
    scotland = "\U1F3F4\UE0067\UE0062\UE0073\UE0063\UE0074\UE007F",
    wales = "\U1F3F4\UE0067\UE0062\UE0077\UE006C\UE0073\UE007F",
    australia = "\U1F1E6\U1F1FA",
    `bouvet island` = "\U1F1E7\U1F1FB",
    `cocos keeling islands` = "\U1F1E8\U1F1E8",
    `cook islands` = "\U1F1E8\U1F1F0",
    diegogarcia = "\U1F1E9\U1F1EC",
    fiji = "\U1F1EB\U1F1EF",
    `federated states of micronesia` = "\U1F1EB\U1F1F2",
    greenland = "\U1F1EC\U1F1F1",
    `south georgia and south sandwich islands` = "\U1F1EC\U1F1F8",
    guam = "\U1F1EC\U1F1FA",
    `heard and mcdonald islands` = "\U1F1ED\U1F1F2",
    canaryislands = "\U1F1EE\U1F1E8",
    `marshall islands` = "\U1F1F2\U1F1ED",
    `northern mariana islands` = "\U1F1F2\U1F1F5",
    `new caledonia` = "\U1F1F3\U1F1E8",
    `norfolk island` = "\U1F1F3\U1F1EB",
    niue = "\U1F1F3\U1F1FA",
    `french polynesia` = "\U1F1F5\U1F1EB",
    reunion = "\U1F1F7\U1F1EA",
    solomonislands = "\U1F1F8\U1F1E7",
    sainthelena = "\U1F1F8\U1F1ED",
    svalbard = "\U1F1F8\U1F1EF",
    `saotome and principe` = "\U1F1F8\U1F1F9",
    `tristanda cunha` = "\U1F1F9\U1F1E6",
    `french southern and antarctic lands` = "\U1F1F9\U1F1EB",
    tuvalu = "\U1F1F9\U1F1FB",
    `wallis and futuna` = "\U1F1FC\U1F1EB",
    samoa = "\U1F1FC\U1F1F8"
  )

  for (country in names(expected_flags)) {
    expect_equal(
      git_emoji(country),
      stats::setNames(list(expected_flags[[country]]), country)
    )
  }
})

test_that("git_emoji is case-insensitive", {
  expect_equal(git_emoji("Ghana"), git_emoji("ghana"))
  expect_equal(names(git_emoji(c("Ethiopia", "UK", "Kenya"))), c("ethiopia", "uk", "kenya"))
  expect_error(git_emoji(c("Ghana", "Nowhere")), "Nowhere")
})

test_that("previously missing flags are available", {
  expect_equal(git_emoji("andorra")[[1]], "\U1F1E6\U1F1E9")
  expect_equal(git_emoji("antigua and barbuda")[[1]], "\U1F1E6\U1F1EC")
  expect_equal(git_emoji("faroe islands")[[1]], "\U1F1EB\U1F1F4")
  expect_equal(git_emoji("martinique")[[1]], "\U1F1F2\U1F1F6")
  expect_equal(git_emoji("united states minor outlying islands")[[1]], "\U1F1FA\U1F1F2")
  expect_equal(git_emoji("uk")[[1]], git_emoji("united kingdom")[[1]])
})

test_that("emoji_dict names are unique and the dataset matches the master list", {
  master <- utils::getFromNamespace("emoji_dict", "Rmoji")
  expect_equal(anyDuplicated(names(master)), 0L)
  expect_true(all(nzchar(names(master))))

  # If this fails, rebuild the dataset from the package root:
  # source("R/emoji_masterlist.R"); save(emoji_dict, file = "data/emoji_dict.rda", version = 2, compress = "bzip2")
  env <- new.env()
  utils::data("emoji_dict", package = "Rmoji", envir = env)
  expect_equal(env$emoji_dict, master)
})

test_that("poop emoji is available", {
  expect_equal(git_emoji("poop")[[1]], "\U1F4A9")
})

test_that("symbols that default to text style ask for emoji style", {
  # U+FE0F makes the sequence fully-qualified in Unicode's emoji-test.txt
  expect_identical(inline_emoji("warning"), "\u26A0\uFE0F")
  expect_identical(inline_emoji("sun"), "\u2600\uFE0F")
  expect_identical(inline_emoji("airplane"), "\U0001F6E9\uFE0F")
  expect_identical(inline_emoji("red_heart"), inline_emoji("red heart"))
  # emoji style by default
  expect_identical(inline_emoji("fire"), "\U0001F525")
})

test_that("every RStudio addin can be called without arguments", {
  addins <- read.dcf(system.file("rstudio", "addins.dcf", package = "Rmoji"))
  expect_equal(unname(addins[, "Name"]), "Insert Emoji")
  # RStudio shows only one addin per function
  expect_equal(anyDuplicated(addins[, "Binding"]), 0L)
  for (binding in addins[, "Binding"]) {
    args <- formals(utils::getFromNamespace(binding, "Rmoji"))
    required <- vapply(args, function(a) identical(a, quote(expr = )), logical(1))
    expect_false(any(required), label = paste(binding, "has a required argument"))
  }
})

# Flag emoji for a two-letter country code
flag <- function(code) intToUtf8(utf8ToInt(code) - utf8ToInt("A") + 0x1F1E6)

test_that("country names with correct spelling give the right flag", {
  codes <- c(
    `canary islands` = "IC",
    `costa rica` = "CR",
    `diego garcia` = "DG",
    `dr congo` = "CD",
    `el salvador` = "SV",
    `isle of man` = "IM",
    `north korea` = "KP",
    `pitcairn islands` = "PN",
    `puerto rico` = "PR",
    `saint helena` = "SH",
    `saint kitts and nevis` = "KN",
    `san marino` = "SM",
    `sao tome and principe` = "ST",
    `solomon islands` = "SB",
    `south korea` = "KR",
    `sri lanka` = "LK",
    `timor leste` = "TL",
    `tristan da cunha` = "TA",
    `vatican city` = "VA",
    `bosnia and herzegovina` = "BA",
    `brunei darussalam` = "BN",
    `cabo verde` = "CV",
    `cocos (keeling) islands` = "CC",
    `cote d'ivoire` = "CI",
    `czechia` = "CZ",
    `democratic republic of the congo` = "CD",
    `eswatini` = "SZ",
    `french southern territories` = "TF",
    `guinea-bissau` = "GW",
    `heard island and mcdonald islands` = "HM",
    `holy see` = "VA",
    `micronesia` = "FM",
    `pitcairn` = "PN",
    `republic of the congo` = "CG",
    `russian federation` = "RU",
    `south georgia and the south sandwich islands` = "GS",
    `svalbard and jan mayen` = "SJ",
    `timor-leste` = "TL",
    `turkiye` = "TR",
    `turks and caicos islands` = "TC",
    `uae` = "AE",
    `usa` = "US"
  )
  for (country in names(codes)) {
    expect_identical(git_emoji(country)[[1]], flag(codes[[country]]), label = country)
  }
  expect_identical(git_emoji("South Korea")[[1]], flag("KR"))
  expect_identical(inline_emoji("Sri Lanka"), flag("LK"))
})

test_that("the original spellings of country names still work", {
  old <- c(
    "canaryislands",
    "costarica",
    "diegogarcia",
    "drcongo",
    "elsalvador",
    "isleofman",
    "northkorea",
    "pitcairnislands",
    "puertorico",
    "sainthelena",
    "saintkitts and nevis",
    "sanmarino",
    "saotome and principe",
    "solomonislands",
    "southkorea",
    "srilanka",
    "timorleste",
    "tristanda cunha",
    "vaticancity",
    "swaziland",
    "turkey"
  )
  expect_true(all(old %in% names(git_emoji(old))))
})

test_that("the drop-down offers every emoji", {
  choices <- utils::getFromNamespace("emoji_choices", "Rmoji")()
  dict <- utils::getFromNamespace("emoji_dict", "Rmoji")
  plain <- function(x) unique(gsub("\uFE0F", "", unlist(x), fixed = TRUE))
  expect_setequal(plain(dict[choices]), plain(dict))
  expect_true("\U1F4A9 poop" %in% names(choices))
  # one spelling per name
  expect_true("south korea" %in% choices)
  expect_false("southkorea" %in% choices)
  # different emojis with similar names are both listed
  expect_true(all(c("checkmark", "check_mark") %in% choices))
})

test_that("the drop-down inserts the chosen emoji", {
  server <- utils::getFromNamespace("emoji_picker_server", "Rmoji")
  inserted <- NULL
  mockery::stub(server, "shinyjs::runjs", NULL)
  mockery::stub(server, "rstudioapi::insertText", function(text) inserted <<- c(inserted, text))
  shiny::testServer(server, {
    session$setInputs(emoji_select = "", insert_button = 1)
    expect_null(inserted)
    session$setInputs(emoji_select = "south korea")
    expect_equal(output$emoji_preview, flag("KR"))
    session$setInputs(insert_button = 2)
    expect_equal(inserted, flag("KR"))
  })
})

test_that("mistyped names give suggestions", {
  expect_error(git_emoji("Kenia"), "did you mean \"kenya\"", fixed = TRUE)
  expect_error(git_emoji(c("fire", "Etiopia")), "\"ethiopia\"", fixed = TRUE)
  expect_error(insert_emoji("piza"), "\"pizza\"", fixed = TRUE)
  expect_error(git_emoji("korea"), "\"north korea\", \"south korea\"")
  expect_error(git_emoji("hart"), "did you mean \"heart\"", fixed = TRUE)
  expect_error(git_emoji("smlie"), "\"smile\"", fixed = TRUE)
  expect_error(git_emoji("qqqqqqqq"), "not found: qqqqqqqq$")
  expect_error(git_emoji(""), "not found")
  expect_error(git_emoji(NA_character_), "not found")
})

test_that("inline_emoji returns plain text for inline code", {
  expect_identical(inline_emoji("poop"), "\U1F4A9")
  expect_identical(inline_emoji("Poop"), "\U1F4A9")
  expect_identical(inline_emoji(c("poop", "South Korea")), c("\U1F4A9", flag("KR")))
  expect_error(inline_emoji("poope"), "did you mean \"poop\"", fixed = TRUE)
})

test_that("emoji names can be written without quotes", {
  expect_identical(inline_emoji(poop), "\U1F4A9")
  expect_identical(inline_emoji(Poop), "\U1F4A9")
  expect_identical(inline_emoji(cat), "\U1F431")
  expect_identical(inline_emoji(rock), "\U1FAA8")
  expect_error(inline_emoji(Poope), "did you mean \"poop\"", fixed = TRUE)
  mine <- "poop"
  expect_identical(inline_emoji(mine), "\U1F4A9")
  wrapper <- function(x) inline_emoji(x)
  expect_identical(wrapper("poop"), "\U1F4A9")
  expect_error(inline_emoji(), "missing")
})

test_that("insert_emoji returns the emoji while a document is rendered", {
  old <- options(knitr.in.progress = TRUE)
  on.exit(options(old))
  mockery::stub(insert_emoji, "rstudioapi::insertText", function(text) stop("no editor"))
  expect_identical(withVisible(insert_emoji(Poop)), list(value = "\U1F4A9", visible = TRUE))
  expect_identical(insert_emoji("zzzzzz", default = "?"), "?")
})

test_that("the flag font for the drop-down is installed", {
  expect_true(file.exists(system.file("fonts", "TwemojiCountryFlags.woff2", package = "Rmoji")))
  ui <- utils::getFromNamespace("emoji_picker_ui", "Rmoji")()
  expect_match(as.character(ui), "Rmoji Flags", fixed = TRUE)
})

test_that("every function is documented", {
  topics <- readRDS(system.file("help", "aliases.rds", package = "Rmoji"))
  expect_setequal(setdiff(c(getNamespaceExports("Rmoji"), "emoji_dict"), names(topics)), character(0))
})

test_that("deprecated functions still work and point to the new ones", {
  mockery::stub(insert_emoji_addin, "shiny_emoji", "\U1F4A9")
  mockery::stub(emoji_shortcut, "shiny_emoji", "\U1F4A9")
  expect_warning(a <- insert_emoji_addin(), "shiny_emoji")
  expect_warning(b <- emoji_shortcut(), "shiny_emoji")
  expect_warning(d <- insert_emoji_addin("smile"), "inline_emoji")
  expect_equal(c(a, b, d), c("\U1F4A9", "\U1F4A9", "\U1F604"))
})

test_that("shiny_emoji explains itself outside RStudio", {
  mockery::stub(shiny_emoji, "rstudioapi::isAvailable", FALSE)
  expect_error(shiny_emoji(), "requires RStudio")
})

test_that("insert_emoji without a name opens the drop-down", {
  mockery::stub(insert_emoji, "shiny_emoji", "\U1F525")
  expect_identical(withVisible(insert_emoji()), list(value = "\U1F525", visible = FALSE))
  old <- options(knitr.in.progress = TRUE)
  on.exit(options(old))
  expect_error(insert_emoji(), "needs an emoji name")
})
