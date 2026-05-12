# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
ivan = User.create!(name: "Іван", email: "ivan@example.com", password: "12345678")
olga = User.create!(name: "Ольга", email: "olga@example.com", password: "12345678")
andriy = User.create!(name: "Андрій", email: "andriy@example.com", password: "12345678")

ivan.tweets.create!(content: "Мій перший твіт у цій мережі!")
t1 = ivan.tweets.create!(content: "Rails 8 просто неймовірний, чи не так?")

olga.tweets.create!(content: "Сьогодні бачила чудовий захід сонця 🌅")
olga.tweets.create!(content: "Згодна, Іване! Особливо нові фічі з SQLite.", parent: t1)

andriy.tweets.create!(content: "Хто знає хороші курси по Hotwire?")
andriy.tweets.create!(content: "Працюю над новим проектом на WSL.")
