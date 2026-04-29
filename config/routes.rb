Rails.application.routes.draw do
  resources :todolists, only: [ :index, :create, :destroy ]
  resources :tors
  resources :users
  resources :courses

  get '/auth/:provider/callback', to: 'sessions#create'
  get '/auth/failure', to: redirect('/')

  # Logout
  delete '/logout', to: 'sessions#destroy', as: :logout


  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "todolists#index"
end
