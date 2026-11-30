# frozen_string_literal: true

module LesliView
    module Components
        # Presentation only: the owning resource handles validation and persistence.
        class ImageUpload < ViewComponent::Base
            attr_reader :form, :attribute, :label, :help, :remove_label, :remove_attribute

            def initialize(form:, attribute:, label:, help:, remove_label:, remove_attribute:)
                @form = form
                @attribute = attribute
                @label = label
                @help = help
                @remove_label = remove_label
                @remove_attribute = remove_attribute
            end

            def image
                form.object.public_send(attribute)
            end
        end
    end
end
