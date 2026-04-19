class CreateDietaryRestrictions < ActiveRecord::Migration[8.1]
  def change
    create_table :dietary_restrictions do |t|
      t.string :name
      t.string :logo

      t.timestamps
    end
  end
end
