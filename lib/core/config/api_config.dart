class ApiConfig {
  // ChatGPT API Configuration
  static const String openaiApiKey = 'YOUR_OPENAI_API_KEY_HERE'; // Replace with your OpenAI API key
  static const String openaiBaseUrl = 'https://api.openai.com/v1/chat/completions';
  
  // AI configuration
  static const double temperature = 0.7;
  static const int maxOutputTokens = 1024;
  static const int topK = 40;
  static const double topP = 0.95;
  
  // ChatGPT model options
  static const String openaiModel = 'gpt-3.5-turbo'; // or 'gpt-4' for better quality
} 