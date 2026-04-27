class CreateContactDetails < ActiveRecord::Migration[8.1]
  def change
    create_table :contact_details do |t|
      t.string :name
      t.string :address
      t.string :phone
      t.string :email
      t.references :contactable, polymorphic: true, null: false

      t.timestamps
    end
  end
end
