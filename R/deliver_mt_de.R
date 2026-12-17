#' @export
pb_deliver_paper.mt_de <- function(x, verbose = NULL, pb, ...) {

  # updates progress bar
  pb_tick(x, verbose, pb)

  # raw html is stored in column content_raw
  html <- rvest::read_html(x$content_raw)

  json_ld <- html %>%
    rvest::html_elements("script[type='application/ld+json']") %>%
    rvest::html_text() %>%
    lapply(function(j) tryCatch(jsonlite::fromJSON(j), error = function(e) NULL))
  json_ld <- Filter(function(j) identical(j$`@type`, "NewsArticle"), json_ld)
  json_ld <- if (length(json_ld) > 0) json_ld[[1]] else list()

  # datetime
  datetime <- html %>%
    rvest::html_element(".article-published time") %>%
    rvest::html_attr("datetime")
  if (is.na(datetime) && !is.null(json_ld$datePublished)) {
    datetime <- json_ld$datePublished
  }
  datetime <- lubridate::as_datetime(datetime, tz = "Europe/Berlin")

  # headline
  headline <- html %>%
    html_search(
      selectors = c("h1.article-title", "[property='og:title']"),
      attributes = c("text", "content"),
      all = FALSE
    )

  # author
  author <- html %>%
    rvest::html_elements(".article-authors .article-author") %>%
    rvest::html_text2()
  if (length(author) == 0 && !is.null(json_ld$author$name)) {
    author <- json_ld$author$name
  }
  author <- toString(unique(author))

  # text
  text <- html %>%
    rvest::html_elements(".article-inner-text > div > p, .article-inner-text > div > h2") %>%
    rvest::html_text2()
  if (length(text) == 0 && !is.null(json_ld$articleBody)) {
    text <- paste0("<div>", json_ld$articleBody, "</div>") %>%
      rvest::read_html() %>%
      rvest::html_text2()
  }
  text <- text[nzchar(trimws(text))] %>%
    paste(collapse = "\n")

  # the helper function safely creates a named list from objects
  s_n_list(
    datetime,
    author,
    headline,
    text
  )

}
