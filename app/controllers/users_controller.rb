class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      session[:user_id] = @user.id
      redirect_to root_path, notice: "Реєстрація успішна."
    else
      # якщо помилка валідації – знову показуємо форму
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    # !!! ВАЖЛИВО: permit має збігатися з полями в формі
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end
end
