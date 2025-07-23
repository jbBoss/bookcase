Rails.application.routes.draw do
  root "books#index"

  resources :books
  resources :authors
  resources :publishers

  get "/about", to: "pages#about"
end
