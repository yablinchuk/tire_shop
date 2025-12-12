module Admin
  class ProductsController < Admin::BaseController
    def index
      @products = Product.order(created_at: :desc)
    end

    def new
      @product = Product.new
    end

    def create
      @product = Product.new(product_params)
      if @product.save
        redirect_to admin_products_path, notice: "Товар додано."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @product = Product.find(params[:id])
    end

    def update
      @product = Product.find(params[:id])
      if @product.update(product_params)
        redirect_to admin_products_path, notice: "Товар оновлено."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      product = Product.find(params[:id])
      product.destroy
      redirect_to admin_products_path, notice: "Товар видалено."
    end

    private

    def product_params
      # під твою модель: name, price, category/тип, image_url, description
      params.require(:product).permit(:name, :price, :product_type, :image_url, :description)
    end
  end
end
