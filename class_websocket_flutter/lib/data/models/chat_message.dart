// ignore: constant_identifier_names
enum MessageType { CHAT, SYSTEM }

class ChatMessage {
  final String id;
  final String content;
  final String sender;
  final MessageType type;
  final DateTime timestamp;
  final bool isRead; // for UI data

  const ChatMessage({
    required this.id,
    required this.content,
    required this.sender,
    required this.type,
    required this.timestamp,
    this.isRead = false,
  });

  // Normal chatting message constructor(Named)
  factory ChatMessage.createChat(
      {required String content, required String sender}) {
    return ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      sender: sender.trim(),
      type: MessageType.CHAT,
      timestamp: DateTime.now(),
    );
  }

  // SYSTEM Message create
  factory ChatMessage.createSystem(String content) {
    return ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      sender: 'SYSTEM',
      type: MessageType.SYSTEM,
      timestamp: DateTime.now(),
    );
  }

  // Time formatting > Util?
  String get formattedTime {
    final hour = timestamp.hour.toString().padLeft(2, '0');
    final minute = timestamp.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  // System Message bool
  bool get isSystemMessage {
    return type == MessageType.SYSTEM;
  }

  // My Message bool (UI checking)
  bool isMyMessage(String currentUsername) {
    if (isSystemMessage) return false;
    return sender == currentUsername;
  }

  // Mark as Read checking(new Instance)
  ChatMessage markAsRead() {
    return ChatMessage(
      id: id,
      content: content,
      sender: sender,
      type: type,
      timestamp: timestamp,
      isRead: true,
    );
  }
}
