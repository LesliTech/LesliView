# frozen_string_literal: true

module LesliView
    module Elements
        class Pagination < ViewComponent::Base
            def initialize(pagination)
                @page = pagination.fetch(:page)
                @pages = pagination.fetch(:pages)
                @results = pagination.fetch(:results)
                @total = pagination.fetch(:total)
            end

            def render?
                @pages > 1
            end

            private

            def page_link(label, page)
                unless page.between?(1, @pages)
                    return tag.span(label, class: "lesli-pagination-disabled", aria: { disabled: true })
                end

                query = request.query_parameters.merge("page" => page)
                link_to label, "#{request.path}?#{query.to_query}",
                    class: "lesli-pagination-link", data: { turbo_frame: "_top" }
            end
        end
    end
end
