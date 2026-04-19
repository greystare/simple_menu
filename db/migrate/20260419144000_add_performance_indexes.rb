class AddPerformanceIndexes < ActiveRecord::Migration[8.1]
  def change
    # Composite unique indexes for join tables to prevent duplicates and speed up JOINs
    add_index :menu_item_ingredients, [:menu_item_id, :ingredient_id], unique: true
    add_index :menu_item_dietary_restrictions, [:menu_item_id, :dietary_restriction_id], unique: true

    # String indexing on lookup tables for fast text filtering
    add_index :ingredients, :name 
    add_index :ingredients, :category
    add_index :dietary_restrictions, :name
  end
end
