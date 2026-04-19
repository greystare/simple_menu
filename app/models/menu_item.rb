class MenuItem < ApplicationRecord
  belongs_to :menu_category
  has_many :menu_item_dietary_restrictions, dependent: :destroy
  has_many :dietary_restrictions, through: :menu_item_dietary_restrictions
  has_many :menu_item_ingredients, dependent: :destroy
  has_many :ingredients, through: :menu_item_ingredients

  has_one_attached :image
end
