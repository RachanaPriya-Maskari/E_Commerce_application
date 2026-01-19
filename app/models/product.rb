
class Product < ApplicationRecord
    has_one_attached :image
    has_many :order_items
    validates :name, :price, :stock_quantity, presence: true
    # Postgres-specific case-insensitive search (ILIKE)
    scope :search_by_term, ->(term) {
    where("name ILIKE ? OR description ILIKE ?", "%#{term}%", "%#{term}%")
    }
end