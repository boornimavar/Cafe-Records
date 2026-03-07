class User < ApplicationRecord
    has_secure_password 
     has_many :favorites
  has_many :favorite_cafes, through: :favorites, source: :cafe
end
