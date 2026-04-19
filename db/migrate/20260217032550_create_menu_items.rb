class CreateMenuItems < ActiveRecord::Migration[8.1]
  def change
    create_table :menu_items do |t|
      t.string :name
      t.references :menu_category, null: false, foreign_key: true
      t.text :description
      t.decimal :price
      t.integer :calories
      t.integer :protein
      t.integer :carbohydrates
      t.integer :fat
      t.boolean :is_available

      t.timestamps
    end
  end
end
