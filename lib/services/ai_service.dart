import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AIService {
  static final AIService _instance = AIService._internal();
  factory AIService() => _instance;
  AIService._internal();

  final String _baseUrl = 'https://api.openai.com/v1/chat/completions';
  
  String get _apiKey => dotenv.env['OPENAI_API_KEY'] ?? '';

  /// Send a message to OpenAI and get a response
  Future<String> sendMessage(String userMessage, {List<Map<String, String>>? conversationHistory}) async {
    if (_apiKey.isEmpty) {
      throw Exception('OpenAI API key not found. Please add it to .env file.');
    }

    try {
      print('AI Service: Sending message with API Key: ${_apiKey.substring(0, 5)}...');
      // Build conversation context
      final messages = <Map<String, String>>[
        {
          'role': 'system',
          'content': '''You are Nexa, a compassionate and supportive wellness coach. 
Your role is to help users with:
- Mental health and emotional well-being
- Goal setting and habit formation
- Stress management and mindfulness
- Personal growth and self-improvement

Keep responses:
- Warm, empathetic, and encouraging
- Concise (2-3 sentences max)
- Action-oriented when appropriate
- Supportive without being preachy

Remember the user's context from the conversation and provide personalized guidance.'''
        },
        // Add conversation history if provided
        if (conversationHistory != null) ...conversationHistory,
        // Add current user message
        {'role': 'user', 'content': userMessage},
      ];

      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-4o-mini',
          'messages': messages,
          'max_tokens': 500,
          'temperature': 0.7,
        }),
      );

      print('AI Service: Response Status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final aiMessage = data['choices'][0]['message']['content'] as String;
        return aiMessage.trim();
      } else {
        print('AI Service: Error Body: ${response.body}');
        if (response.statusCode == 401) {
          throw Exception('Invalid API key. Please check your OpenAI API key.');
        } else if (response.statusCode == 429) {
          throw Exception('Rate limit exceeded. Please try again in a moment.');
        } else {
          throw Exception('Failed to get response: ${response.statusCode}');
        }
      }
    } catch (e) {
      print('AI Service: Exception caught: $e');
      if (e.toString().contains('SocketException') || 
          e.toString().contains('ClientException')) {
        throw Exception('Network error. Please check your internet connection.');
      }
      rethrow;
    }
  }
}
