import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_gemma/flutter_gemma.dart';
import 'package:flutter_gemma/core/model.dart';
import 'package:gemma_chat/providers/gemma_provider.dart';
import 'package:gemma_chat/widgets/message_area.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final gemma = FlutterGemmaPlugin.instance;

  final modelManager = gemma.modelManager;

  await modelManager.installModelFromAsset('model/gemma-2b-it-gpu-int4.bin');

  final inferenceModel = await gemma.createModel(
    maxTokens: 512,
    modelType: ModelType.gemmaIt,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => GemmaProvider(inferenceModel: inferenceModel),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SafeArea(child: MyApp()),
      ),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TextEditingController messageController = TextEditingController();

  @override
  void initState() {
    GemmaProvider gemmaProvider = Provider.of<GemmaProvider>(
      context,
      listen: false,
    );
    initialzeChat(gemmaProvider);
    super.initState();
  }

  Future initialzeChat(GemmaProvider gemmaProvider) async {
    await gemmaProvider.createChat();
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  void sendMessage(GemmaProvider gemmaProvider) {
    final message = messageController.text.trim();
    messageController.clear();
    gemmaProvider.sendMessage(message);
  }

  @override
  Widget build(BuildContext context) {
    final GemmaProvider gemmaProvider = Provider.of<GemmaProvider>(context);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(double.infinity, 80),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF0F0F0F), // Very dark grey
                Color(0xFF1C1C1C), // Dark grey
                Color(0xFF2B2B2B),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Flutter Gemma Interface',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                  SizedBox(width: 10),
                  TextButton(
                    onPressed: () {
                      gemmaProvider.clearHistory();
                    },
                    child: Text(
                      'Clear',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            MessageArea(),
            Container(
              color: Colors.white,
              padding: EdgeInsets.all(8.0),
              child: Container(
                height: 60,
                padding: EdgeInsets.all(2),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF0F0F0F), // Very dark grey
                      Color(0xFF1C1C1C), // Dark grey
                      Color(0xFF2B2B2B),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: TextField(
                      controller: messageController,
                      decoration: InputDecoration(
                        hintText: 'Type your message here...',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(16),
                        suffixIcon: IconButton(
                          onPressed: () {
                            sendMessage(gemmaProvider);
                          },
                          icon: Icon(Icons.send, color: Colors.black),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
