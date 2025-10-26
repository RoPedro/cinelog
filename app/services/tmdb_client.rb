class TmdbClient
  BASE_URL = "https://api.themoviedb.org/3/"
  TOKEN = Rails.application.credentials.api_client[:bearer_token]

  def initialize
    @conn = Faraday.new(url: BASE_URL) do |faraday|
      faraday.headers["Authorization"] = "Bearer #{TOKEN}"
    end
  end

  def get_upcoming
    response = @conn.get("movie/upcoming")

    # DEBUG
    puts "STATUS: response status: #{response.status}"
    puts "BODY: #{response.body}"

    parse_body(response)
  end

  def parse_body(response)
    JSON.parse(response.body)
  end
end
