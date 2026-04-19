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

ActiveRecord::Schema[8.1].define(version: 2026_04_19_144000) do
  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "dietary_restrictions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "logo"
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_dietary_restrictions_on_name"
  end

  create_table "ingredients", force: :cascade do |t|
    t.string "category"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["category"], name: "index_ingredients_on_category"
    t.index ["name"], name: "index_ingredients_on_name"
  end

  create_table "menu_categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "menu_id", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["menu_id"], name: "index_menu_categories_on_menu_id"
  end

  create_table "menu_item_dietary_restrictions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "dietary_restriction_id", null: false
    t.integer "menu_item_id", null: false
    t.datetime "updated_at", null: false
    t.index ["dietary_restriction_id"], name: "index_menu_item_dietary_restrictions_on_dietary_restriction_id"
    t.index ["menu_item_id", "dietary_restriction_id"], name: "idx_on_menu_item_id_dietary_restriction_id_1250eb199c", unique: true
    t.index ["menu_item_id"], name: "index_menu_item_dietary_restrictions_on_menu_item_id"
  end

  create_table "menu_item_ingredients", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "ingredient_id", null: false
    t.integer "menu_item_id", null: false
    t.datetime "updated_at", null: false
    t.index ["ingredient_id"], name: "index_menu_item_ingredients_on_ingredient_id"
    t.index ["menu_item_id", "ingredient_id"], name: "index_menu_item_ingredients_on_menu_item_id_and_ingredient_id", unique: true
    t.index ["menu_item_id"], name: "index_menu_item_ingredients_on_menu_item_id"
  end

  create_table "menu_items", force: :cascade do |t|
    t.integer "calories"
    t.integer "carbohydrates"
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "fat"
    t.boolean "is_available"
    t.integer "menu_category_id", null: false
    t.string "name"
    t.decimal "price"
    t.integer "protein"
    t.datetime "updated_at", null: false
    t.index ["menu_category_id"], name: "index_menu_items_on_menu_category_id"
  end

  create_table "menus", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "menu_categories", "menus"
  add_foreign_key "menu_item_dietary_restrictions", "dietary_restrictions"
  add_foreign_key "menu_item_dietary_restrictions", "menu_items"
  add_foreign_key "menu_item_ingredients", "ingredients"
  add_foreign_key "menu_item_ingredients", "menu_items"
  add_foreign_key "menu_items", "menu_categories"
end
