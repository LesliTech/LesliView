# Form fields

The builder exposes complete field wrappers that combine a label, input, optional icon, and help or validation message.

| Helper | Control |
| --- | --- |
| `field_control` / `field_control_text` | Text input |
| `field_control_email` | Email input |
| `field_control_password` | Password input |
| `field_control_checkbox` | Checkbox and label |
| `field_control_select` / `field_select` | Select menu |
| `field_control_textarea` / `field_textarea` | Plain textarea |
| `field_control_textarea_rich` | Lexxy rich textarea |
| `field_control_submit` | Rails submit control |
| `field_control_button` | Configurable button with optional icon |

```erb
<%= form.field_control_text(
    :subject,
    label: "Ticket subject",
    message: @ticket.errors[:subject].first,
    category: :danger,
    icon: "title",
    required: true
) %>
```

A standard field places its label above a white control. The label stays
visible during editing and wraps when a translation needs more space.
A required field keeps its native `required` attribute and shows a red asterisk.
Use `label: false` only when you provide an accessible name separately, for
example with `form.label`. Checkboxes keep the text beside the input.

The default control has a 36 px minimum height, a 6 px radius and 12 px
horizontal padding. The label uses 13 px text with a 6 px gap. Supporting
messages sit 4 px below the control. On touch devices the main controls
expand to at least 44 px and use 16 px text. Multiline fields can grow.

A bound attribute error automatically shows its full Rails message, marks the
input invalid and associates the message via `aria-describedby`. Pass a translated
`message:` to supply the copy. Existing description IDs are kept. Explicit
`category: :danger` also marks a field invalid without model errors.
Use `html_options:` for required, disabled or multiple select attributes.

Input-specific keyword arguments pass through to Rails. Existing horizontal
layouts keep the label beside the control on wide screens. Select helpers
humanize choice labels by default. Pass `humanize: false` to preserve them exactly.

## Rich text

```erb
<%= form.field_control_textarea_rich :description, message: "Visible to the support team" %>
```

The builder uses Lexxy with an external label, a compact toolbar and a white
editing area. The default editing area starts at 160 px. Pass `rows:` when
the content requires a different initial size. Formatting, uploads, menus
and serialization remain under Lexxy and Action Text control.
