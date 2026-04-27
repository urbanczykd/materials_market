class AddStatusToHardwares < ActiveRecord::Migration[8.1]
  def change
    add_column :hardwares, :status, :string, default: "open", null: false
  end
end
