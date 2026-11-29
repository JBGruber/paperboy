#' @export
pb_deliver_paper.insuedthueringen_de <- function(x, verbose = NULL, pb, ...) {

  # updates progress bar
  pb_tick(x, verbose, pb)

  # raw html is stored in column content_raw
  html <- rvest::read_html(x$content_raw)

  unescape <- function(txt) {
    vapply(txt, function(t) {
      if (!grepl("&[#a-zA-Z0-9]+;", t)) return(t)
      rvest::html_text2(rvest::read_html(paste0("<p>", t, "</p>")))
    }, character(1), USE.NAMES = FALSE)
  }

  # datetime
  datetime <- html %>%
    html_search(
      selectors = c(".article-header [itemprop='datePublished']", "[itemprop='datePublished']"),
      attributes = "content",
      all = FALSE
    ) %>%
    lubridate::as_datetime(tz = "Europe/Berlin")

  # headline
  headline <- html %>%
    html_search(
      selectors = c(".article-header .article-headline", "[property='og:title']"),
      attributes = c("text", "content"),
      all = FALSE
    ) %>%
    unescape() %>%
    sub(" - inSüdthüringen$", "", .)

  # author
  author <- html %>%
    rvest::html_elements("script[type='application/ld+json']") %>%
    rvest::html_text() %>%
    paste(collapse = " ") %>%
    regmatches(regexpr("\"author\"\\s*:\\s*\\[[^]]*\\]", .)) %>%
    regmatches(gregexpr("\"name\"\\s*:\\s*\"[^\"]*\"", .)) %>%
    unlist() %>%
    sub("^\"name\"\\s*:\\s*\"(.*)\"$", "\\1", .) %>%
    unescape() %>%
    sub("^Von\\s+", "", .) %>%
    toString()

  # text
  text <- html %>%
    rvest::html_elements("#article-container .intro-text p, #article-container .article-text p") %>%
    rvest::html_text2() %>%
    unescape() %>%
    trimws() %>%
    Filter(nzchar, .) %>%
    paste(collapse = "\n")

  # the helper function safely creates a named list from objects
  s_n_list(
    datetime,
    author,
    headline,
    text
  )

}
