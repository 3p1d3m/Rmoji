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

test_that("insert_emoji_addin returns correct emoji for valid input", {
  expect_equal(insert_emoji_addin("smile"), "😄")
  expect_equal(insert_emoji_addin("heart"), "❤️")
})

test_that("insert_emoji_addin returns NULL for invalid input", {
  expect_null(insert_emoji_addin("not_a_real_emoji"))
  expect_null(insert_emoji_addin(""))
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

  # If this fails, rebuild the dataset from the package root:
  # source("R/emoji_masterlist.R"); save(emoji_dict, file = "data/emoji_dict.rda", version = 2, compress = "bzip2")
  env <- new.env()
  utils::data("emoji_dict", package = "Rmoji", envir = env)
  expect_equal(env$emoji_dict, master)
})

test_that("poop emoji is available", {
  expect_equal(git_emoji("poop")[[1]], "\U1F4A9")
})

test_that("insert_emoji_addin returns NULL when the prompt is canceled", {
  mockery::stub(insert_emoji_addin, "rstudioapi::isAvailable", TRUE)
  mockery::stub(insert_emoji_addin, "rstudioapi::showPrompt", NULL)
  expect_message(result <- insert_emoji_addin(), "no emoji selected")
  expect_null(result)
})

test_that("every RStudio addin can be called without arguments", {
  addins <- read.dcf(system.file("rstudio", "addins.dcf", package = "Rmoji"))
  for (binding in addins[, "Binding"]) {
    args <- formals(utils::getFromNamespace(binding, "Rmoji"))
    required <- vapply(args, function(a) identical(a, quote(expr = )), logical(1))
    expect_false(any(required), label = paste(binding, "has a required argument"))
  }
})
