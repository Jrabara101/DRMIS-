Rails.application.routes.draw do
  # Devise for AdminUser via ActiveAdmin
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)

  # Health check endpoint
  get "up" => "rails/health#show", as: :rails_health_check

  # Optional PWA manifest & service worker (uncomment if using)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # ✅ Custom authentication routes (your login UI)
  root 'sessions#new' # Set login page as the homepage for now

  get    '/login',           to: 'sessions#new'
  post   '/login',           to: 'sessions#create'
  delete '/logout',          to: 'sessions#destroy'
  get    '/forgot-password', to: 'passwords#new'
  get    '/register',        to: 'users#new'
end
