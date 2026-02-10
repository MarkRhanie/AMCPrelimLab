import 'package:flutter/material.dart';
import '../models/chat_message.dart';

class MessageBubble extends StatelessWidget {
final ChatMessage message;

const MessageBubble({super.key, required this.message});

@override
Widget build(BuildContext context) {
final isUser = message.role == 'user';
final alignment = isUser ? Alignment.centerRight : Alignment.centerLeft;


final userBgColor = Colors.teal;
final userTextColor = Colors.white;

// For AI messages - adjust based on theme
final bool isDark = Theme.of(context).brightness == Brightness.dark;
final aiBgColor = isDark ? Colors.grey[800]! : Colors.grey[200]!;
final aiTextColor = isDark ? Colors.white : Colors.black;

return Align(
alignment: alignment,
child: Container(
margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
padding: const EdgeInsets.all(12),
constraints: const BoxConstraints(maxWidth: 280),
decoration: BoxDecoration(
color: isUser ? userBgColor : aiBgColor,
borderRadius: BorderRadius.circular(16),
boxShadow: [
BoxShadow(
color: Colors.black.withOpacity(0.1),
blurRadius: 2,
offset: const Offset(0, 1),
),
],
),
child: Text(
message.text,
style: TextStyle(
color: isUser ? userTextColor : aiTextColor,
),
),
),
);
}
}
