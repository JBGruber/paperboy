#' @export
pb_deliver_paper.mittelhessen_de <- function(x, verbose = NULL, pb, ...) {

  # updates progress bar
  pb_tick(x, verbose, pb)

  # raw html is stored in column content_raw
  html <- rvest::read_html(x$content_raw)
  xml2::xml_remove(xml2::xml_find_all(html, "//comment()"))
  xml2::xml_remove(rvest::html_elements(html, ".storylineShortTitle"))

  json_txt <- rvest::html_elements(html, "script[type='application/ld+json']") %>%
    rvest::html_text()
  json_txt <- json_txt[grepl("NewsArticle", json_txt, fixed = TRUE)]
  json <- if (length(json_txt) > 0) {
    tryCatch(jsonlite::fromJSON(json_txt[1]), error = function(e) list())
  } else {
    list()
  }

  # datetime
  datetime <- json$datePublished
  if (is.null(datetime)) {
    datetime <- html %>%
      rvest::html_element("[name='cXenseParse:publishtime']") %>%
      rvest::html_attr("content")
  }
  datetime <- lubridate::as_datetime(datetime)

  # headline
  headline <- html %>%
    html_search(
      selectors = c("[property='og:title']", "h1.articleHeader__headline"),
      attributes = c("content", "text")
    )

  # author
  author <- json$author$name
  if (is.null(author)) {
    author <- html %>%
      rvest::html_elements("[name='cXenseParse:author']") %>%
      rvest::html_attr("content")
  }
  author <- toString(unique(trimws(author)))

  # text
  text <- html %>%
    rvest::html_elements("div.cXenseParse > p, div.cXenseParse > div > h2") %>%
    rvest::html_text2() %>%
    trimws()
  text <- text[nzchar(text) & !grepl("Lorem ipsum", text, fixed = TRUE)] %>%
    paste(collapse = "\n")

  # the helper function safely creates a named list from objects
  s_n_list(
    datetime,
    author,
    headline,
    text
  )

}
