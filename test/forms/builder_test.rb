require "test_helper"

class BuilderTest < ActionView::TestCase
    class Customer
        include ActiveModel::Model
        attr_accessor :email, :name, :amount, :due_date, :file, :region, :notes, :active, :plan
    end

    def setup
        @customer = Customer.new(email: "client@example.com")
        @form = LesliView::Forms::Builder.new(:customer, @customer, self, {})
    end

    test "a persistent label and help follow the custom ID and existing ARIA references" do
        aria = { describedby: "policy", label: "Contact" }
        render inline: '<%= @form.field_control_email(:email, id: "contact", required: true, autocomplete: "email", message: "Work email", aria: aria) %>', locals: { aria: }
        assert_select '.lesli-form-field > .lesli-form-label-wrapper label[for="contact"]', count: 1
        assert_select 'input#contact[required][autocomplete="email"][name="customer[email]"][value="client@example.com"]'
        assert_select 'input[aria-label="Contact"][aria-describedby="policy contact_help"]'
        assert_select 'p#contact_help', "Work email"
        assert_equal "policy", aria[:describedby]
    end

    test "labels precede the editable control and explicit labels are not repeated" do
        render inline: <<~ERB
            <%= @form.field_control(:name, label: "Organization name", required: true, icon: "work") %>
            <%= @form.label(:email, "Contact email") %>
            <%= @form.field_control_email(:email, label: false, readonly: true) %>
            <%= @form.field_control(:amount, disabled: true, value: 42) %>
        ERB
        assert_select '.lesli-form-label-wrapper + .lesli-form-field-body input#customer_name[required]'
        assert_select 'label[for=customer_name]', "Organization name"
        assert_select '.lesli-form-control .lesli-form-icon[aria-hidden=true]'
        assert_select '.lesli-form-surface, .lesli-form-control label', count: 0
        assert_select 'label[for=customer_email]', count: 1
        assert_select 'input#customer_email[readonly][value="client@example.com"]:not([disabled])'
        assert_select 'input#customer_amount[disabled][value="42"]'
    end

    test "submit keeps Rails bindings and Turbo attributes" do
        render inline: '<%= @form.field_control_submit("Update customer", { data: { turbo_submits_with: "Saving" } }) %>'
        assert_select 'input.lesli-form-button[type=submit][name=commit][value="Update customer"][data-turbo-submits-with="Saving"]'
    end

    test "model errors are accessible and rendered once" do
        @customer.errors.add(:name, "is required")
        render inline: '<%= @form.field_control(:name) %>'
        assert_select '.is-danger input[aria-invalid="true"][aria-describedby="customer_name_help"]'
        assert_select '#customer_name_help', text: "Name is required", count: 1
    end

    test "horizontal, namespaced and explicitly labeled fields keep Rails associations" do
        @form = LesliView::Forms::BuilderHorizontal.new(:customer, @customer, self, namespace: "sales")
        render inline: <<~ERB
            <%= @form.field_control_select(:region, [["Local", 1]], html_options: { multiple: true, required: true }) %>
            <%= @form.label(:notes, "Notes") %>
            <%= @form.field_control_textarea(:notes, label: false, rows: 4) %>
        ERB
        assert_select '.is-horizontal > .lesli-form-label-wrapper label[for="sales_customer_region"]'
        assert_select 'select#sales_customer_region[multiple][required][name="customer[region][]"]'
        assert_select 'label[for="sales_customer_notes"]', count: 1
        assert_select 'textarea#sales_customer_notes[rows="4"]'
    end

    test "native helpers keep the caller classes, options and checkbox hidden input" do
        render inline: <<~ERB
            <%= @form.number_field(:amount, class: "money", step: "0.01") %>
            <%= @form.date_field(:due_date, readonly: true) %>
            <%= @form.file_field(:file, accept: "application/pdf") %>
            <%= @form.field_control_checkbox(:active, checked: true) %>
            <%= @form.check_box(:active, id: "other", name: "other") %>
            <%= @form.radio_button(:plan, "basic") %>
        ERB
        assert_select 'input.money.lesli-form-input[type="number"][step="0.01"]'
        assert_select 'input.lesli-form-input[type="date"][readonly]'
        assert_select 'input.lesli-form-input[type="file"][accept="application/pdf"]'
        assert_select 'label input[type="checkbox"][checked]'
        assert_select 'input[type="hidden"][name="other"][value="0"]'
        assert_select 'input.lesli-form-radio[value="basic"]'
    end
end
