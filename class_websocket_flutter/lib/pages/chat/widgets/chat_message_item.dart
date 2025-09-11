import 'package:flutter/material.dart';

import '../../../data/models/chat_message.dart';

class ChatMessageItem extends StatelessWidget {
  final ChatMessage message;
  final String currentUsername;
  const ChatMessageItem({
    required this.message,
    required this.currentUsername,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // if system message, return gray UI
    // if my message, return blue UI
    // if other message, return light blue UI
    if (message.isSystemMessage) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.green[300],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              message.content,
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ),
      );
    }

    bool isMyMessage = message.isMyMessage(currentUsername);

    if (isMyMessage) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          mainAxisAlignment:
              isMyMessage ? MainAxisAlignment.end : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
        ),
      );
    } else {
      return Container();
    }
  }
}
