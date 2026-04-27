Rails.application.routes.draw do
  resources :hardwares do
    resources :bids, only: [ :create ]
    member do
      patch :close
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check

  root "hardwares#index"
end
