# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require 'faker'

Tag.destroy_all
Gossip.destroy_all
City.destroy_all
User.destroy_all

tags = 10.times.map do
  Tag.create!(
    title: "##{Faker::Lorem.word.capitalize}"
  )
end

cities = 10.times.map do
  City.create!(
    name: Faker::Address.city,
    zip_code: Faker::Address.zip_code
  )
end

users = 10.times.map do
  User.create!(
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    description: Faker::Lorem.paragraph,
    email: Faker::Internet.email,
    age: Faker::Number.between(from: 18, to: 80),
    city: cities.sample
  )
end

gossips = 20.times.map do
  gossip = Gossip.create!(
    title: Faker::Lorem.words(number: 3).join(' ').capitalize, 
    content: Faker::Lorem.paragraph,
    user: users.sample
  )
  gossip.tags << tags.sample  

  gossip 
end

puts "Seed terminé avec succès !"