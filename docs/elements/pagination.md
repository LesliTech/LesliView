# Pagination

Render the pagination metadata returned by Lesli's `respond_with_pagination` after a table, list or collection of cards.

```erb
<%= render LesliView::Elements::Pagination.new(@users.fetch(:pagination)) %>
```

The component expects integer values for `:page` (starting at 1), `:pages`, `:results` (current page size) and `:total` (all matching records). It renders only when there are multiple pages.

Links reuse the current request path and query parameters, replacing only `page`. Links follow the enclosing Turbo Frame or navigate normally outside a frame. Wrap the list and pagination together in a frame with `data: { turbo_action: "advance" }` to update browser history while keeping the header and filters in place. The component makes no database queries. English and Spanish labels live alongside the template.
