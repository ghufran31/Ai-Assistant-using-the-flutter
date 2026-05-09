import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  const String geminiApiKey = 'AIzaSyD2FYg2jJas-y4MG83l8ZZzg2zlmMz1t0k';
  const String url = 'https://generativelanguage.googleapis.com/v1beta/models?key=$geminiApiKey';

  final response = await http.get(Uri.parse(url));

  print('Response status: ${response.statusCode}');
  print('Response body: ${response.body}');
}
