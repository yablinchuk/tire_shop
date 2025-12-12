class CreateOrders < ActiveRecord::Migration[7.1]
  def change
    create_table :orders do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name,    null: false
      t.string :phone,   null: false
      t.text   :address, null: false
      t.string :status,  null: false, default: "new" # new / processing / completed

      t.timestamps
    end
  end
end
