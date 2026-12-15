import 'package:flutter/material.dart';
import 'package:firebase_ai/firebase_ai.dart';

class GeminiAIPage extends StatefulWidget {
  const GeminiAIPage({super.key});

  @override
  State<GeminiAIPage> createState() => _GeminiAIPageState();
}

class _GeminiAIPageState extends State<GeminiAIPage> {
  final TextEditingController questionController =
      TextEditingController();

  String aiResponse = '';
  bool isLoading = false;

  Future<void> askGemini() async {
    final question = questionController.text.trim();

    if (question.isEmpty || isLoading) return;

    setState(() {
      isLoading = true;
      aiResponse = '';
    });

    try {
      final model = FirebaseAI.googleAI().generativeModel(
        model: 'gemini-3.5-flash-lite',
      );

      final response = await model.generateContent([
        Content.text(question),
      ]);

      if (!mounted) return;

      setState(() {
        aiResponse =
            response.text ?? 'No response received from Gemini.';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        aiResponse = 'Error: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    questionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hotel AI Assistant'),
        backgroundColor: const Color(0xFF604930),
        foregroundColor: const Color(0xFFEFDECD),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/hotel_background.jpeg'),
            fit: BoxFit.cover,
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Ask Gemini AI',
              style: TextStyle(
                fontFamily: 'serif',
                color: Color(0xFF604930),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: questionController,
              maxLines: 3,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Color(0xFFEFDECD),
                labelText: 'Enter your question',
                hintText:
                    'What should I consider when booking a hotel?',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : askGemini,
                child: const Text('Ask Gemini'),
              ),
            ),

            const SizedBox(height: 20),

            if (isLoading)
              const Center(
                child: CircularProgressIndicator(),
              ),

            if (aiResponse.isNotEmpty)
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    aiResponse,
                    style: const TextStyle(
                      fontFamily: 'serif',
                      fontWeight: FontWeight.bold,
                      fontSize: 16),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}