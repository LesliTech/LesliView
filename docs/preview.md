# Component preview

Run the dummy application from the LesliView root with the development bundle installed.

```sh
bundle exec ruby bin/rails server -b 127.0.0.1 -p 14682
```

Open [the invoice preview](http://127.0.0.1:14682/components). The route lives in
`test/dummy`. It uses ten in-memory records and loads the shared LesliAssets
fonts, icons, theme and application JavaScript alongside the compiled LesliView CSS.

- **All invoices** combines application navigation, a breadcrumb, saved views,
  a toolbar and a paginated table. Search by client, filter by status and clear
  the search. Try page 2 and check that only the Turbo Frame changes.
- **Controls** shows solid, light and outlined actions, button sizes, busy and
  disabled states, read-only values, file selection, help and validation.
  Labels remain above the white controls while you type. The plain CSS example
  illustrates the neutral base. The Ruby button still defaults to primary.
- **Navigation** shows invoice and page counts. The saved views sidebar is
  sticky and 240 px wide at `lg`. Smaller screens use native disclosure.
- **New invoice** opens a sample panel. Tab through the fields in both
  directions, scroll the body and close with Done or Escape. Focus should
  return to the trigger. The example does not save invoices.

## Form examples

Open **Controls** and select an example. These forms use sample values and
prevent submission in the preview.

* [Sign in](http://127.0.0.1:14682/components?form=login) shows required fields, leading icons,
  autocomplete and a checkbox.
* [Customer details](http://127.0.0.1:14682/components?form=customer) combines a select with a
  trailing indicator, a read-only reference, validation, a long translated
  label and the Lexxy editor.
* [Account settings](http://127.0.0.1:14682/components?form=administration) groups 24 fields into
  three sections with one, two or four columns.

## Layout conventions

| Element | Default at a 16 px root |
| --- | --- |
| Application header | 56 px minimum height, 36 px logo, 20 px icons |
| Page heading | 20 px on narrow screens, 24 px from `sm`, 24 px above and below |
| Section and card headings | 16–18 px |
| Body and controls | 14 px, editable controls 16 px on mobile |
| Labels and secondary content | 13 px labels, 12–13 px supporting text |
| Actions and toolbar controls | 36 px minimum height, 6 px radius, 12 px horizontal padding |
| Labeled fields | 13 px label, 6 px gap, 36 px minimum control height, 12 px help or error below |
| Multiline controls | 96 px minimum textarea height, 160 px default Lexxy editing area |
| Side panel | Full width below `sm`, up to 520 px otherwise, optional footer |
| Related controls, fields, sections | 8, 16, 24 px gaps |
| Table | 8 px radius, 13 px headers, 14 px cells, 44 px standard row, 56 px with secondary text |
| Cards | 8–12 px radius, 16–20 px padding, neutral 1 px border |

Use the existing LesliAssets tokens for all colors. Use white and neutral
surfaces, soft semantic fills with readable text, and visible focus outlines.
Keep shadows for overlays. The button-local `--control-size` sets both the
minimum height and the width of icon-only actions. Main controls reach 44 px
with a coarse pointer. Multiline content can expand vertically.

## Checks

Run `bundle exec rake test`. After editing the [component styles](about/installation.md),
rebuild the existing Tailwind entry point `source/tailwind/view.css` into
`app/assets/stylesheets/lesli_view/view.css`. The module selector also needs the
LesliAssets application bundle, which scans the Lesli navigation helper.

At 375, 768, 1280, 1440 and 1920 px, check keyboard focus, arrow keys in tabs,
horizontal scrolling inside the table, the filter and search action, and the
sidebar on either side of the desktop breakpoint. Repeat with touch emulation
and reduced motion. Check text contrast separately for customized account colors.
