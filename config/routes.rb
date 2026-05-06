Rails.application.routes.draw do
  # Home Page
  root "home#index"

  # Devise Authentication
  devise_for :users

  # User Profile
  get "profile", to: "profile#show"

  # Blog Posts + Comments
  resources :posts do
    resources :comments, only: [:create, :destroy]
  end

  # Admin Namespace
  namespace :admin do
    root "dashboard#index"

    resources :posts, only: [:index, :destroy]
    resources :comments, only: [:index, :destroy]
    resources :users, only: [:index]
  end
end
