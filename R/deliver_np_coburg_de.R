#' @export
pb_deliver_paper.np_coburg_de <- function(x, verbose = NULL, pb, ...) {

  # updates progress bar
  pb_tick(x, verbose, pb)

  # raw html is stored in column content_raw
  html <- rvest::read_html(x$content_raw)

  json_txt <- html %>%
    rvest::html_elements("script[type='application/ld+json']") %>%
    rvest::html_text() %>%
    purrr::keep(~ grepl("NewsArticle", .x))
  json_df <- if (length(json_txt) > 0) jsonlite::fromJSON(json_txt[1]) else list()

  # datetime
  datetime <- html %>%
    rvest::html_element(".article-header [itemprop='datePublished']") %>%
    rvest::html_attr("content")
  datetime <- if (!is.na(datetime)) {
    lubridate::as_datetime(datetime, tz = "Europe/Berlin")
  } else if (length(json_df$datePublished) > 0) {
    lubridate::as_datetime(json_df$datePublished)
  }

  # headline
  headline <- html %>%
    html_search(
      selectors = c(".article-header .article-headline", "[property='og:title']"),
      attributes = c("text", "content"),
      all = FALSE
    )

  # author
  author <- json_df$author$name
  if (length(author) == 0) {
    author <- html %>%
      rvest::html_elements(".article-header [itemprop='author']") %>%
      rvest::html_text2()
  }
  author <- toString(author)
  if (!nzchar(trimws(author))) {
    author <- NA
  }

  # text
  text <- html %>%
    rvest::html_elements(".intro-text p, .article-text p, .article-text h2") %>%
    rvest::html_text2() %>%
    paste(collapse = "\n")

  # the helper function safely creates a named list from objects
  s_n_list(
    datetime,
    author,
    headline,
    text
  )

}
