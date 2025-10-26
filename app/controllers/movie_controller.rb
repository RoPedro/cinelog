class MovieController < ApplicationController
  def upcoming
    client = TMDBClient.new
    @movies = client.get_upcoming
  end
end
