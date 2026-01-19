# class Order < ApplicationRecord
#   belongs_to :user
# end

class Order < ApplicationRecord
 belongs_to :user
 has_many :order_items, dependent: :destroy
end