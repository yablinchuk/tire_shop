class Product < ApplicationRecord
  PRODUCT_TYPES = %w[tire disk].freeze

  validates :name, :product_type, :price, presence: true
  validates :product_type, inclusion: { in: PRODUCT_TYPES }
  validates :price, numericality: { greater_than_or_equal_to: 0 }
end
