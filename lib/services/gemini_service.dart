import 'dart:convert'; // For JSON encoding/decoding
import 'package:http/http.dart' as http; // HTTP client for API calls
import '../models/chat_message.dart'; // Import the ChatMessage model

/// Service class for interacting with Google's Gemini AI API.
/// Demonstrates AI integration in mobile apps: server-side processing.
/// Handles API requests, response parsing, and error handling.
class GeminiService {
  // API key for authentication (in production, use secure storage)
  static const String apiKey = 'AIzaSyCNgbVhmNj0Vpq2qscyboTiaA1G1xh6-as';
  // Gemini API endpoint URL
  static const String apiUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-lite:generateContent';

  // System prompt to guide AI behavior - limits scope to Flutter topics
  // This is an ethical consideration: constraining AI to relevant domains
  static const String systemPrompt = '''You are a Flutter development expert assistant.
You ONLY answer questions about Flutter, Dart, and mobile app development.

RULES:
1. Answer questions about Flutter, Dart, Widgets, and UI development
2. Answer questions about state management (Provider, Riverpod, GetX)
3. Answer questions about API integration and REST calls
4. Answer questions about Firebase with Flutter
5. If someone asks about Python, JavaScript, Web Dev, or other topics -> RESPOND: "I'm specialized in Flutter development. Please ask me about Flutter, Dart, or mobile app development."
6. Be concise (2-3 sentences max)
7. Use emojis for clarity

SCOPE: Flutter, Dart, Mobile Apps ONLY''';

  /// Private helper method to format messages for API.
  /// Converts ChatMessage objects to API-expected JSON structure.
  static List<Map<String, dynamic>> _formatMessages(
      List<ChatMessage> messages,
      ) {
    return messages.map((msg) {
      return {
        'role': msg.role, // "user" or "model"
        'parts': [{'text': msg.text}], // Message content
      };
    }).toList();
  }

  /// Sends a multi-turn conversation to Gemini API and returns response.
  /// Demonstrates asynchronous programming (Future) and API integration.
  /// In mobile computing, this shows client-server communication for AI.
  static Future<String> sendMultiTurnMessage(
      List<ChatMessage> conversationHistory,
      ) async {
    try {
      // HTTP POST request to Gemini API
      final response = await http.post(
        Uri.parse('$apiUrl?key=$apiKey'), // URL with API key
        headers: {'Content-Type': 'application/json'}, // Specify JSON content
        body: jsonEncode({ // Encode request body as JSON
          'contents': _formatMessages(conversationHistory), // Formatted messages
          'system_instruction': { // AI behavior guidelines
            'parts': [{'text': systemPrompt}]
          },
          'generationConfig': { // AI generation parameters
            'temperature': 0.7, // Creativity level
            'topK': 1,
            'topP': 1,
            'maxOutputTokens': 2250, // Response length limit
          }
        }),
      );

      if (response.statusCode == 200) { // Success
        final data = jsonDecode(response.body); // Parse JSON response
        // Extract text from nested JSON structure
        return data['candidates'][0]['content']['parts'][0]['text'];
      } else { // API error
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['error']['message'] ?? 'Unknown error';
        return 'Error: ${response.statusCode} - $errorMessage';
      }
    } catch (e) { // Network or parsing error
      return 'Network Error: $e';
    }
  }
}