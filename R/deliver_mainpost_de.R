#' @export
pb_deliver_paper.mainpost_de <- function(x, verbose = NULL, pb, ...) {

  # updates progress bar
  pb_tick(x, verbose, pb)

  # raw html is stored in column content_raw
  html <- rvest::read_html(x$content_raw)

  json_txt <- html %>%
    rvest::html_elements("script[type='application/ld+json']") %>%
    rvest::html_text() %>%
    purrr::keep(~ grepl("NewsArticle", .x))
  article_ld <- if (length(json_txt) > 0) {
    parsed <- jsonlite::fromJSON(json_txt[1], simplifyVector = FALSE)
    if (is.list(parsed) && length(parsed) == 1L && is.null(names(parsed)[1])) {
      parsed <- parsed[[1]]
    }
    parsed
  } else {
    NULL
  }

  # datetime
  datetime <- NA_character_
  if (!is.null(article_ld) && !is.null(article_ld$datePublished) && nzchar(article_ld$datePublished)) {
    datetime <- lubridate::as_datetime(article_ld$datePublished)
  }
  if (length(datetime) == 0L || is.na(datetime)) {
    t_attr <- html %>%
      rvest::html_elements("time") %>%
      rvest::html_attr("datetime")
    if (length(t_attr) > 0L && !is.na(t_attr[1])) {
      datetime <- lubridate::as_datetime(t_attr[1])
    }
  }

  # headline
  headline <- html_search(
    html,
    selectors = c("meta[property='og:title']", "h2.typo-articleheadline-SoleXL"),
    attributes = c("content", "text"),
    all = FALSE
  )

  # author
  author_ld <- character(0)
  if (!is.null(article_ld) && !is.null(article_ld$author)) {
    author_ld <- vapply(article_ld$author, function(a) {
      if (is.null(a) || is.null(a$name)) "" else a$name
    }, character(1))
    author_ld <- trimws(author_ld[nzchar(trimws(author_ld))])
  }
  author <- if (length(author_ld) > 0) {
    toString(paste(author_ld, collapse = ", "))
  } else {
    link <- html_search(
      html,
      selectors = "a.typo-author-link",
      attributes = "text",
      all = FALSE
    )
    if (length(link) > 0 && !is.na(link[1]) && nzchar(trimws(link[1]))) {
      toString(trimws(link[1]))
    } else {
      NA_character_
    }
  }

  # text
  text <- html %>%
    rvest::html_elements("div.mx-auto > p") %>%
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
