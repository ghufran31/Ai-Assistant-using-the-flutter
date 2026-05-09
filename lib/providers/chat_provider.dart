import 'package:flutter/material.dart';
import '../models/chat_model.dart';
import '../services/gemini_service.dart';

class ChatProvider extends ChangeNotifier {
  final GeminiService _geminiService = GeminiService();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;
  String? _errorMessage;

  List<ChatMessage> get messages => List.unmodifiable(_messages);
  bool get isTyping => _isTyping;
  String? get errorMessage => _errorMessage;
  bool get hasMessages => _messages.isNotEmpty;

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    _clearError();

    // Add user message
    final userMsg = ChatMessage.user(content: text.trim());
    _messages.add(userMsg);

    // Add typing indicator
    _isTyping = true;
    notifyListeners();

    try {
      final response = await _geminiService.sendMessage(text.trim());

      // Remove typing indicator and add AI response
      _isTyping = false;
      final aiMsg = ChatMessage.assistant(content: response);
      _messages.add(aiMsg);
    } catch (e) {
      _isTyping = false;
      _setError(e.toString().replaceAll('Exception: ', ''));
    }

    notifyListeners();
  }

  void clearChat() {
    _messages.clear();
    _geminiService.clearHistory();
    _errorMessage = null;
    notifyListeners();
  }

  void _setError(String msg) {
    _errorMessage = msg;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }

  void dismissError() {
    _clearError();
    notifyListeners();
  }
}
