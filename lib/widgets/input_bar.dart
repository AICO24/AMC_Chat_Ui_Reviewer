import 'package:flutter/material.dart'; // UI components

/// Widget for user input in chat.
/// Uses StatefulWidget because it manages text input state.
/// Demonstrates state management and user interaction in mobile UI.
class InputBar extends StatefulWidget {
  final Function(String) onSendMessage; // Callback to send message

  /// Constructor with callback for sending messages.
  const InputBar({Key? key, required this.onSendMessage}) : super(key: key);

  @override
  State<InputBar> createState() => _InputBarState();
}

/// State class for InputBar.
/// Manages text controller and handles user input.
class _InputBarState extends State<InputBar> {
  // Controller for TextField - manages text input
  final TextEditingController _textEditingController = TextEditingController();

  @override
  void dispose() {
    // Clean up controller to prevent memory leaks
    _textEditingController.dispose();
    super.dispose();
  }

  /// Sends the message if text is not empty.
  /// Clears the input after sending.
  void _sendMessage() {
    final text = _textEditingController.text.trim();
    if (text.isNotEmpty) {
      widget.onSendMessage(text); // Call parent callback
      _textEditingController.clear(); // Clear input field
    }
  }

  @override
  Widget build(BuildContext context) {
    // Padding for spacing around the input area
    return Padding(
      padding: EdgeInsets.all(8), // EdgeInsetsGeometry.all(8) simplified
      child: Row( // Horizontal layout for text field and button
        children: [
          Expanded( // TextField takes remaining space
            child: TextField(
              controller: _textEditingController, // Link to controller
              decoration: InputDecoration( // Styling for input field
                hintText: 'Type your message...', // Placeholder text
                border: OutlineInputBorder( // Rounded border
                    borderRadius: BorderRadius.circular(24)),
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              onSubmitted: (value) => _sendMessage(), // Send on Enter key
            ),
          ),
          SizedBox(width: 8), // Spacing between field and button
          FloatingActionButton( // Send button
            onPressed: _sendMessage, // Tap to send
            mini: true, // Smaller size
            backgroundColor: Colors.blue,
            child: Icon(Icons.send), // Send icon
          ),
        ],
      ),
    );
  }
}