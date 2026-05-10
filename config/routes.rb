Rails.application.routes.draw do
  # Page d'accueil : affiche l'index des potins
  root 'gossips#index'

  # Pages statiques
  get '/team', to: 'static_pages#team'
  get '/contact', to: 'static_pages#contact'
  
  # Route dynamique pour la bienvenue
  get '/welcome/:first_name', to: 'static_pages#welcome'

  # Ressources REST pour les potins et les utilisateurs
  resources :gossips, only: [:show]
  resources :users, only: [:show]
end
