Rails.application.routes.draw do
  scope :api do
    devise_for :customers, path: '', path_names: {
      sign_in: 'login',
      sign_out: 'logout',
      registration: 'signup'
    },
    controllers: {
      sessions: 'customer/sessions',
      registrations: 'customer/registrations'
    }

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
    
    get '/current_customer', to: 'current_customer#index'
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
