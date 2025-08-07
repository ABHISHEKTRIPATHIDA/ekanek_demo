Rails.application.routes.draw do
  devise_for :users
  resources :file_uploads
  get '/public/:tiny_url', to: 'public#show', as: :public_file
  root "file_uploads#index"
end
