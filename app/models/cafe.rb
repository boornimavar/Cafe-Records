class Cafe < ApplicationRecord
  self.table_name = "cafes"
  has_many :favorites
  has_many :users_who_favorited, through: :favorites, source: :user
end
