module LesliView
    module Forms
        module Fields
            def field_control(attribute, label: nil, message: nil, category: nil, icon: nil, horizontal: false, **options)
                field_control_text(attribute, label: label, message: message, category: category, icon: icon, horizontal: horizontal, **options)
            end

            def field_control_checkbox(attribute, label: nil, message: nil, category: nil, icon: nil, horizontal: false, **options)
                labeled_field(attribute, options, label: false, message:, category:, horizontal:, icon: nil) do |html|
                    @template.content_tag(:label, class: "lesli-form-checkbox-label") do
                        @template.safe_join([
                            check_box(attribute, html, true, false),
                            @template.content_tag(:span, label.presence || attribute.to_s.humanize)
                        ])
                    end
                end
            end

            def field_control_password(attribute, label: nil, message: nil, category: nil, icon: nil, horizontal: false, **options)
                labeled_field(attribute, options, label:, message:, category:, horizontal:, icon:) do |html|
                    password_field(attribute, html)
                end
            end

            def field_control_text(attribute, label: nil, message: nil, category: nil, icon: nil, horizontal: false, **options)
                labeled_field(attribute, options, label:, message:, category:, horizontal:, icon:) do |html|
                    text_field(attribute, html)
                end
            end

            def field_control_email(attribute, label: nil, message: nil, category: nil, icon: nil, horizontal: false, **options)
                labeled_field(attribute, options, label:, message:, category:, horizontal:, icon:) do |html|
                    email_field(attribute, html)
                end
            end

            def field_control_textarea(attribute, label: nil, message: nil, category: nil, icon: nil, horizontal: false, **options)
                labeled_field(attribute, options, label:, message:, category:, horizontal:, icon:) do |html|
                    text_area(attribute, html)
                end
            end

            def field_control_textarea_rich(attribute, label: nil, message: nil, category: nil, icon: nil, horizontal: false, **options)
                labeled_field(attribute, options, label:, message:, category:, horizontal:, icon:) do |html|
                    rich_textarea(attribute, html)
                end
            end

            def field_control_select(attribute, choices, label: nil, message: nil, category: nil, icon: nil, horizontal: false, humanize: true, options: {}, html_options: {})
                choices = choices.map { |text, value| [text.to_s.humanize, value] } if humanize
                labeled_field(attribute, html_options, label:, message:, category:, horizontal:, icon:) do |html|
                    @template.content_tag(:div, select(attribute, choices, options, html), class: "lesli-form-select-wrapper")
                end
            end

            # Backward-compatible shorthand used by older Lesli forms.
            def field_textarea(attribute, **options)
                field_control_textarea(attribute, **options)
            end

            def field_select(attribute, choices, options = {}, html_options = {}, label: nil, humanize: true, **field_options)
                field_control_select(
                    attribute,
                    choices,
                    label: label,
                    humanize: humanize,
                    options: options,
                    html_options: html_options,
                    **field_options
                )
            end

            def field_control_submit(value = nil, options = {}, horizontal: false)
                submit_html = submit(value, options)
                field_control_builder(control_html: submit_html, horizontal: horizontal)
            end

            def field_control_button(value = nil, options = {}, category: "primary", icon: nil, type: "submit", horizontal: false)
                options = options.symbolize_keys
                button_classes = merge_css_classes("lesli-form-button", css_category(category), options.delete(:class))

                button_html = @template.content_tag(:button, class: button_classes, type: type, **options) do
                    content = []
                    if icon.present?
                        content << @template.content_tag(:span, class: "lesli-form-button-icon", aria: { hidden: true }) do
                            @template.content_tag(:span, icon, class: "material-symbols")
                        end
                    end
                    content << @template.content_tag(:span, value) if value.present?
                    @template.safe_join(content)
                end
                field_control_builder(control_html: button_html, horizontal: horizontal)
            end

            def field_control_builder(
                label_html: nil,
                control_html: nil,
                message_text: nil,
                horizontal: false,
                category: nil,
                icon: nil,
                &block
            )
                control = block_given? ? @template.capture(&block) : control_html
                render_field(label_html, control, message: message_text, category:, horizontal:, icon:)
            end

            private

            def labeled_field(attribute, options, label:, message:, category:, horizontal:, icon:)
                html = options.symbolize_keys
                if object.respond_to?(:errors) && object.errors[attribute].present?
                    category = :danger
                    message = message.presence || object.errors.full_messages_for(attribute).to_sentence
                end

                # Rails prefixes both the input and the label with the form namespace.
                label_options = html[:id] ? { for: html[:id] } : {}
                label_html = label(attribute, label, label_options) unless label == false
                if message.present?
                    message_id = html[:id] ? [@options[:namespace], html[:id], "help"].compact.join("_") : field_id(attribute, :help)
                end
                describe_control(html, message_id, css_category(category) == "is-danger")
                render_field(label_html, yield(html), message:, message_id:, category:, horizontal:, icon:)
            end

            def describe_control(html, message_id, invalid)
                return unless message_id || invalid

                aria = (html[:aria] || {}).symbolize_keys
                if message_id
                    ids = [html.delete(:"aria-describedby"), aria[:describedby], message_id]
                    aria[:describedby] = ids.flatten.compact.join(" ").split.uniq.join(" ")
                end
                aria[:invalid] = true if invalid && !html.key?(:"aria-invalid")
                html[:aria] = aria
            end

            def render_field(label_html, control, message:, message_id: nil, category:, horizontal:, icon:)
                classes = merge_css_classes("lesli-form-field", ("is-horizontal" if horizontal), css_category(category))
                control_classes = merge_css_classes("lesli-form-control", ("has-icon" if icon.present?))
                caption = @template.content_tag(:div, label_html, class: "lesli-form-label-wrapper") if label_html.present?
                input = @template.content_tag(:div, class: control_classes) do
                    @template.safe_join([control, icon_html(icon)].compact)
                end
                if message.present?
                    help_class = merge_css_classes("lesli-form-help", css_category(category))
                    help = @template.content_tag(:p, message, id: message_id, class: help_class)
                end

                body = @template.content_tag(:div, @template.safe_join([input, help].compact), class: "lesli-form-field-body")
                @template.content_tag(:div, @template.safe_join([caption, body].compact), class: classes)
            end

            def icon_html(icon_name)
                return unless icon_name.present?

                @template.content_tag(:span, class: "lesli-form-icon", aria: { hidden: true }) do
                    @template.content_tag(:span, icon_name, class: "material-symbols-outlined")
                end
            end
        end
    end
end
