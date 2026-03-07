class CafesController < ApplicationController
  before_action :require_login
  before_action :require_admin, only: [:new, :create, :destroy]
   def index
    if params[:search].present?
      @cafes = Cafe.where("area ILIKE ?", "%#{params[:search]}%")
    else
      @cafes = []
    end
  end

  def new
    @cafe = Cafe.new
  end

  def show
    @cafe = Cafe.find(params[:id])
  end

  def create
    @cafe = Cafe.new(cafe_params)
    if @cafe.save
      redirect_to root_path
    else
      render :new
    end
  end

  def destroy
    cafe = Cafe.find(params[:id])
    cafe.destroy
    redirect_to root_path
  end

  private

  def cafe_params
    params.require(:cafe).permit(:name, :rating, :opening_time, :closing_time, :address)
  end


def require_admin
  redirect_to cafes_path unless current_user&.admin?
end
end
