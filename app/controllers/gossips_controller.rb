class GossipsController < ApplicationController
  def index
    # Récupère tous les potins pour les afficher sur l'accueil (index.html.erb)
    @gossips = Gossip.all
  end

  def show
    # Récupère un potin spécifique via son ID passé dans l'URL et l'affiche sur la page show
    @gossip = Gossip.find(params[:id])
  end
end
