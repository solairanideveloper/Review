# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb
AdminUser.create!(email: 'admin@example.com', password: 'password', password_confirmation: 'password')
# db/seeds.rb
a1 = Author.create!(name: "J.K. Rowling")
a2 = Author.create!(name: "Agatha Christie")

g1 = Genre.create!(name: "Fantasy")
g2 = Genre.create!(name: "Mystery")
g3 = Genre.create!(name: "Adventure")

b1 = Book.create!(title: "Harry Potter", author: a1)
b1.genres << [g1, g3]

b2 = Book.create!(title: "Murder on the Orient Express", author: a2)
b2.genres << g2
