# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#

# Sample Users
user1 = User.find_or_create_by!(email: 'alice@example.com')
user2 = User.find_or_create_by!(email: 'bob@example.com')

# Sample Products
products = Product.create!([
{
  name: "T-shirt",
  description: "Comfortable cotton t-shirt",
  price: 19.99,
  stock: 100,
  image_url: "https://via.placeholder.com/150"
},
	{ name: 'Jeans', description: 'Blue denim jeans', price: 49.99, stock: 50 , image_url: "https://via.placeholder.com/150"},
	{ name: 'Sneakers', description: 'Running shoes', price: 79.99, stock: 30 , image_url: "https://via.placeholder.com/150"},
	{ name: 'Hat', description: 'Stylish summer hat', price: 15.99, stock: 75, image_url: "https://via.placeholder.com/150" }
])

# Sample Cart for user1
cart = Cart.create!(user: user1)
CartItem.create!(cart: cart, product: products[0], quantity: 2)
CartItem.create!(cart: cart, product: products[2], quantity: 1)

# Sample Order for user2
order = Order.create!(user: user2, total: 129.97, status: 'paid')
OrderItem.create!(order: order, product: products[1], quantity: 1, price: 49.99)
OrderItem.create!(order: order, product: products[2], quantity: 1, price: 79.99)
