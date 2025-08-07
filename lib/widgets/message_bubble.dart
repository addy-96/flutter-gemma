import 'package:flutter/material.dart';
import 'package:gemma_chat/models/message.dart';
import 'package:gemma_chat/providers/gemma_provider.dart';
import 'package:provider/provider.dart';

class MessageBubble extends StatelessWidget {
  MessageBubble({super.key, required this.message});
  final MessageModel message;

  List<Color> userSideColor = [
    Color(0xFF0F0F0F), // Very dark grey
    Color(0xFF1C1C1C), // Dark grey
    Color(0xFF2B2B2B),
  ];
  List<Color> aiSideColor = [
    Color(0xFFFDFDFD), // Near-white
    Color(0xFFEFEFEF),
  ];

  @override
  Widget build(BuildContext context) {
    final GemmaProvider gemmaProvider = Provider.of<GemmaProvider>(context);
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 5, vertical: 8),
        child: Container(
          width: MediaQuery.of(context).size.width / 2,
          padding: const EdgeInsets.all(8.0),
          margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: message.isUser ? userSideColor : aiSideColor,
            ),
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Text(
            message.message,
            style: TextStyle(
              color: message.isUser ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
