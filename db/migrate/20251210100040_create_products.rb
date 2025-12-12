class CreateProducts < ActiveRecord::Migration[7.1]
  def change
    create_table :products do |t|
      t.string  :name,         null: false
      t.string  :brand
      t.string  :product_type, null: false  # "tire" або "disk"
      t.text    :description
      t.decimal :price, precision: 10, scale: 2, null: false
      t.integer :diameter
      t.string  :image_url

      t.timestamps
    end
  end
end
