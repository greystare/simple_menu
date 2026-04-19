class CreateMenuItemIngredients < ActiveRecord::Migration[8.1]
  def change
    create_table :menu_item_ingredients do |t|
      t.references :menu_item, null: false, foreign_key: true
      t.references :ingredient, null: false, foreign_key: true

      t.timestamps
    end
  end
end
