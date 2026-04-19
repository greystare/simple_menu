class Menu < ApplicationRecord
  has_many :menu_categories, dependent: :destroy
end
