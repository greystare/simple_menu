class DietaryRestriction < ApplicationRecord
  has_many :menu_item_dietary_restrictions, dependent: :destroy
  has_many :menu_items, through: :menu_item_dietary_restrictions
  has_one_attached :logo
end
