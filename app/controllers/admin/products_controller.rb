class Admin::ProductsController < ApplicationController
  before_action :require_admin

  def index
    @products = Product.order(created_at: :desc)
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to admin_products_path, notice: "Product created."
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
      redirect_to admin_products_path, notice: "Product updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product = Product.find(params[:id])
    @product.destroy
    redirect_to admin_products_path, notice: "Product deleted."
  end

  private

  def require_admin
    unless authenticated? && Current.session.user.admin?
      redirect_to root_path, alert: "Admins only."
    end
  end

  def product_params
    params.require(:product).permit(:title, :description, :price, :image_url, :available)
  end
end
