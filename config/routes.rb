Rails.application.routes.draw do
  get "home/index"
  get "care_visits/index"
  get "care_visits/show"
  get "care_visits/new"
  get "care_visits/create"
  get "care_visits/edit"
  get "care_visits/update"
  get "care_visits/destroy"
  resources :clients do
    resources :care_visits
  end

  # Home page
  root "home#index"
end
