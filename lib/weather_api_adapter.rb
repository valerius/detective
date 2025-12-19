# frozen_string_literal: true

require "net/http"
require "uri"
require "json"

# API adapter for WeatherAPI.com
# Usage:
#   adapter = WeatherApiAdapter.new
#   response = adapter.current_weather(city: "Paris")
class WeatherApiAdapter
  BASE_URL = "http://api.weatherapi.com/v1/current.json".freeze

  class Error < StandardError; end
  class ApiError < Error; end
  class NetworkError < Error; end

  # Fetch current weather for a city
  #
  # @param city [String] The city name (e.g., "Paris")
  # @return [Hash] The weather data response
  # @raise [ApiError] If the API returns an error
  # @raise [NetworkError] If there's a network issue
  def current_weather(city:)
    raise ArgumentError, "City parameter is required" if city.blank?

    uri = build_uri(city: city)
    response = make_request(uri)

    parse_response(response)
  rescue Net::HTTPError, Timeout::Error, Errno::ECONNREFUSED => e
    raise NetworkError, "Network error: #{e.message}"
  rescue JSON::ParserError => e
    raise ApiError, "Invalid JSON response: #{e.message}"
  end

  def self.current_weather(city:)
    new.current_weather(city: city)
  end

  private

  def build_uri(city:)
    uri = URI(BASE_URL)
    uri.query = URI.encode_www_form(
      q: city,
      key: ENV["WEATHER_API_KEY"]
    )
    uri
  end

  def make_request(uri)
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = false
    http.read_timeout = 10
    http.open_timeout = 10

    request = Net::HTTP::Get.new(uri)
    http.request(request)
  end

  def parse_response(response)
    case response
    when Net::HTTPSuccess
      JSON.parse(response.body)
    else
      error_data = parse_error_response(response)
      raise ApiError, "API error (#{response.code}): #{error_data}"
    end
  end

  def parse_error_response(response)
    JSON.parse(response.body)
  rescue JSON::ParserError
    response.body
  end
end
