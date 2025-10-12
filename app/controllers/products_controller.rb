class ProductsController < ApplicationController
  allow_unauthenticated_access only: %i[index show]

  def index
    @products = Product.available.order(created_at: :desc)
  end

  def show
    @product = Product.find(params[:id])
  end
end
