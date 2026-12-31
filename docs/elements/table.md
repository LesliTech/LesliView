# Table

`LesliView::Elements::Table` renders either a record collection or rows composed through slots.

```erb
<%= render LesliView::Elements::Table.new(
    columns: [
        { field: :id, label: "ID", width: 80 },
        { field: :subject, label: "Subject" },
        { field: :status, label: "Status", align: :right }
    ],
    records: @tickets,
    caption: "Support tickets",
    link: ->(ticket) { ticket_path(ticket) }
) %>
```

Records can be Active Record objects or hashes with string or symbol keys. Column hashes require `field` and normally include `label`; `align:` accepts `left`, `center`, or `right`.

For custom cell content, use row and cell slots:

```erb
<%= render LesliView::Elements::Table.new(columns: columns) do |table| %>
    <% table.with_row(status: :success) do |row| %>
        <% row.with_cell { "#42" } %>
        <% row.with_cell { tag.strong("Resolved") } %>
    <% end %>
<% end %>
```

`headless:`, `striped:`, `compact:`, `id:`, and `class_name:` control presentation. `empty:` customizes the empty message. Row status accepts `danger`, `info`, `success`, or `warning`. Add `caption:` whenever surrounding text does not already identify the table.

## Dense rows

Single-line cells use a 44 px baseline. Content can wrap and make rows taller.
Use a direct `<strong>` for the identifier and `<small>` for a second line.
Use `align: :right` for amounts to align digits in columns and slots.

For a status in a single cell, render visible, translated text with a semantic
modifier, for example `<mark class="is-success"><%= t(".paid") %></mark>`.
Other options are `is-info`, `is-warning` and `is-danger`. Use the existing
row status option when the entire row needs the tint.

The wrapper supports keyboard scrolling on narrow screens. Set `caption:` to
name the scroll region and the table. See the [integrated example](../preview.md).

## Component files

```text
lib/lesli_view/elements/
    table.rb
    table/
        table.html.erb
        table.css
```

The Ruby API is unchanged. The sidecar stylesheet uses semantic classes and
unprefixed `@apply`, and is imported by `source/tailwind/view.css` into the
existing LesliView stylesheet. Global theme variables remain in LesliAssets.

The existing `table-chart.html.erb` example and its CSS also live in `table/`.
They are supporting files, not a separate ViewComponent class.
