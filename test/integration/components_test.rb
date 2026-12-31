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

        get "/components", params: { page: 2 }
        assert_select "tbody tr", 4
    end

    test "search and status filters work together" do
        get "/components", params: { status: "Pending", search: "Taller" }
        assert_response :success
        assert_select "tbody tr", 1
        assert_select "td strong", "Taller Norte"
        assert_select "mark.is-warning", "Pending"
    end
end
