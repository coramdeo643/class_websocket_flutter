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
    // System Message UI
    if (message.isSystemMessage) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              message.content,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[700],
              ),
            ),
          ),
        ),
      );
    }

    // My or Other Message UI
    final isMyMessage = message.isMyMessage(currentUsername);
    if (isMyMessage) {
      // MyMessage
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // ChatMessage :
            // Expanded - Expanded as possible as large
            // Flexible - Expanded as the Container size
            Flexible(
              child: Container(
                // 컨테이너 위젯에 제약 조건을 설정하는 속성
                constraints: BoxConstraints(
                  minWidth: 60,
                  maxWidth: MediaQuery.of(context).size.width * 0.7,
                ),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  message.content,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              message.formattedTime,
              style: TextStyle(color: Colors.grey.shade400),
            ),
          ],
        ),
      );
    } else {
      // OtherMessage
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              message.formattedTime,
              style: TextStyle(color: Colors.grey.shade400),
            ),
            const SizedBox(width: 8),
            // ChatMessage :
            // Expanded - Expanded as possible as large
            // Flexible - Expanded as the Container size
            Flexible(
              child: Container(
                // 컨테이너 위젯에 제약 조건을 설정하는 속성
                constraints: BoxConstraints(
                  minWidth: 60,
                  maxWidth: MediaQuery.of(context).size.width * 0.7,
                ),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      message.sender,
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                    Text(
                      message.content,
                      style: TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}
