import 'package:flutter/material.dart'; // UI framework
import '../models/chat_message.dart'; // Message model
import '../widgets/message_bubble.dart'; // Message display widget
import '../widgets/input_bar.dart'; // Input widget
import '../services/gemini_service.dart'; // AI service

/// Main chat screen widget.
/// StatefulWidget because it manages conversation state.
/// Demonstrates state management, async operations, and UI layout in Flutter.
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

/// State class managing chat functionality.
/// Handles messages list, scrolling, loading state, and AI communication.
class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> messages = []; // Conversation history
  final ScrollController scrollController = ScrollController(); // For auto-scroll
  bool _isLoading = false; // Loading indicator state

  @override
  void dispose() {
    // Clean up scroll controller
    scrollController.dispose();
    super.dispose();
  }

  /// Adds a message to the conversation.
  /// Uses setState to trigger UI rebuild.
  void addMessage(String text, String role) {
    setState(() {
      messages.add(ChatMessage(
        text: text,
        role: role, // "user" or "model"
        timestamp: DateTime.now(),
      ));
    });
    scrollToBottom(); // Auto-scroll to new message
  }

  /// Scrolls to the bottom of the chat.
  /// Uses post-frame callback to ensure layout is complete.
  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent, // Bottom position
          duration: const Duration(milliseconds: 300), // Smooth animation
          curve: Curves.easeOut,
        );
      }
    });
  }

  /// Handles sending a message: adds user message, calls AI, adds response.
  /// Demonstrates asynchronous programming and error handling.
  Future<void> handleSend(String text) async {
    // Add user message immediately
    addMessage(text, "user");

    setState(() => _isLoading = true); // Show loading

    try {
      // Send entire conversation history to AI for context
      final aiResponse = await GeminiService.sendMultiTurnMessage(
        messages, // Full history for multi-turn conversation
      );

      // Add AI response
      addMessage(aiResponse, "model");
    } catch (e) {
      // Handle errors gracefully
      addMessage('❌ Error: $e', "model");
    } finally {
      setState(() => _isLoading = false); // Hide loading
    }
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold provides basic app structure
    return Scaffold(
      appBar: AppBar(
        title: const Text('🤖 AI Chat - Multi-Turn Week 4'),
        backgroundColor: Colors.teal[600],
      ),
      body: Column( // Vertical layout
        children: [
          // Messages area - takes remaining space
          Expanded(
            child: messages.isEmpty
                ? const Center( // Empty state UI
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.chat, size: 100, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('Start chatting!'),
                  Text(
                    'Multi-turn means Gemini remembers context 🧠',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            )
                : ListView.builder( // Dynamic list of messages
              controller: scrollController,
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                return MessageBubble(message: msg); // Reuse widget
              },
            ),
          ),

          // Loading indicator - shown during AI processing
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  CircularProgressIndicator(), // Spinner
                  SizedBox(width: 12),
                  Text('🤖 Thinking with context...'),
                ],
              ),
            ),

          // Input bar at bottom
          InputBar(onSendMessage: handleSend),
        ],
      ),
    );
  }
}