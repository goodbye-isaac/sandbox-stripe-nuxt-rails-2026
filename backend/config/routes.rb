Rails.application.routes.draw do
  scope :api do
    devise_for :customers, skip: :all

    devise_scope :customer do
      post   "customers/sign_in",  to: "customer/sessions#create"
      delete "customers/sign_out", to: "customer/sessions#destroy"

      post   "customers/password", to: "customer/passwords#create"
      patch  "customers/password", to: "customer/passwords#update"
      put    "customers/password", to: "customer/passwords#update"

      post   "customers",          to: "customer/registrations#create"
      patch  "customers",          to: "customer/registrations#update"
      put    "customers",          to: "customer/registrations#update"
      delete "customers",          to: "customer/registrations#destroy"
    end

    devise_for :admins, skip: :all

    devise_scope :admin do
      post   "admins/sign_in",  to: "admin/sessions#create"
      delete "admins/sign_out", to: "admin/sessions#destroy"

      post   "admins/password", to: "admin/passwords#create"
      patch  "admins/password", to: "admin/passwords#update"
      put    "admins/password", to: "admin/passwords#update"

      post   "admins",          to: "admin/registrations#create"
      patch  "admins",          to: "admin/registrations#update"
      put    "admins",          to: "admin/registrations#update"
      delete "admins",          to: "admin/registrations#destroy"
    end
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
