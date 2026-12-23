require "minitest/autorun"
require "rails/version"
require "action_view"
require "action_dispatch"
require "view_component"
require_relative "../../lib/lesli_view/elements/pagination"

class PaginationTest < Minitest::Test
    def test_hides_empty_and_single_page_results
        assert_empty render_page(page: 1, pages: 0)
        assert_empty render_page(page: 1, pages: 1)
    end

    def test_preserves_path_filters_and_sort_order
        html = render_page(page: 2, pages: 3)
        assert_includes html, "Page 2 of 3"
        assert_includes html, "Showing 12 of 36 results"
        links = Nokogiri::HTML.fragment(html).css("a[data-turbo-frame='_top']")
        assert_equal 2, links.size
        links.zip(%w[1 3]).each do |link, page|
            path, query = link["href"].split("?")
            assert_equal "/admin/people", path
            assert_equal({ "filter" => { "name" => "A & B" }, "order" => "desc", "page" => page },
                Rack::Utils.parse_nested_query(query))
        end
    end

    def test_translates_controls_and_disables_unavailable_links
        locales = I18n.available_locales if I18n.config.available_locales_initialized?
        I18n.available_locales = I18n.available_locales | [:es]
        I18n.with_locale(:es) do
            html = render_page(page: 1, pages: 2)
            assert_includes html, "Página 1 de 2"
            assert_includes html, 'aria-disabled="true">Anterior'
            assert_includes render_page(page: 2, pages: 2), 'aria-disabled="true">Siguiente'
        end
    ensure
        I18n.available_locales = locales
    end

    private

    def render_page(page:, pages:)
        view = ActionView::Base.empty
        component = LesliView::Elements::Pagination.new(page: page, pages: pages, results: 12, total: pages * 12)
        component.define_singleton_method(:request) do
            ActionDispatch::Request.new(Rack::MockRequest.env_for("/admin/people?filter[name]=A%20%26%20B&order=desc&page=2"))
        end
        component.render_in(view)
    end
end
