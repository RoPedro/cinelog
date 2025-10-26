class HomeController < ApplicationController
  def index
    client = TmdbClient.new

    @upcoming_movies = client.get_upcoming
  end
end
