class CafesController < ApplicationController
  def index
    @cafes = Cafe.all
  end

  def new
    @cafe = Cafe.new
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
end
