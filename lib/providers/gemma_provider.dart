import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_gemma/flutter_gemma.dart';
import 'package:gemma_chat/models/message.dart';

class GemmaProvider extends ChangeNotifier {
  GemmaProvider({required this.inferenceModel});

  final InferenceModel? inferenceModel;
  late final InferenceChat? chatInference;

  final List<MessageModel> _messages = [];

  List<MessageModel> get messages => _messages;

  bool _isInitialized = false;

  Future<InferenceChat?> createChat() async {
    if (inferenceModel == null) {
      throw Exception('Inference model is not initialized');
    }
    if (_isInitialized) {
      chatInference = inferenceModel!.chat;
    }
    final res = await inferenceModel!.createChat();
    chatInference = inferenceModel!.chat;
    _isInitialized = true;
    notifyListeners();
    return res;
  }

  sendMessage(String message) async {
    messages.add(MessageModel(message: message, isUser: true));
    notifyListeners();
    if (chatInference == null) {
      throw Exception('Chat inference is null.');
    }
    messages.add(MessageModel(message: 'Waiting....', isUser: false));
    await chatInference!.addQueryChunk(Message(text: message, isUser: true));

    final responseMessage = await chatInference!.generateChatResponse();
    messages.removeLast();
    if (responseMessage is TextResponse) {
      messages.add(MessageModel(message: responseMessage.token, isUser: false));
    }
    notifyListeners();
  }

  clearHistory() async {
    log(chatInference!.fullHistory.length.toString());
    chatInference!.clearHistory();
    messages.clear();
    notifyListeners();
  }
}
