Rails.application.routes.draw do
  root "pages#home"

  # Реєстрація / логін
  get  "/signup", to: "users#new",    as: :signup
  post "/signup", to: "users#create"
  get  "/register", to: "users#new",    as: :register
  post "/register", to: "users#create"
  get    "/login",  to: "sessions#new",    as: :login
  post   "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy", as: :logout

  resources :products, only: %i[index show]

  resource :cart, only: :show, controller: "carts"
  post   "/cart/add/:product_id",    to: "carts#add",         as: :add_to_cart
  patch  "/cart/update/:product_id", to: "carts#update_item", as: :update_cart_item
  delete "/cart/remove/:product_id", to: "carts#remove",      as: :remove_from_cart

  resources :orders, only: [:new, :create, :show] do
  post :pay, on: :member
end


 namespace :admin do
  resources :products, only: [:index, :new, :create, :edit, :update, :destroy]
  resources :orders, only: [:index, :show, :update]
end

end
