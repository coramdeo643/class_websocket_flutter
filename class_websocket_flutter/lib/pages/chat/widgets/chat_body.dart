import 'package:class_websocket_flutter/pages/chat/widgets/chat_connection_status.dart';
import 'package:class_websocket_flutter/providers/local/chat_message_provider.dart';
import 'package:class_websocket_flutter/providers/local/connection_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'chat_input_field.dart';

class ChatBody extends ConsumerStatefulWidget {
  const ChatBody({super.key});

  @override
  ConsumerState<ChatBody> createState() => _ChatBodyState();
}

class _ChatBodyState extends ConsumerState<ChatBody> {
  final TextEditingController _editingController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        // 위젯이 안정적으로 바인딩 된 후에 ref 호출
        ref.read(connectedStateProvider.notifier).connect();
      },
    );
  }

  void _sendMessage() {
    final content = _editingController.text.trim();
    if (content.isEmpty) return;
    _editingController.clear();
    // call only once
    ref.read(chatMessageProvider.notifier).sendMessage(content);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          ChatConnectionStatus(),
          ChatInputField(
              controller: _editingController, onSendMessage: _sendMessage)
        ],
      ),
    );
  }
}
