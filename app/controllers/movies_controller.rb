class MoviesController < ApplicationController
  def upcoming
    client = TmdbClient.new
    @movies = client.get_upcoming
  end

  def show
    client = TmdbClient.new
    @movie = client.get_movie_details(params[:id])
  end
end
