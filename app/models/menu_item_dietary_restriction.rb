class MenuItemDietaryRestriction < ApplicationRecord
  belongs_to :menu_item
  belongs_to :dietary_restriction
end
