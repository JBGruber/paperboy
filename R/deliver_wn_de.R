#' @export
pb_deliver_paper.wn_de <- function(x, verbose = NULL, pb, ...) {

  # updates progress bar
  pb_tick(x, verbose, pb)

  # raw html is stored in column content_raw
  html <- rvest::read_html(x$content_raw)

  # datetime
  datetime <- html %>%
    rvest::html_elements("script[type=\"application/ld+json\"]") %>%
    rvest::html_text() %>%
    stringr::str_extract("(?<=\"datePublished\": \")[^\"]+") %>%
    stats::na.omit() %>%
    utils::head(1L) %>%
    lubridate::as_datetime()

  # headline
  headline <- html %>%
    html_search(
      selectors = c("[property=\"og:title\"]", "h2.fp-article-heading__title"),
      attributes = c("content", "text"),
      all = FALSE
    )

  # author
  author <- html %>%
    html_search(
      selectors = c("meta[name=\"author\"]", ".fp-article-heading__author"),
      attributes = c("content", "text"),
      all = FALSE
    ) %>%
    sub("^Von\\s+", "", .) %>%
    {ifelse(nzchar(trimws(.)), ., NA_character_)} %>%
    toString()

  # text
  text <- html %>%
    html_search(
      selectors = c(
        "div.fp-article__body > p, div.fp-article__body > h3",
        "div.fp-article-heading__excerpt-wrapper p"
      ),
      attributes = "text",
      all = FALSE,
      n = Inf
    ) %>%
    paste(collapse = "\n")

  # the helper function safely creates a named list from objects
  s_n_list(
    datetime,
    author,
    headline,
    text
  )

}
