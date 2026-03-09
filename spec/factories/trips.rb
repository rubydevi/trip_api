FactoryBot.define do
  factory :trip do
    name { Faker::Lorem.unique.word }
    image_url { "https://example.com/image.jpg" }
    short_description { "Short description" }
    long_description { "Long description of the trip." }
    rating { rand(1..5) }
  end
end