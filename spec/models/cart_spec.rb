require 'rails_helper'

RSpec.describe Cart, type: :model do

  let(:cart) { create(:cart) }

  let(:product) { create(:product, price: 10.0) }

  it 'calculates total price correctly' do

    create(:cart_item, cart: cart, product: product, quantity: 2) # 20.0

    create(:cart_item, cart: cart, product: create(:product, price: 5.0), quantity: 1) # 5.0

    expect(cart.total_price).to eq(25.0)

  end

end
 