Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
  get "list", to: "tasks#index", as: :list
  get "list/add", to: "tasks#new", as: :add
  get "list/:id", to: "tasks#show", as: :task
  get "list/:id/edit", to: "tasks#edit", as: :taskedit
  post "list", to: "tasks#create"
  patch "list/:id", to: "tasks#update"
  delete "list/:id", to: "tasks#destroy"
  patch "list/:id/toggle", to: "tasks#toggle", as: :toggle_task
end
