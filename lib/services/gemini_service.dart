import 'dart:convert';
import '../core/constants/app_constants.dart';
import 'package:http/http.dart' as http;

class GeminiService {
  final List<Map<String, dynamic>> _history = [];

  /// Sends a message to Gemini REST API and returns the AI response text.
  Future<String> sendMessage(String userMessage) async {
    // Add user turn to history
    _history.add({
      'role': 'user',
      'parts': [
        {'text': userMessage}
      ]
    });

    final url = Uri.parse('${AppConstants.geminiBaseUrl}?key=${AppConstants.geminiApiKey}');

    final body = jsonEncode({
      'system_instruction': {
        'parts': [
          {'text': AppConstants.systemInstruction}
        ]
      },
      'contents': _history,
      'generationConfig': {
        'temperature': 0.9,
        'topK': 40,
        'topP': 0.95,
        'maxOutputTokens': 2048,
      }
    });

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: body,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final text =
          data['candidates'][0]['content']['parts'][0]['text'] as String;

      // Add AI turn to history for multi-turn context
      _history.add({
        'role': 'model',
        'parts': [
          {'text': text}
        ]
      });

      return text;
    } else {
      final error = jsonDecode(response.body);
      final errorMsg = error['error']?['message'] ?? 'Unknown error occurred';
      throw Exception('Gemini API Error: $errorMsg');
    }
  }

  /// Clears conversation history (new chat)
  void clearHistory() {
    _history.clear();
  }

  /// Returns a copy of conversation history as ChatMessages
  List<Map<String, dynamic>> get history => List.unmodifiable(_history);
}
