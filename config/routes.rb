Rails.application.routes.draw do
  resources :reports do
    collection do
      get :deleted
    end

    member do
      patch :restore
      delete :permanent_delete
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check

  root "reports#index"
end