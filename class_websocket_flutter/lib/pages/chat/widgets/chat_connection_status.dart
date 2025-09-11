import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../providers/local/connection_provider.dart';

class ChatConnectionStatus extends ConsumerWidget {
  const ChatConnectionStatus({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connection = ref.watch(connectedStateProvider);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(8),
      color: connection.isConnected ? Colors.green : Colors.red,
      child: Text(
        connection.status,
        style: TextStyle(color: Colors.white, fontSize: 24),
        textAlign: TextAlign.center,
      ),
    );
  }
}
