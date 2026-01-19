require 'rails_helper'

RSpec.describe "Products", type: :request do

  let(:user) { create(:user) }

  let!(:product) { create(:product) }

  let(:valid_attributes) { { name: "New Item", price: 10.0, stock_quantity: 5, description: "A test item" } }

  let(:invalid_attributes) { { name: "", price: nil } }

  before { sign_in user, scope: :user }

  describe "GET /products" do

    it "returns success" do

      get products_path

      expect(response).to have_http_status(:success)

    end

  end

  describe "GET /products/:id" do

    it "shows the product" do

      get product_path(product)

      expect(response).to have_http_status(:success)

    end

  end

  describe "GET /products/new" do

    it "returns success" do

      get new_product_path

      expect(response).to have_http_status(:success)

    end

  end

  describe "GET /products/:id/edit" do

    it "returns success" do

      get edit_product_path(product)

      expect(response).to have_http_status(:success)

    end

  end

  describe "POST /products" do

    context "with valid parameters" do

      it "creates a new Product" do

        expect {

          post products_path, params: { product: valid_attributes }

        }.to change(Product, :count).by(1)

        expect(response).to redirect_to(product_path(Product.last))

      end

    end

    context "with invalid parameters" do

      it "does not create a new Product" do

        expect {

          post products_path, params: { product: invalid_attributes }

        }.to change(Product, :count).by(0)

        expect(response).to have_http_status(:unprocessable_entity)

      end

    end

  end

  describe "PATCH /products/:id" do

    context "with valid parameters" do

      it "updates the requested product" do

        patch product_path(product), params: { product: { name: "Updated Name" } }

        product.reload

        expect(product.name).to eq("Updated Name")

        expect(response).to redirect_to(product_path(product))

      end

    end

    context "with invalid parameters" do

      it "renders a response with 422 status" do

        patch product_path(product), params: { product: invalid_attributes }

        expect(response).to have_http_status(:unprocessable_entity)

      end

    end

  end

  describe "DELETE /products/:id" do

    it "destroys the requested product" do

      expect {

        delete product_path(product)

      }.to change(Product, :count).by(-1)

      expect(response).to redirect_to(products_path)

    end

  end

end
 