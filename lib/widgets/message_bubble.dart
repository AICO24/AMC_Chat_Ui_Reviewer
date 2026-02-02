import 'package:flutter/material.dart'; // Flutter UI components
import '../models/chat_message.dart'; // ChatMessage model

/// Widget for displaying individual chat messages.
/// Uses StatelessWidget since appearance depends only on input data.
/// Demonstrates UI/UX principles: alignment for conversation flow.
class MessageBubble extends StatelessWidget {
  final ChatMessage message; // The message to display

  /// Constructor with required message parameter.
  /// Key is optional for widget identification in the tree.
  const MessageBubble({Key? key, required this.message}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Align widget positions the bubble based on sender
    return Align(
      alignment: message.isUserMessage
          ? Alignment.centerRight // User messages on right
          : Alignment.centerLeft, // AI messages on left
      child: Container( // Container for styling and layout
        margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8), // Spacing
        padding: EdgeInsets.all(12), // Internal padding
        decoration: BoxDecoration( // Visual styling
          color: message.isUserMessage
              ? Colors.blue[300] // Blue for user
              : Colors.grey[100], // Grey for AI
          borderRadius: BorderRadius.circular(18), // Rounded corners
        ),
        child: Text( // Display message text
          message.text,
          style: TextStyle(fontSize: 16), // Text styling
        ),
      ),
    );
  }
}