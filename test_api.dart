import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  const String geminiApiKey = 'AIzaSyD2FYg2jJas-y4MG83l8ZZzg2zlmMz1t0k';
  const String url = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-pro-latest:generateContent?key=$geminiApiKey';

  final body = jsonEncode({
    'system_instruction': {
      'parts': [
        {'text': 'You are a bot.'}
      ]
    },
    'contents': [
      {
        'role': 'user',
        'parts': [
          {'text': 'Hello'}
        ]
      }
    ],
    'generationConfig': {
      'temperature': 0.9,
      'topK': 40,
      'topP': 0.95,
      'maxOutputTokens': 2048,
    }
  });

  print('Sending request to $url');
  final response = await http.post(
    Uri.parse(url),
    headers: {'Content-Type': 'application/json'},
    body: body,
  );

  print('Response status: ${response.statusCode}');
  print('Response body: ${response.body}');
}
