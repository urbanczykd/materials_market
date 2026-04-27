class CreateHardwares < ActiveRecord::Migration[8.1]
  def change
    create_table :hardwares do |t|
      t.string :title
      t.text :body
      t.integer :quantity
      t.string :quantity_unit
      t.decimal :lowest_bid

      t.timestamps
    end
  end
end
