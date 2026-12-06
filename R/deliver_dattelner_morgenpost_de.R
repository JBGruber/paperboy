#' @export
pb_deliver_paper.dattelner_morgenpost_de <- function(x, verbose = NULL, pb, ...) {

  # updates progress bar
  pb_tick(x, verbose, pb)

  # raw html is stored in column content_raw
  html <- rvest::read_html(x$content_raw)

  # datetime
  datetime <- html %>%
    html_search(
      selectors  = c("[property='article:published_time']", "time.article__publication-date"),
      attributes = c("content", "datetime"),
      all        = FALSE
    ) %>%
    lubridate::as_datetime()

  # headline
  headline <- html_search(
    html,
    selectors  = "meta[property='og:title']",
    attributes = "content",
    all        = FALSE
  )
  if (length(headline) == 0L || is.na(headline) || !nzchar(trimws(headline))) {
    headline <- html_search(
      html,
      selectors  = "h2.article__title",
      attributes = "text",
      all        = FALSE
    )
  }

  # author
  author <- html_search(
    html,
    selectors  = "meta[name='author']",
    attributes = "content",
    all        = FALSE
  )
  if (length(author) == 0L || is.na(author) || !nzchar(trimws(author))) {
    author <- html_search(
      html,
      selectors  = "a.article-author__name",
      attributes = "text",
      all        = FALSE
    )
  }
  author <- toString(author)

  # text
  text <- html %>%
    html_search(
      selectors  = c("div.article__content p.wp-block-paragraph", "div.article__content p.article__teaser-text"),
      attributes = "text",
      all        = FALSE,
      n          = Inf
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