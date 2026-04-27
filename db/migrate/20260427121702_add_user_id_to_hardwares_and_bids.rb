class AddUserIdToHardwaresAndBids < ActiveRecord::Migration[8.1]
  def change
    add_column :hardwares, :user_id, :integer
    add_index :hardwares, :user_id

    add_column :bids, :user_id, :integer
    add_index :bids, :user_id
  end
end
