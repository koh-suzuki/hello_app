Rails.application.routes.draw do
  root "books#index"

  resources :books do
    resources :notes, only: %i[create destroy]
  end

  resources :reviews, only: %i[index show]
end
