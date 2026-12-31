# Form inputs

LesliView overrides common Rails builder methods to add the classes required by the shared form styles:

```erb
<%= form.label :name %>
<%= form.text_field :name %>
<%= form.email_field :email %>
<%= form.password_field :password %>
<%= form.check_box :active %>
<%= form.select :status, statuses %>
<%= form.submit "Save" %>
```

Prefer the complete field helpers for automatic external labels. Low-level inputs stay
unwrapped for explicit labels and custom groups. Text, numeric, email, telephone,
URL, search, date, time, file, textarea and select helpers share the white
control surface. Radio buttons and checkboxes use the account accent. Native HTML
autocomplete, disabled, readonly and submission options pass through to Rails.

Existing `class:` values are merged with the Lesli class. Password fields use
Rails defaults. Use the appropriate `autocomplete:` attribute for login and
password creation. Read-only values remain selectable and are submitted.
Disabled controls use a stronger muted background and are omitted from the
submission.

`text_editor(method)` renders a hidden input with a Trix toolbar and editor. Use
`field_control_textarea` for plain text and `field_control_textarea_rich` when
the field explicitly requires the Lexxy rich-text editor.
