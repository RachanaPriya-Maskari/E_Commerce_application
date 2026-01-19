# Rails.application.routes.draw do
#   get "home/index"
#   resources :products
#   devise_for :users
#   # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

#   # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
#   # Can be used by load balancers and uptime monitors to verify that the app is live.
#   get "up" => "rails/health#show", as: :rails_health_check

#   # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
#   # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
#   # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

#   # Defines the root path route ("/")
#   # root "posts#index"
# end

# Rails.application.routes.draw do
#  devise_for :users
#  resources :products
#  resource :cart, only: [:show] do
#    post 'add_item/:product_id', to: 'carts#add_item', as: :add_item
#    delete 'remove_item/:id', to: 'carts#remove_item', as: :remove_item
#  end
#  resources :orders, only: [:index, :show, :create]
#  authenticated :user do
#    root to: 'home#index', as: :authenticated_root
#  end
#  devise_scope :user do
#    root to: "devise/sessions#new"
#  end
# end

# Rails.application.routes.draw do
#  # 1. Devise Authentication
#  devise_for :users
#  # 2. Product Management
#  resources :products
#  # 3. Cart Management (Singular resource)
#  resource :cart, only: [:show] do
#    post 'add_item/:product_id', to: 'carts#add_item', as: :add_item
#    delete 'remove_item/:id', to: 'carts#remove_item', as: :remove_item
#  end
#  # 4. Order Management
#  resources :orders, only: [:index, :show, :create]
#  # 5. Root Paths
#  authenticated :user do
#    root to: 'home#index', as: :authenticated_root
#  end
#  devise_scope :user do
#    root to: "devise/sessions#new"
#  end
# end

Rails.application.routes.draw do
 devise_for :users
 resources :products
 resource :cart, only: [:show] do
   post 'add_item/:product_id', to: 'carts#add_item', as: :add_item
   delete 'remove_item/:id', to: 'carts#remove_item', as: :remove_item
 end
 resources :orders, only: [:index, :show, :create]
 # 1. For Logged In Users (Keeps your 'authenticated_root_path' helper working)
 authenticated :user do
   root to: 'home#index', as: :authenticated_root
 end
 # 2. For Everyone Else (The Fix)
 # Instead of showing the login page directly, we send them to Home.
 # The HomeController will then see they aren't logged in and REDIRECT them.
 root to: 'home#index'
end