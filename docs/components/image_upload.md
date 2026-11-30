# Image Upload

`LesliView::Components::ImageUpload` edits a native Active Storage
`has_one_attached` image inside an existing resource form. It shows the saved
image, previews the selected file with the globally available Alpine instance,
and provides an optional removal checkbox. Selecting or removing an image does
not persist anything until the form is submitted.

```erb
<%= form_with(model: @account, url: account_path,
    builder: LesliView::Forms::Builder) do |form| %>
    <%= render LesliView::Components::ImageUpload.new(
        form: form,
        attribute: :logo,
        label: t("lesli_admin.accounts.logo_label"),
        help: t("lesli_admin.accounts.logo_help"),
        remove_label: t("lesli_admin.accounts.logo_remove"),
        remove_attribute: :remove_logo
    ) %>
    <%= form.field_control_button("Save", icon: "save") %>
<% end %>
```

The model declares the attachment and a virtual attribute for the removal
checkbox. The controller permits those two parameters; the resource service
handles removal and updates. The component does not resolve models, authorize
requests, or persist files. Native `form_with` detects the file input and uses
multipart encoding.

Lesli's `ImageAttachable` concern offers `validates_image :logo`, accepting JPEG,
PNG and WebP up to 5 MB. Pass `max_size:` to change the size limit. The browser's
`accept` attribute is only a file-picker hint; model validation remains required.
File inputs must be selected again after a rejected submission, as with native
HTML uploads.

The host must install Active Storage tables and configure its storage service.
This component uses the original image without requiring variant processing.
Use `Items::Attachments` for collections of documents; this field is for a single
image such as a logo or avatar.
