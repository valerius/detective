RubyLLM.configure do |config|
  # Ollama local configuration
  config.ollama_api_base = "http://localhost:11434/v1"
  config.openai_api_base = "http://localhost:11434/v1"  # Ollama, vLLM, etc.
  config.openai_api_key = "ollama"  # If required by your server
  # config.ollama_api_key = ENV["OLLAMA_API_KEY"]  # Required but ignored for local Ollama

  # Set default model to an Ollama model (change to your preferred model)
  # Common options: "llama3", "mistral", "llama3.2", "phi3", "gemma2"
  # config.default_model = "llama3"
  # config.default_provider = "ollama"

  # Embedding model (if you have one installed in Ollama)
  # config.default_embedding_model = "nomic-embed-text"

  # Use the new association-based acts_as API (recommended)
  config.use_new_acts_as = true
end
