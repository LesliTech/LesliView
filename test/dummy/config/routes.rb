Rails.application.routes.draw do
  get "components", to: "components#index"
  mount LesliView::Engine => "/lesli_view"
end
