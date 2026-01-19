Rails.application.routes.draw do
  root "home#index"

  resources :clients do
    resources :care_visits
  end
end
