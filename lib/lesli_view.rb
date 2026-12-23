# frozen_string_literal: true

# loading view component framework
require "view_component"

# loading gem coomponents
require "lesli_view/version"
require "lesli_view/engine"


# loading charts
require "lesli_view/charts/general"
require "lesli_view/charts/line"
require "lesli_view/charts/bar"


# loading components
require "lesli_view/components/tabs"
require "lesli_view/components/panel"
require "lesli_view/components/header"
require "lesli_view/components/image_upload"
require "lesli_view/components/toolbar"
require "lesli_view/components/timeline"


# loading elements
require "lesli_view/elements/empty"
require "lesli_view/elements/table"
require "lesli_view/elements/pagination"
require "lesli_view/elements/avatar"
require "lesli_view/elements/button"


# loading forms
require "lesli_view/forms/fields"
require "lesli_view/forms/inputs"
require "lesli_view/forms/fieldset"
require "lesli_view/forms/builder"
require "lesli_view/forms/builder_horizontal"


# items
require "lesli_view/items/task"
require "lesli_view/items/tasks"
require "lesli_view/items/actions"
require "lesli_view/items/activities"
require "lesli_view/items/discussion"
require "lesli_view/items/discussions"
require "lesli_view/items/attachment"
require "lesli_view/items/attachments"


# loading layout
require "lesli_view/layout/container"
require "lesli_view/layout/navigation_sidebar"


# loading partials
require "lesli_view/partials/error"
require "lesli_view/partials/announcements"
require "lesli_view/partials/header"
require "lesli_view/partials/notifications"
require "lesli_view/partials/engine_spec"


# widgets
require "lesli_view/widgets/date"
require "lesli_view/widgets/count"
require "lesli_view/widgets/chart"
require "lesli_view/widgets/weather"
require "lesli_view/widgets/calendar"


# load components
require "lexxy"

module LesliView
    class Error < StandardError; end
    # Your code goes here...
end
