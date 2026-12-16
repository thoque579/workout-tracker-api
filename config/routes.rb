Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index
  Rails.application.routes.draw do
  resources :muscle_groups, only: [:index]
  resources :exercises, only: [:index, :show]

  resources :routines do
    resources :routine_exercises, only: [:create, :update, :destroy]
  end

  resources :workouts, only: [:index, :show, :create, :update] do
    resources :workout_sets, only: [:create, :update, :destroy]
  end
end
end
