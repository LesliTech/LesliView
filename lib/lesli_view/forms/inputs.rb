module LesliView
    module Forms
        module Inputs
            def label(method, text = nil, options = {}, &block)
                if text.is_a?(Hash)
                    options = text
                    text = nil
                end
                options = options.symbolize_keys
                options[:class] = merge_css_classes("lesli-form-label", options[:class])
                super(method, text, options, &block)
            end

            def check_box(method, options = {}, checked_value = "1", unchecked_value = "0")
                options = options.symbolize_keys
                options[:class] = merge_css_classes("lesli-form-checkbox", options[:class])
                super(method, options, checked_value, unchecked_value)
            end

            # Keep Rails in charge of type-specific options, names and values.
            %i[
                text_field email_field password_field number_field telephone_field phone_field
                url_field search_field date_field time_field datetime_field datetime_local_field
                month_field week_field text_area textarea file_field
            ].each do |helper|
                define_method(helper) do |method, options = {}|
                    options = options.symbolize_keys
                    options[:class] = merge_css_classes("lesli-form-input", options[:class])
                    super(method, options)
                end
            end

            def radio_button(method, tag_value, options = {})
                options = options.symbolize_keys
                options[:class] = merge_css_classes("lesli-form-radio", options[:class])
                super(method, tag_value, options)
            end

            alias_method :checkbox, :check_box

            def text_editor(method, options = {})
                input_id = "#{object_name}_#{method}"
                editor_id = "#{input_id}_editor"
                
                hidden_field(method) +
                @template.content_tag("trix-toolbar", "", id: editor_id) +
                @template.content_tag("trix-editor", "", toolbar: editor_id, input: input_id)
            end

            def select(method, choices = nil, options = {}, html_options = {}, &block)
                html_options = html_options.symbolize_keys
                html_options[:class] = merge_css_classes("lesli-form-select", html_options[:class])
                super(method, choices, options, html_options, &block)
            end

            def submit(value = nil, options = {})
                options = options.symbolize_keys
                options[:class] = merge_css_classes("lesli-form-button is-primary", options[:class])
                super(value, options)
            end

        end
    end
end
