import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'dart:math' as math;

class SpeechScreen extends StatefulWidget {
  @override
  _SpeechScreenState createState() => _SpeechScreenState();
}

class _SpeechScreenState extends State<SpeechScreen> {
  final SpeechToText _speechToText = SpeechToText();
  bool _speechEnabled = false;
  String _lastWords = "";
  String _currentStatus = "notListening";
  double _soundLevel = 0;
  bool _isFinalResult = false;

  @override
  void initState() {
    super.initState();
    _initSpeech();
  }

  void _initSpeech() async {
    _speechEnabled = await _speechToText.initialize(
      onError: (errorNotification) => print("Init error: $errorNotification"),
      onStatus: (status) => _onStatus(status),
    );

    if (_speechEnabled) {
      _speechToText.statusListener = (status) => _onStatus(status);
      
      // Hapus listener level suara dari sini agar hanya aktif saat 'listen'
      // _speechToText.soundLevelListener = (level) => _onSoundLevelChange(level);
    }

    setState(() {});
  }

  void _startListening() async {
    if (!_speechEnabled) {
      _initSpeech();
    }

    setState(() {
      _lastWords = "";
      _isFinalResult = false;
    });

    // Aktifkan listener level suara HANYA saat mendengarkan
    await _speechToText.listen(
      onResult: _onSpeechResult,
      localeId: "id_ID",
      partialResults: true,
      listenFor: Duration(seconds: 30),
      pauseFor: Duration(seconds: 5),
      // Set listener level suara di dalam 'listen'
      onSoundLevelChange: (level) => _onSoundLevelChange(level),
    );

    setState(() {});
  }

  void _stopListening() async {
    await _speechToText.stop();
    setState(() {
      _soundLevel = 0; // Reset level suara saat berhenti
    });
  }

  void _onStatus(String status) {
    setState(() {
      _currentStatus = status;
      if (status == "done" || status == "notListening") {
        _soundLevel = 0;
      }
    });
  }

  void _onSoundLevelChange(double level) {
    setState(() {
      _soundLevel = level;
    });
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    setState(() {
      _lastWords = result.recognizedWords;
      _isFinalResult = result.finalResult;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Tema Putih Elegan
      backgroundColor: Colors.white,
      appBar: AppBar(
        // 2. AppBar Rata (Flat)
        title: Text('Speech to Text'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87, // Warna untuk teks dan ikon
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Status: $_currentStatus',
              style: TextStyle(fontSize: 18.0, color: Colors.grey[600]),
            ),
            SizedBox(height: 20),

            // 3. Visualizer dengan Warna Aksen
            Text("Level Suara:"),
            SizedBox(height: 10),
            AnimatedContainer(
              duration: Duration(milliseconds: 150),
              width: 150, // Sedikit lebih besar
              height: 150,
              decoration: BoxDecoration(
                // Warna aksen tipis (biru)
                color: _speechToText.isListening
                    ? Colors.blue[50]
                    : Colors.grey[200],
                shape: BoxShape.circle,
              ),
              child: Center(
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 50),
                  // Scaling level suara disesuaikan
                  width: 30 + math.max(0, _soundLevel) * 1.2, 
                  height: 30 + math.max(0, _soundLevel) * 1.2,
                  decoration: BoxDecoration(
                    // Warna aksen utama (biru)
                    color: _speechToText.isListening
                        ? Colors.blue
                        : Colors.grey[400],
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),

            SizedBox(height: 30),

            Text(
              'Hasil Teks:',
              style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(24),
                child: Text(
                  _speechToText.isListening
                      ? "Mendengarkan..."
                      : _speechEnabled
                          ? _lastWords.isEmpty
                              ? 'Ketuk mic untuk mulai...'
                              : _lastWords
                          : 'Speech tidak tersedia',
                  style: TextStyle(
                    fontSize: 22.0, // Perbesar font hasil
                    color: _isFinalResult ? Colors.black87 : Colors.grey[700],
                    fontStyle:
                        _isFinalResult ? FontStyle.normal : FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
      // 4. Floating Action Button (FAB) yang Intuitif
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed:
            _speechToText.isNotListening ? _startListening : _stopListening,
        tooltip: 'Listen',
        // Ganti ikon agar lebih intuitif:
        // - Tampilkan MIC jika siap/berhenti
        // - Tampilkan STOP jika sedang mendengarkan
        child: Icon(_speechToText.isListening ? Icons.stop_rounded : Icons.mic_rounded),
        backgroundColor: Colors.blue, // Warna aksen
        foregroundColor: Colors.white,
        elevation: 2.0,
      ),
    );
  }
}