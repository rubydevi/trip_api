class Api::V1::TripsController < ApplicationController
  def index
    trips = TripsQueryService.new(params).call # service fetching trips
    trips = trips.page(params[:page]).per(params[:per_page] || 10) # kaminari pagination

    render json: {
      data: TripSerializer.new(trips, many: true).serializable_hash[:data],
      meta: pagination_meta(trips)
    }
  end

  def show
    trip = Trip.find(params[:id])

    render json: TripDetailSerializer.new(trip)
  end

  def create
    trip = Trip.new(trip_params)

    if trip.save
      render json: TripDetailSerializer.new(trip), status: :created
    else
      render json: { errors: trip.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def trip_params
    params.require(:trip).permit(
      :name,
      :image_url,
      :short_description,
      :long_description,
      :rating
    )
  end

  private

  # Helper for pagination metadata
  def pagination_meta(paginated_collection)
    {
      current_page: paginated_collection.current_page,
      next_page: paginated_collection.next_page,
      prev_page: paginated_collection.prev_page,
      total_pages: paginated_collection.total_pages,
      total_count: paginated_collection.total_count
    }
  end
end