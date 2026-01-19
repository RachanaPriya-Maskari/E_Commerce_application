require 'rails_helper'

RSpec.describe "Home", type: :request do

  let(:user) { create(:user) }

  let!(:product) { create(:product, name: "Test Item") }

  describe "GET /" do

    context "when logged in" do

      before { sign_in user, scope: :user }

      it "returns http success" do

        get authenticated_root_path

        expect(response).to have_http_status(:success)

        expect(response.body).to include("Test Item")

      end

      it "can search for products" do

        get authenticated_root_path, params: { query: "Test" }

        expect(response.body).to include("Test Item")

      end

    end

    context "when not logged in" do

      it "redirects to login" do

        get authenticated_root_path

        expect(response).to redirect_to(new_user_session_path)

      end

    end

  end

end
 