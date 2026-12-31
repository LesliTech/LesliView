# Component preview

Run the dummy application from the LesliView root with the development bundle installed.

```sh
bundle exec ruby bin/rails server -b 127.0.0.1 -p 14682
```

Open [the invoice preview](http://127.0.0.1:14682/components). The route lives in
`test/dummy`. It uses ten in-memory records and loads the shared LesliAssets
fonts, icons, theme and application JavaScript alongside the compiled LesliView CSS.

- **All invoices** combines Header, Toolbar, Table, Pagination and Button. Filter
  by status or client, open an individual result, clear the search and try page 2.
- **Controls** shows solid, light and outlined actions, button sizes, busy and
  disabled states, form labels, help and validation. The plain CSS example
  illustrates the neutral base. The Ruby button still defaults to primary.
- **Navigation** shows a selected item, count and dashboard widget. The sticky
  sidebar is 240 px wide at `lg`. Smaller screens use native disclosure.
- **New invoice** opens a sample panel. Check initial focus and press Escape
  to return to the trigger. The example does not save or send any data.

## Layout conventions

| Element | Default at a 16 px root |
| --- | --- |
| Application header | 72 px minimum height, 44 px logo, 22 px icons |
| Page heading | 24 px on narrow screens, 30 px from `sm`, 44 px above and 36 px below |
| Section and card headings | 16–18 px |
| Body and controls | 14 px, editable controls 16 px on mobile |
| Labels and secondary content | 13 px labels, 12–13 px supporting text |
| Actions and inputs | 36 px minimum height, 6 px radius, 12 px horizontal padding |
| Related controls, fields, sections | 8, 16, 24 px gaps |
| Table | 8 px radius, 13 px headers, 14 px cells, 44 px standard row |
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

At 320, 390, 768 and 1280 px, check keyboard focus, arrow keys in tabs,
horizontal scrolling inside the table, the filter and search action, and the
sidebar on either side of the desktop breakpoint. Repeat with touch emulation
and reduced motion. Check text contrast separately for customized account colors.
