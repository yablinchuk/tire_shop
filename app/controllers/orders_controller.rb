class OrdersController < ApplicationController
  # Сторінка оформлення замовлення
  def new
    # якщо користувач не залогінений – відправляємо на сторінку входу
    unless logged_in?
      redirect_to login_path, alert: "Спочатку увійдіть у свій акаунт, щоб оформити замовлення."
      return
    end

    @order = Order.new
  end

  # Створення замовлення
  def create
    unless logged_in?
      redirect_to login_path, alert: "Спочатку увійдіть у свій акаунт, щоб оформити замовлення."
      return
    end

    @order = Order.new(order_params)

    # 🔗 Прив’язуємо замовлення до поточного користувача
    @order.user = current_user

    if @order.save
      # якщо є кошик у сесії – можна очистити
      session[:cart] = {} if session[:cart].is_a?(Hash)

      redirect_to @order, notice: "Замовлення успішно оформлено."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Перегляд замовлення
  def show
    @order = Order.find(params[:id])
  end

  private

  def order_params
    params.require(:order).permit(:name, :phone, :address, :payment_method)
  end

  # Допоміжні методи – у тебе, швидше за все, вже є щось подібне
  def logged_in?
    defined?(current_user) && current_user.present?
  end
end
