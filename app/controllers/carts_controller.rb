class CartsController < ApplicationController
  before_action :init_cart

  def show
    @items = Product.where(id: @cart.keys).map do |product|
      qty = @cart[product.id.to_s]
      { product: product, quantity: qty.to_i }
    end
  end

  def add
    product_id = params[:product_id].to_s
    @cart[product_id] ||= 0
    @cart[product_id] = @cart[product_id].to_i + 1
    save_cart
    redirect_back fallback_location: products_path, notice: "Товар додано в кошик."
  end

  def update_item
    product_id = params[:product_id].to_s
    qty = params[:quantity].to_i
    if qty <= 0
      @cart.delete(product_id)
    else
      @cart[product_id] = qty
    end
    save_cart
    redirect_to cart_path, notice: "Кількість оновлено."
  end

  def remove
    @cart.delete(params[:product_id].to_s)
    save_cart
    redirect_to cart_path, notice: "Товар видалено."
  end

  private

  def init_cart
    @cart = session[:cart] ||= {}
  end

  def save_cart
    session[:cart] = @cart
  end
end
