#' @export
pb_deliver_paper.az_online_de <- function(x, verbose = NULL, pb, ...) {

  # updates progress bar
  pb_tick(x, verbose, pb)

  # raw html is stored in column content_raw
  html <- rvest::read_html(x$content_raw)

  json_txt <- html %>%
    rvest::html_elements("script[type='application/ld+json']") %>%
    rvest::html_text()
  json <- tryCatch(
    jsonlite::fromJSON(json_txt[1])$mainEntity,
    error = function(e) list()
  )

  # datetime
  datetime <- json$datePublished
  if (is.null(datetime)) {
    datetime <- html %>%
      rvest::html_element("time[datetime]") %>%
      rvest::html_attr("datetime")
  }
  datetime <- lubridate::as_datetime(datetime)

  # headline
  headline <- html %>%
    html_search(
      selectors = c("[property='og:title']", "h1.id-MainHeadline"),
      attributes = c("content", "text")
    )

  # author
  author <- html %>%
    rvest::html_elements(".id-StoryAuthors-link") %>%
    rvest::html_text2()
  if (length(author) == 0) {
    author <- json$author$name
  }

  # text
  text <- html %>%
    rvest::html_elements(paste(
      "article.id-StoryElementGrid > p.id-BodyText",
      "article.id-StoryElementGrid > h2.id-StoryElement-subHeadline",
      "article.id-StoryElementGrid > .id-StoryElement-paragraph",
      "article.id-StoryElementGrid > .id-StoryElement-crosshead",
      sep = ","
    )) %>%
    rvest::html_text2() %>%
    paste(collapse = "\n")

  if (length(author) == 0 && grepl("\\sdpa$", text)) {
    author <- "dpa"
  }
  author <- toString(unique(author))

  # the helper function safely creates a named list from objects
  s_n_list(
    datetime,
    author,
    headline,
    text
  )

}
