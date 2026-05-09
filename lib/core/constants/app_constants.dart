class AppConstants {
  // Gemini API
  static const String geminiApiKey = 'Google APi here';
  static const String geminiBaseUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent';

  // Supabase Configuration
  static const String supabaseUrl = 'Supabse Project url';
  static const String supabaseAnonKey = 'Secret key from supabase project';

  // Shared Preferences Keys
  static const String keyThemeMode = 'theme_mode';

  // App Info
  static const String appName = 'AI Assistant';
  static const String appVersion = '1.0.0';

  // System Prompt for AI
  static const String systemInstruction =
      'You are a helpful, friendly, and knowledgeable AI assistant. '
      'Respond in a clear, concise, and engaging manner. '
      'Format your responses with proper line breaks for readability.';
}
