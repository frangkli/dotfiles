Omit agent signatures and session links from issues and comments.

## Connected services

Prefer Executor. For pagination or cross-service work, default to
`execute` and aggregate there. For catalog counts, loop over
`tools.search` using `page.next`. For a single lookup, prefer direct tools.
