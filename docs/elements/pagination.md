# Pagination

Render the pagination metadata returned by Lesli's `respond_with_pagination` after a table, list or collection of cards.

```erb
<%= render LesliView::Elements::Pagination.new(@users.fetch(:pagination)) %>
```

The component expects integer values for `:page` (starting at 1), `:pages`, `:results` (current page size) and `:total` (all matching records). It renders only when there are multiple pages.

Links reuse the current request path and query parameters, replace `page` and target the top-level Turbo page. The component makes no database queries. English and Spanish labels live alongside the template.
