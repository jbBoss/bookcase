require 'faker'

10.times do
  Author.create!(
    name: Faker::Book.author,
    email: Faker::Internet.email
  )
end

5.times do
  Publisher.create!(
    name: Faker::Book.publisher,
    country: Faker::Address.country
  )
end

100.times do
  Book.create!(
    title: Faker::Book.title,
    genre: Faker::Book.genre,
    year: rand(1900..2024),
    author: Author.all.sample,
    publisher: Publisher.all.sample
  )
end
