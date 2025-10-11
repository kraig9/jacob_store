class OrdersController < ApplicationController
  before_action :set_order, only: [:show, :edit, :update, :destroy]

  def index
    @orders = Current.session.user.orders.order(created_at: :desc)
  end

  def show
  end

  def new
    @order = Current.session.user.orders.build
  end

  def create
    @order = Current.session.user.orders.build(order_params)
    
    if @order.save
      redirect_to user_dashboard_path, notice: 'Order was successfully created.'
    else
      redirect_to user_dashboard_path, alert: 'There was an error creating your order.'
    end
  end

  def edit
  end

  def update
    if @order.update(order_params)
      redirect_to @order, notice: 'Order was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @order.destroy
    redirect_to user_dashboard_path, notice: 'Order was successfully deleted.'
  end

  private

  def set_order
    @order = Current.session.user.orders.find(params[:id])
  end

  def order_params
    params.require(:order).permit(:product_name, :quantity, :price, :notes)
  end
end