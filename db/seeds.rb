# db/seeds.rb

# Clear existing data
MenuItemDietaryRestriction.destroy_all
MenuItemIngredient.destroy_all
MenuItem.destroy_all
MenuCategory.destroy_all
Menu.destroy_all
DietaryRestriction.destroy_all
Ingredient.destroy_all

puts "Creating Dietary Restrictions..."
vegan = DietaryRestriction.create!(name: "Vegan")
gluten_free = DietaryRestriction.create!(name: "Gluten-Free")
nut_free = DietaryRestriction.create!(name: "Nut-Free")
spicy = DietaryRestriction.create!(name: "Spicy")

puts "Creating Ingredients..."
avocado = Ingredient.create!(name: "Avocado", category: "Vegetable")
sourdough = Ingredient.create!(name: "Sourdough Bread", category: "Grain")
chili_flakes = Ingredient.create!(name: "Chili Flakes", category: "Spice")
rice = Ingredient.create!(name: "Arborio Rice", category: "Grain")
mushrooms = Ingredient.create!(name: "Wild Mushrooms", category: "Vegetable")
truffle_oil = Ingredient.create!(name: "Truffle Oil", category: "Oil")
quinoa = Ingredient.create!(name: "Quinoa", category: "Grain")
sweet_potato = Ingredient.create!(name: "Sweet Potato", category: "Vegetable")
kale = Ingredient.create!(name: "Kale", category: "Vegetable")
chickpeas = Ingredient.create!(name: "Chickpeas", category: "Legume")
acai = Ingredient.create!(name: "Acai Berry", category: "Fruit")
cucumber = Ingredient.create!(name: "Cucumber", category: "Vegetable")
apple = Ingredient.create!(name: "Green Apple", category: "Fruit")

puts "Creating Menu..."
main_menu = Menu.create!(name: "Green Bistro Main Menu")

puts "Creating Categories..."
appetizers = MenuCategory.create!(name: "Appetizers", menu: main_menu)
mains = MenuCategory.create!(name: "Mains", menu: main_menu)
desserts = MenuCategory.create!(name: "Desserts", menu: main_menu)
drinks = MenuCategory.create!(name: "Drinks", menu: main_menu)

puts "Creating Menu Items..."

# Avocado Toast
avocado_toast = MenuItem.create!(
  name: "Avocado Toast",
  description: "Sourdough bread with mashed avocado, chili flakes, and sprouts.",
  price: 14.50,
  calories: 320,
  protein: 8,
  carbohydrates: 45,
  fat: 12,
  is_available: true,
  menu_category: appetizers
)
avocado_toast.dietary_restrictions << [ vegan, spicy ]
avocado_toast.ingredients << [ avocado, sourdough, chili_flakes ]

# Truffle Risotto
risotto = MenuItem.create!(
  name: "Truffle Risotto",
  description: "Creamy arborio rice with wild mushrooms and truffle oil.",
  price: 18.50,
  calories: 450,
  protein: 12,
  carbohydrates: 60,
  fat: 18,
  is_available: true,
  menu_category: mains
)
risotto.dietary_restrictions << [ gluten_free ]
risotto.ingredients << [ rice, mushrooms, truffle_oil ]

# Zen Buddha Bowl
bowl = MenuItem.create!(
  name: "Zen Buddha Bowl",
  description: "Quinoa, roasted sweet potato, kale, chickpeas, and tahini dressing.",
  price: 16.00,
  calories: 380,
  protein: 15,
  carbohydrates: 55,
  fat: 10,
  is_available: true,
  menu_category: mains
)
bowl.dietary_restrictions << [ vegan, gluten_free ]
bowl.ingredients << [ quinoa, sweet_potato, kale, chickpeas ]

# Berry Bliss Acai
acai_bowl = MenuItem.create!(
  name: "Berry Bliss Acai",
  description: "Organic acai blend with house-made granola and seasonal berries.",
  price: 12.50,
  calories: 290,
  protein: 6,
  carbohydrates: 50,
  fat: 8,
  is_available: true,
  menu_category: desserts
)
acai_bowl.dietary_restrictions << [ vegan ]
acai_bowl.ingredients << [ acai ]

# Green Glow Juice
juice = MenuItem.create!(
  name: "Green Glow Juice",
  description: "Kale, cucumber, green apple, ginger, and lemon cold-pressed.",
  price: 8.00,
  calories: 120,
  protein: 2,
  carbohydrates: 28,
  fat: 0,
  is_available: true,
  menu_category: drinks
)
juice.dietary_restrictions << [ vegan, gluten_free ]
juice.ingredients << [ kale, cucumber, apple ]

puts "Seeding complete!"
