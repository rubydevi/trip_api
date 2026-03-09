require 'rails_helper'

RSpec.describe Trip, type: :model do
  let(:valid_attributes) do
    {
      name: "Unique Trip #{SecureRandom.hex(4)}",
      short_description: "Short description",
      long_description: "Long description",
      image_url: "https://example.com/image.jpg",
      rating: 3
    }
  end

  describe "validations" do
    it "is valid with valid attributes" do
      trip = Trip.new(valid_attributes)
      expect(trip).to be_valid
    end

    it "is invalid without a name" do
      trip = Trip.new(valid_attributes.merge(name: nil))
      expect(trip).not_to be_valid
      expect(trip.errors[:name]).to include("can't be blank")
    end

    it "is invalid without a short_description" do
      trip = Trip.new(valid_attributes.merge(short_description: nil))
      expect(trip).not_to be_valid
      expect(trip.errors[:short_description]).to include("can't be blank")
    end

    it "is invalid without a long_description" do
      trip = Trip.new(valid_attributes.merge(long_description: nil))
      expect(trip).not_to be_valid
      expect(trip.errors[:long_description]).to include("can't be blank")
    end

    it "is invalid without an image_url" do
      trip = Trip.new(valid_attributes.merge(image_url: nil))
      expect(trip).not_to be_valid
      expect(trip.errors[:image_url]).to include("can't be blank")
    end

    it "is invalid without a rating" do
      trip = Trip.new(valid_attributes.merge(rating: nil))
      expect(trip).not_to be_valid
      expect(trip.errors[:rating]).to include("can't be blank")
    end

    it "is invalid if rating is less than 1" do
      trip = Trip.new(valid_attributes.merge(rating: 0))
      expect(trip).not_to be_valid
      expect(trip.errors[:rating]).to include("must be greater than or equal to 1")
    end

    it "is invalid if rating is greater than 5" do
      trip = Trip.new(valid_attributes.merge(rating: 6))
      expect(trip).not_to be_valid
      expect(trip.errors[:rating]).to include("must be less than or equal to 5")
    end

    it "is invalid if name is not unique" do
      Trip.create!(valid_attributes) # create first trip
      duplicate_trip = Trip.new(valid_attributes) # same name
      expect(duplicate_trip).not_to be_valid
      expect(duplicate_trip.errors[:name]).to include("has already been taken")
    end
  end
end
