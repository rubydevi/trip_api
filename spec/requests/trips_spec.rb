require 'rails_helper'

RSpec.describe "Api::V1::Trips", type: :request do
  let!(:trip1) { create(:trip, name: "Grand Canyon", rating: 5) }
  let!(:trip2) { create(:trip, name: "Carhenge", rating: 3) }
  let!(:trip3) { create(:trip, name: "Joshua Tree", rating: 4) }

  describe "GET /api/v1/trips" do
    it "returns trips successfully" do
      get "/api/v1/trips"

      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)

      expect(json["data"]).not_to be_empty
      expect(json["data"].size).to eq(3)
    end

    it "filters trips by search query" do
      get "/api/v1/trips", params: { search: "grand" }

      json = JSON.parse(response.body)

      expect(json["data"].size).to eq(1)
      expect(json["data"][0]["attributes"]["name"]).to eq("Grand Canyon")
    end

    it "filters trips by minimum rating" do
      get "/api/v1/trips", params: { min_rating: 4 }

      json = JSON.parse(response.body)

      expect(json["data"].size).to eq(2)
    end

    it "sorts trips by rating descending" do
      get "/api/v1/trips", params: { sort: "rating_desc" }

      json = JSON.parse(response.body)

      ratings = json["data"].map { |t| t["attributes"]["rating"] }

      expect(ratings).to eq(ratings.sort.reverse)
    end

    context "pagination" do
      before do
        create_list(:trip, 15)
      end

      it "paginates results" do
        get "/api/v1/trips", params: { page: 1, per_page: 10 }

        json = JSON.parse(response.body)

        expect(json["data"].size).to eq(10)
        expect(json["meta"]).to be_present
      end
    end
  end

  describe "GET /api/v1/trips/:id" do
    context "when trip exists" do
      it "returns the trip" do
        get "/api/v1/trips/#{trip1.id}"

        expect(response).to have_http_status(:ok)

        json = JSON.parse(response.body)
        expect(json["data"]["attributes"]["name"]).to eq("Grand Canyon")
      end
    end

    context "when trip does not exist" do
      it "returns 404" do
        get "/api/v1/trips/#{Trip.maximum(:id).to_i + 1}"

        expect(response).to have_http_status(:not_found)

        json = JSON.parse(response.body)
        expect(json["error"]).to eq("Trip not found")
      end
    end
  end

  describe "POST /api/v1/trips" do
    let(:valid_params) do
      {
        trip: {
          name: "Niagara Falls",
          image_url: "https://example.com/img.jpg",
          short_description: "Waterfall",
          long_description: "Very large waterfall",
          rating: 5
        }
      }
    end

    it "creates a trip" do
      expect {
        post "/api/v1/trips", params: valid_params
      }.to change(Trip, :count).by(1)

      expect(response).to have_http_status(:created)
    end

    it "returns errors for invalid input" do
      post "/api/v1/trips", params: { trip: { name: "" } }

      expect(response).to have_http_status(:unprocessable_entity)

      json = JSON.parse(response.body)

      expect(json["errors"]).to be_present
    end
  end
end