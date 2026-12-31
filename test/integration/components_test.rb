require "test_helper"

class ComponentsTest < ActionDispatch::IntegrationTest
    test "invoice preview combines navigation, actions and pagination" do
        get "/components"
        assert_response :success
        assert_select "button[role=tab]", 3
        assert_select "form[role=search] select[name=status]"
        assert_select '.lesli-table-container[tabindex="0"][aria-label="Invoices"]'
        assert_select "tbody tr", 6
        assert_select "tbody a[aria-label]", 6
        assert_select ".lesli-pagination-link[href*='page=2']"
        assert_select ".lesli-button.is-loading[aria-busy=true]"
        assert_select "input[aria-invalid=true]"
        assert_select "header .lesli-application-header-actions"
        assert_select ".lesli-navigation-sidebar-desktop a[aria-current=page]", count: 1
        assert_select ".lesli-panel-footer button", "Done"
        assert_select "code", "INV-1048"
        assert_select ".lesli-form-label-wrapper label[for=invoice_client]"
        assert_select "#invoice_client[required]"
        assert_select "#invoice_email[aria-describedby=invoice_email_help]"

        get "/components", params: { page: 2 }
        assert_select "tbody tr", 4
    end

    test "form previews use the builder and keep accessible names" do
        get "/components", params: { form: "login" }
        assert_response :success
        assert_select 'label[for=login_password]', count: 1
        assert_select 'input[type=password][autocomplete=current-password][required]'

        get "/components", params: { form: "customer" }
        assert_response :success
        assert_select 'label[for=customer_notes]', "Notes"
        assert_select 'lexxy-editor#customer_notes[name="customer[notes]"][data-direct-upload-url][aria-describedby=customer_notes_help]'
        assert_select "p#customer_notes_help", "Visible to staff"
        assert_select '#customer_reference[readonly]'
        assert_select '#customer_email[aria-invalid=true][aria-describedby=customer_email_help]'

        get "/components", params: { form: "administration" }
        assert_response :success
        assert_select 'fieldset legend', count: 3
        assert_select 'fieldset .lesli-form-input', count: 24
        assert_select '#administration_next_invoice_number[disabled]'
    end

    test "search and status filters work together" do
        get "/components", params: { status: "Pending", search: "Taller" }
        assert_response :success
        assert_select "tbody tr", 1
        assert_select "td strong", "Taller Norte"
        assert_select "mark.is-warning", "Pending"
    end
end
