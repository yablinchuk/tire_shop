# app/controllers/admin/orders_controller.rb
module Admin
  class OrdersController < ApplicationController
    before_action :require_admin

    def index
      @orders = Order.order(created_at: :desc)
    end

    def show
      @order = Order.find(params[:id])
    end

    def update
      @order = Order.find(params[:id])

      if @order.update(order_params)
        redirect_to admin_order_path(@order), notice: "Замовлення оновлено"
      else
        render :show
      end
    end

    private

    def require_admin
      unless current_user&.admin?
        redirect_to root_path, alert: "Доступ заборонено"
      end
    end

    def order_params
      params.require(:order).permit(:status, :paid)
    end
  end
end
