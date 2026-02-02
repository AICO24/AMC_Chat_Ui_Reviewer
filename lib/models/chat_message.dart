/// Model class representing a chat message.
/// In mobile app architecture, models define data structures.
/// This class encapsulates message data for state management.
class ChatMessage {
  final String text; // The content of the message
  final String role; // "user" or "model" - indicates sender
  final DateTime timestamp; // When the message was sent

  /// Constructor for ChatMessage.
  /// Uses required parameters for null safety in Dart.
  ChatMessage({
    required this.text,
    required this.role,
    required this.timestamp,
  });

  /// Getter to check if the message is from the user.
  /// Demonstrates computed properties in Dart.
  bool get isUserMessage => role == "user";
}