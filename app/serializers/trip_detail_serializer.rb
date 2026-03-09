class TripDetailSerializer
  include JSONAPI::Serializer

  attributes :name, :image_url, :short_description, :long_description, :rating
end