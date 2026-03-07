class UsersController < ApplicationController

  def new
    @user = User.new
  end

  def show
  @user = current_user
end

  def create
    @user = User.new(user_params)
    # session[:user_id] = @user.id

    if @user.save!
      redirect_to cafes_path
    else
      puts @user.errors.full_messages
      render :new
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end

end