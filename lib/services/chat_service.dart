import 'dart:convert';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;

class ChatMessage {
  final String text;
  final bool isUser;

  ChatMessage({required this.text, required this.isUser});
}

class ChatService {
  // Automatically determine the base URL based on the platform.
  // 10.0.2.2 is the localhost for the Android emulator.
  // localhost works for Web, iOS simulator, and Windows.
  static String get _baseUrl {
    if (kIsWeb) {
      return 'http://localhost:8000';
    }
    try {
      if (Platform.isAndroid) {
        return 'http://10.0.2.2:8000';
      }
    } catch (_) {
      // Fallback for platforms where Platform.isAndroid might fail (like web if kIsWeb check was missed)
    }
    return 'http://localhost:8000';
  }

  Future<String> sendMessage(String message) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/chat'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'message': message}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['response'];
      } else {
        throw Exception('Failed to get response from chatbot: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error communicating with chatbot: $e');
    }
  }
}
