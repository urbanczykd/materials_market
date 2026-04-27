class CreateBids < ActiveRecord::Migration[8.1]
  def change
    create_table :bids do |t|
      t.references :hardware, null: false, foreign_key: true
      t.decimal :price

      t.timestamps
    end
  end
end
