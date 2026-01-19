Rails.application.routes.draw do
  resources :clients do
    resources :care_visits
  end

  # Home page
  root "home#index"
end
