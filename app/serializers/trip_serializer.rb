class TripSerializer
  include JSONAPI::Serializer

  attributes :name, :image_url, :short_description, :rating
end