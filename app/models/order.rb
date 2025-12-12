class Order < ApplicationRecord
  belongs_to :user

  validates :name, :phone, :address, presence: true
  validates :payment_method, inclusion: { in: %w[cash card] }
end
def total_price
  return 0 unless respond_to?(:order_items)
  order_items.includes(:product).sum { |i| i.quantity.to_i * i.product.price.to_f }
end
