require 'rails_helper'

RSpec.describe User, type: :model do

  describe 'associations' do

    it { should have_one(:cart).dependent(:destroy) }

    it { should have_many(:orders).dependent(:destroy) }

  end

  describe 'callbacks' do

    it 'creates a cart automatically after user registration' do

      user = create(:user)

      expect(user.cart).to be_present

    end

  end

  describe 'validations' do

    it "is valid with a valid email" do

      user = build(:user, email: "test@example.com")

      expect(user).to be_valid

    end

    it "is invalid without an email" do

      user = build(:user, email: nil)

      expect(user).not_to be_valid

    end

  end

end
 