class TripsQueryService
  def initialize(params)
    @params = params
  end

  def call
    scope = Trip.all

    scope = apply_search(scope)
    scope = apply_min_rating(scope)
    scope = apply_sort(scope)

    scope
  end

  # search
  def apply_search(scope)
    return scope unless @params[:search].present?

    scope.where("LOWER(name) LIKE ?", "%#{@params[:search].downcase}%")
  end

  # rating
  def apply_min_rating(scope)
    return scope unless @params[:min_rating].present?

    scope.where("rating >= ?", @params[:min_rating])
  end

  # sorting
  def apply_sort(scope)
    case @params[:sort]
    when "rating_asc"
      scope.order(rating: :asc)
    when "rating_desc"
      scope.order(rating: :desc)
    else
      scope.order(name: :asc)
    end
  end
end