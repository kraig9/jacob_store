class CreateOrders < ActiveRecord::Migration[8.0]
  def change
    create_table :orders do |t|
      t.references :user, null: false, foreign_key: true
      t.string :product_name
      t.integer :quantity
      t.decimal :price
      t.string :status
      t.text :notes

      t.timestamps
    end
  end
end
