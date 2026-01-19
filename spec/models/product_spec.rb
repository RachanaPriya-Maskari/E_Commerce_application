require 'rails_helper'

RSpec.describe Product, type: :model do

  describe 'validations' do

    it "is valid with valid attributes" do

      product = build(:product)

      expect(product).to be_valid

    end

    it "is invalid without a name" do

      product = build(:product, name: nil)

      expect(product).not_to be_valid

    end

    it "is invalid without a price" do

      product = build(:product, price: nil)

      expect(product).not_to be_valid

    end

    it "is invalid without stock quantity" do

      product = build(:product, stock_quantity: nil)

      expect(product).not_to be_valid

    end

  end

  describe 'search scope' do

    let!(:product1) { create(:product, name: "Ruby Mug", description: "Red coding mug") }

    let!(:product2) { create(:product, name: "Java Tee", description: "Blue shirt") }

    it 'finds products by name' do

      expect(Product.search_by_term('Ruby')).to include(product1)

      expect(Product.search_by_term('Ruby')).not_to include(product2)

    end

    it 'finds products by description' do

      expect(Product.search_by_term('coding')).to include(product1)

    end

    it 'returns all products when search term is empty' do

      # Depending on implementation, might return all or none. 

      # Usually handled in controller, but good to test empty scope if it exists.

      expect(Product.search_by_term("")).to include(product1, product2)

    end

  end

end
 