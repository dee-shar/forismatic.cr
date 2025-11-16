require "json"
require "http/client"

class Forismatic
  API_PATH = "api/1.0"
  def initialize
    @headers = HTTP::Headers {
      "Content-Type" => "application/json",
      "User-Agent" => "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36"
    }
    uri = URI.parse("https://api.forismatic.com")
    @http_client = HTTP::Client.new(uri)
  end

  def get_random_quote(language : String = "en") : JSON::Any
    JSON.parse(
      @http_client.get("/#{API_PATH}/?method=getQuote&lang=#{language}&format=json", headers: @headers).body)
  end
end
