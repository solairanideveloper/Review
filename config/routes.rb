Rails.application.routes.draw do
  devise_for :users
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)

  root 'books#index'

  get 'profile', to: 'users#show'
  
  resources :books, only: [:index, :show] do
    resources :reviews, only: [:create, :edit, :update, :destroy]
  end

  resources :users, only: [:show, :edit, :update, :destroy]

  namespace :api do
    resources :books, only: [:index]
  end
end
