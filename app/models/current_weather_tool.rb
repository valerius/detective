class CurrentWeatherTool < RubyLLM::Tool
  description "Gets current weather for a location"

  params do  # the params DSL is only available in v1.9+. older versions should use the param helper instead
    string :city, description: "City name (e.g., London)"
  end

  def execute(city:)
    WeatherApiAdapter.current_weather(city: city)
  rescue => e
    { error: e.message }
  end
end
