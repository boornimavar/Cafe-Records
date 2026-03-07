class FavoritesController < ApplicationController
  before_action :require_login

  def create
    cafe = Cafe.find(params[:cafe_id])
    current_user.favorites.create(cafe: cafe)

    redirect_to cafe_path(cafe)
  end

  def destroy
    favorite = current_user.favorites.find(params[:id])
    cafe = favorite.cafe
    favorite.destroy

    redirect_to cafe_path(cafe)
  end
end