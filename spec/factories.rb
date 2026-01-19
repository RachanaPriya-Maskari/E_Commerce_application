FactoryBot.define do

  factory :user do

    email { Faker::Internet.email }

    password { "password123" }

  end

  factory :product do

    name { Faker::Commerce.product_name }

    description { Faker::Lorem.sentence }

    price { Faker::Commerce.price(range: 10.0..100.0) }

    stock_quantity { 10 }

    after(:build) do |product|

      product.image.attach(

        io: File.open(Rails.root.join('test', 'fixtures', 'files', 'sample.jpg')),

        filename: 'sample.jpg',

        content_type: 'image/jpeg'

      ) rescue nil # Skip if file missing, but try to have a dummy image in test/fixtures/files/

    end

  end

  factory :cart do

    association :user

  end

  factory :cart_item do

    association :cart

    association :product

    quantity { 1 }

  end

  factory :order do

    association :user

    status { "pending" }

    total_price { 0.0 }

  end

end
 