class CartsController < ApplicationController
 before_action :authenticate_user!
 def show
   @cart = current_user.cart
 end
 def add_item
   @cart = current_user.cart
   product = Product.find(params[:product_id])
   current_item = @cart.cart_items.find_by(product: product)
   if current_item
     current_item.increment!(:quantity)
   else
     @cart.cart_items.create(product: product, quantity: 1)
   end
   redirect_to cart_path, notice: "Added #{product.name} to cart."
 end
 def remove_item
   item = current_user.cart.cart_items.find(params[:id])
   item.destroy
   redirect_to cart_path, notice: "Item removed."
 end
end