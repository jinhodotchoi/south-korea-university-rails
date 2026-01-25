# frozen_string_literal: true

Rails.application.routes.draw do
  # Authentication
  devise_for :users, controllers: {
    registrations: "users/registrations",
    sessions: "users/sessions"
  }

  # Static pages
  root "pages#home"
  get "about", to: "pages#about"
  get "terms", to: "pages#terms"
  get "privacy", to: "pages#privacy"
  get "contact", to: "pages#contact"

  # Interactive map
  resource :map, only: [:show], controller: "map" do
    get "region/:code", action: :region, as: :region, on: :member
  end

  # Search
  get "search", to: "search#index"

  # Universities
  resources :universities, only: [:index, :show]

  # Bookmarks (Turbo-friendly)
  resources :bookmarks, only: [:create, :destroy]

  # Community posts
  resources :posts do
    resources :comments, only: [:create, :destroy]
  end
  get "community", to: "posts#index", as: :community

  # User dashboard
  namespace :my do
    root to: "bookmarks#index"
    resources :bookmarks, only: [:index, :destroy]
    resources :posts, only: [:index]
    resource :settings, only: [:show, :update] do
      patch :password
      patch :avatar
    end
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # PWA
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end
