class CreateMenuItemDietaryRestrictions < ActiveRecord::Migration[8.1]
  def change
    create_table :menu_item_dietary_restrictions do |t|
      t.references :menu_item, null: false, foreign_key: true
      t.references :dietary_restriction, null: false, foreign_key: true

      t.timestamps
    end
  end
end
