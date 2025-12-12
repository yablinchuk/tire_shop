class ProductsController < ApplicationController
  def index
    @products = Product.all

    if params[:product_type].present?
      @products = @products.where(product_type: params[:product_type])
    end

    if params[:brand].present?
      @products = @products.where(brand: params[:brand])
    end

    if params[:diameter].present?
      @products = @products.where(diameter: params[:diameter])
    end
  end

  def show
    @product = Product.find(params[:id])
  end
end
