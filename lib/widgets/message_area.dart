import 'package:flutter/material.dart';
import 'package:gemma_chat/providers/gemma_provider.dart';
import 'package:gemma_chat/widgets/message_bubble.dart';
import 'package:provider/provider.dart';

class MessageArea extends StatelessWidget {
  const MessageArea({super.key});

  @override
  Widget build(BuildContext context) {
    final GemmaProvider gemmaProvider = Provider.of<GemmaProvider>(context);
    return Expanded(
      child: Container(
        color: Colors.white,
        height: double.infinity,
        width: double.infinity,
        child: ListView.builder(
          itemCount: gemmaProvider.messages.length,
          itemBuilder: (context, index) {
            return MessageBubble(message: gemmaProvider.messages[index]);
          },
        ),
      ),
    );
  }
}
