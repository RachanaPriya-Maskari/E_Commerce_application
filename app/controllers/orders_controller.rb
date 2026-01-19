class OrdersController < ApplicationController
 before_action :authenticate_user!
 def index
   @orders = current_user.orders.order(created_at: :desc)
 end
 def show
   @order = current_user.orders.find(params[:id])
 end
 def create
   cart = current_user.cart
   if cart.cart_items.empty?
     redirect_to cart_path, alert: "Cart is empty"
     return
   end
   ActiveRecord::Base.transaction do
     @order = current_user.orders.create!(
       status: 'pending',
       total_price: cart.total_price
     )
     cart.cart_items.each do |item|
       @order.order_items.create!(
         product: item.product,
         quantity: item.quantity,
         price_at_purchase: item.product.price
       )
     end
     cart.cart_items.destroy_all
   end
   redirect_to order_path(@order), notice: "Order placed successfully!"
 end
end