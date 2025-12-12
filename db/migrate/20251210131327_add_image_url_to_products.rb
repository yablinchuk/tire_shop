class AddImageUrlToProducts < ActiveRecord::Migration[7.1]
  def change
    unless column_exists?(:products, :image_url)
      add_column :products, :image_url, :string
    end
  end
end
