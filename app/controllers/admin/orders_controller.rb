class Admin::OrdersController < ApplicationController
  before_action :require_admin

  def index
    @orders = Order.order(created_at: :desc)
  end

  def new
    @order = Order.new
  end

  def create
    @order = Order.new(order_params)
    @order.user = Current.session.user # or select user in form
    if @order.save
      redirect_to admin_orders_path, notice: "Order created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def require_admin
    unless authenticated? && Current.session.user.admin?
      redirect_to root_path, alert: "Admins only."
    end
  end

  def order_params
    params.require(:order).permit(:product_name, :quantity, :price, :notes)
  end
end
