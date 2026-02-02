import 'package:flutter/material.dart';
import 'screens/chat_screen.dart';

// Entry point of the Flutter app. This function runs the app.
void main() => runApp(ChatApp());

/// Root widget of the application.
/// This is a StatelessWidget because the app's configuration doesn't change.
/// In mobile computing, this represents the app's architecture starting point.
class ChatApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // MaterialApp provides the basic structure for a Material Design app.
    // It includes navigation, theming, and routing.
    return MaterialApp(
      title: 'Week 4: Multi-Turn Chat', // App title, used by OS
      home: ChatScreen(), // The main screen of the app
    );
  }
}