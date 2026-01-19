require 'open-uri'

require 'json'

# 1. Clear existing data

puts "Cleaning database..."

OrderItem.destroy_all

Order.destroy_all

CartItem.destroy_all

Cart.destroy_all

Product.destroy_all

puts "Fetching products from FakeStoreAPI..."

url = "https://fakestoreapi.com/products"

products = JSON.parse(URI.open(url).read)

products.each do |p|

  puts "Creating: #{p['title']}"

  # 2. Create the product WITHOUT the image first

  product = Product.new(

    name: p['title'],

    price: p['price'], 

    description: p['description'],

    stock_quantity: rand(10..100) # The API doesn't give stock, so we randomize it

  )

  # 3. Download and Attach the image

  begin

    downloaded_image = URI.open(p['image'])

    product.image.attach(

      io: downloaded_image, 

      filename: "product_#{p['id']}.jpg",

      content_type: 'image/jpeg' 

    )

    product.save!

    puts "  ✅ Saved!"

  rescue OpenURI::HTTPError => e

    puts "  ⚠️ Could not download image for #{p['title']}. Saving without image."

    product.save!

  end

end

puts "Done! Created #{Product.count} products."
 