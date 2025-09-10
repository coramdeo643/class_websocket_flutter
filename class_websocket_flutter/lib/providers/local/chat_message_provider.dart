// 창고 Data
import 'package:class_websocket_flutter/providers/local/connection_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/chat_message.dart';
import '../../data/repository/chat_repository.dart';

class ChatState {
  final List<ChatMessage> messages;
  final String username;

  ChatState({required this.messages, required this.username});

  ChatState copyWith({
    List<ChatMessage>? messages,
    String? username,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      username: username ?? this.username,
    );
  }
}

// 창고 Manual
class ChatMessageNotifier extends Notifier<ChatState> {
  static const chatStartMessage = 'Chat Start!';
  static const startUsername = 'Mr.Kim';

  late ChatRepository _chatRepository;

  @override
  ChatState build() {
    final connectionNotifier = ref.watch(connectedStateProvider.notifier);
    _chatRepository = connectionNotifier.chatRepository;
    _setupMessageCallback(); // Callback Method Applyk

    return ChatState(
        messages: [ChatMessage.createSystem(chatStartMessage)],
        username: startUsername);
  }

  void _setupMessageCallback() {
    _chatRepository.onMessage = (messageBody) {
      // DEBUG
      if (kDebugMode) {
        print(
            'Message received : ${messageBody.content}, ${messageBody.sender}');
      }

      if (messageBody.sender == state.username) {
        // Ignore My Msg broadcast
        return;
      }

      // 새로운 ChatMessage 객체가 들어왔다면 내 변수 List<ChatMessage> 에 추가해줘야
      // UI 화면을 재갱신처리한다(자동)
      // Spread 연산자 사용하기
      state = state.copyWith(
        messages: [...state.messages, messageBody],
      );
    };
    // TODO : If needed
    // _chatRepository.onError
    // _chatRepository.onDisconnect
  }

  void sendMessage(String content) {
    if (content.trim().isEmpty) {
      return;
    }

    ChatMessage message =
        ChatMessage.createChat(content: content, sender: 'hello');

    // 메세지 수신 측 콜백 메서드에 내가 발송한 메세지는 무시 처리해놨음
    // 상태 변경 > UI will watch > UI will auto update
    state = state.copyWith(
      messages: [...state.messages, message],
    );

    // Send to Server
    _chatRepository.sendMessage(message);

    // TODO - If needed, Design Additional Business Logic
  }
}

// 창고 Install
final chatMessageProvider = NotifierProvider<ChatMessageNotifier, ChatState>(
  () => ChatMessageNotifier(),
);
