import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TtsScreen extends StatefulWidget {
  @override
  _TtsScreenState createState() => _TtsScreenState();
}

class _TtsScreenState extends State<TtsScreen> {
  FlutterTts flutterTts = FlutterTts();
  TextEditingController textController =
      TextEditingController(text: "Hello, Flutter! Try to type something else.");

  Future<void> _speak() async {
    await flutterTts.setVolume(1.0);
    await flutterTts.setSpeechRate(0.5); // 0.0 - 1.0
    await flutterTts.setPitch(1.0); // 0.5 - 2.0
    await flutterTts.setLanguage("en-US"); // Ganti ke "id-ID" untuk Indonesia

    if (textController.text.isNotEmpty) {
      await flutterTts.speak(textController.text);
    }
  }

  Future<void> _stop() async {
    await flutterTts.stop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Tema Putih Elegan
      backgroundColor: Colors.white,
      appBar: AppBar(
        // 2. AppBar Rata (Flat)
        title: Text('Text to Speech'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87, // Warna untuk teks dan ikon (tombol kembali)
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            SizedBox(height: 16),
            // 3. TextField Modern
            TextField(
              controller: textController,
              minLines: 5, // Memberi ruang lebih untuk mengetik
              maxLines: 10,
              decoration: InputDecoration(
                hintText: 'Ketik sesuatu untuk diubah...',
                // Estetika "Outline" yang modern
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: Colors.blue, width: 2.0),
                ),
                fillColor: Colors.grey.shade50,
                filled: true,
              ),
            ),
            SizedBox(height: 24),
            
            // 4. Tombol dengan Hierarki Visual
            Row(
              children: [
                // Tombol Sekunder (Stop)
                OutlinedButton.icon(
                  onPressed: _stop,
                  icon: Icon(Icons.stop_rounded),
                  label: Text("Stop"),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: BorderSide(color: Colors.red.shade200),
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                ),
                SizedBox(width: 16),
                // Tombol Primer (Speak)
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _speak,
                    icon: Icon(Icons.volume_up_rounded),
                    label: Text("Speak"),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.blue, // Aksen warna
                      padding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}