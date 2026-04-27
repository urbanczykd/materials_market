# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_27_121702) do
  create_table "bids", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "hardware_id", null: false
    t.decimal "price"
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["hardware_id"], name: "index_bids_on_hardware_id"
    t.index ["user_id"], name: "index_bids_on_user_id"
  end

  create_table "contact_details", force: :cascade do |t|
    t.string "address"
    t.integer "contactable_id", null: false
    t.string "contactable_type", null: false
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name"
    t.string "phone"
    t.datetime "updated_at", null: false
    t.index ["contactable_type", "contactable_id"], name: "index_contact_details_on_contactable"
  end

  create_table "hardwares", force: :cascade do |t|
    t.text "body"
    t.datetime "created_at", null: false
    t.decimal "lowest_bid"
    t.integer "quantity"
    t.string "quantity_unit"
    t.string "status", default: "open", null: false
    t.string "title"
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["user_id"], name: "index_hardwares_on_user_id"
  end

  add_foreign_key "bids", "hardwares"
end
