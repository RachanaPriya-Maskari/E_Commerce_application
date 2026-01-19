require 'rails_helper'

RSpec.describe "Carts", type: :request do

  let(:user) { create(:user) }

  let(:product) { create(:product) }

  before { sign_in user, scope: :user }

  describe "GET /cart" do

    it "shows the cart" do

      get cart_path

      expect(response).to have_http_status(:success)

    end

  end

  describe "POST /cart/add_item" do

    it "adds item to cart" do

      expect {

        post add_item_cart_path(product_id: product.id)

      }.to change(CartItem, :count).by(1)

      expect(response).to redirect_to(cart_path)

    end

    it "increments quantity if item exists" do

      create(:cart_item, cart: user.cart, product: product, quantity: 1)

      expect {

        post add_item_cart_path(product_id: product.id)

      }.not_to change(CartItem, :count)

      expect(user.cart.cart_items.first.quantity).to eq(2)

    end

  end

  describe "DELETE /cart/remove_item" do

    it "removes item from cart" do

      item = create(:cart_item, cart: user.cart, product: product)

      expect {

        delete remove_item_cart_path(item.id)

      }.to change(CartItem, :count).by(-1)

      expect(response).to redirect_to(cart_path)

    end

  end

end
 