# Form builders

`LesliView::Forms::Builder` extends Rails `FormBuilder` with consistent controls, messages, icons, buttons, and fieldsets.

```erb
<%= form_with(model: @ticket, builder: LesliView::Forms::Builder) do |form| %>
    <%= form.field_control_text :subject %>
    <%= form.field_control_email :requester_email %>
    <%= form.field_control_textarea :description %>
    <%= form.field_control_textarea_rich :formatted_notes %>
    <%= form.field_control_submit "Save ticket" %>
<% end %>
```

For related fields, let the host decide how many columns fit. The builder
already separates fields vertically by 16 px. Use a horizontal gap to avoid
adding the same space twice.

```erb
<div class="grid grid-cols-1 gap-x-4 md:grid-cols-2 lg:grid-cols-4">
    <%= form.field_control_select :type_id, types %>
    <%= form.field_control_select :category_id, categories %>
    <%= form.field_control_select :priority_id, priorities %>
    <%= form.field_control_select :owner_id, owners %>
</div>
```

Include these utilities in the consuming application or Engine stylesheet.
Use a fieldset and legend for each logical section. Keep informational
references in the page header when they have no submission role.

`LesliView::Forms::BuilderHorizontal` continues to support existing side-by-side
layouts. It uses the same controls and stacks labels above them on small screens.

```erb
<%= form_with(model: @ticket, builder: LesliView::Forms::BuilderHorizontal) do |form| %>
    <%= form.field_control :subject %>
<% end %>
```

Semantic categories become `is-*` CSS classes. `alert` and `error` normalize to `danger`; `notice` normalizes to `success`, matching notifications. Caller CSS classes are merged with the required Lesli classes rather than replacing them.
