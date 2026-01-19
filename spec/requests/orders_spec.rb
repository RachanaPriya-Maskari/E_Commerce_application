require 'rails_helper'

RSpec.describe "Orders", type: :request do

  let(:user) { create(:user) }

  let(:product) { create(:product, price: 10.0) }

  before { sign_in user, scope: :user }

  describe "POST /orders" do

    context "with valid cart" do

      before do

        create(:cart_item, cart: user.cart, product: product, quantity: 2)

      end

      it "creates an order and clears cart" do

        expect {

          post orders_path

        }.to change(Order, :count).by(1)

        # Check Order Details

        order = Order.last

        expect(order.total_price).to eq(20.0)

        expect(order.order_items.count).to eq(1)

        # Check Cart Cleared

        expect(user.cart.cart_items.count).to eq(0)

        expect(response).to redirect_to(order_path(order))

      end

    end

    context "with empty cart" do

      it "redirects back to cart" do

        post orders_path

        expect(response).to redirect_to(cart_path)

        expect(flash[:alert]).to be_present

      end

    end

  end

  describe "GET /orders" do

    it "lists user orders" do

      create(:order, user: user)

      get orders_path

      expect(response).to have_http_status(:success)

    end

  end

end
 