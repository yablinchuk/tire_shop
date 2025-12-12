class AddPaymentToOrders < ActiveRecord::Migration[7.1]
  def change
    add_column :orders, :payment_method, :string, null: false, default: "cod" # cod = cash on delivery
    add_column :orders, :paid, :boolean, null: false, default: false
  end
end
