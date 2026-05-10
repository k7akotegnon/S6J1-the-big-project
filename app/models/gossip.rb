class Gossip < ApplicationRecord
  # Chaque potin a un seul auteur [8]
  belongs_to :user

  # Relation N-N avec les Tags via la table intermédiaire GossipTag [7]
  has_many :gossip_tags
  has_many :tags, through: :gossip_tags

  # Un potin peut recevoir plusieurs commentaires et plusieurs likes [7, 9]
  has_many :comments
  has_many :likes
end