import 'package:flutter/material.dart';
import 'package:simple_stt_tts/text.dart'; // Import TtsScreen Anda
import 'speech.dart'; // Import SpeechScreen Anda

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Voice Demo',
      debugShowCheckedModeBanner: false, // Menghilangkan banner "DEBUG"
      
      // ==========================================================
      // 1. TEMA "PUTIH ELEGAN" DITETAPKAN DI SINI
      // ==========================================================
      theme: ThemeData(
        // Gunakan Material 3 untuk efek modern
        useMaterial3: true,
        
        // Atur skema warna dasar. Kita gunakan biru sebagai aksen.
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          background: Colors.white, // Latar belakang utama adalah putih
        ),
        
        // Atur warna latar belakang Scaffold
        scaffoldBackgroundColor: Colors.white,
        
        // Atur App Bar agar 'flat' dan menyatu dengan latar belakang
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white, // Latar belakang AppBar putih
          elevation: 0, // Menghilangkan bayangan (shadow)
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
          // Atur warna teks dan ikon di AppBar
          iconTheme: IconThemeData(color: Colors.black87),
          titleTextStyle: TextStyle(
            color: Colors.black87,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      home: const MyHomePage(title: 'Voice Services'), // Judul AppBar baru
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  
  // ==========================================================
  // 2. LAYOUT "ELEGAN" DIBUAT DI SINI
  // ==========================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Judul kecil di dalam body
            Text(
              'Pilih Layanan',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
            ),
            const SizedBox(height: 24),

            // Tombol Navigasi 1: Speech to Text
            _buildNavigationCard(
              context,
              icon: Icons.mic_none_outlined,
              title: 'Speech to Text',
              subtitle: 'Ubah rekaman suara menjadi teks.',
              color: Colors.blue, // Warna aksen
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SpeechScreen()),
                );
              },
            ),

            const SizedBox(height: 16), // Jarak antar tombol

            // Tombol Navigasi 2: Text to Speech
            _buildNavigationCard(
              context,
              icon: Icons.volume_up_outlined,
              title: 'Text to Speech',
              subtitle: 'Ubah teks menjadi narasi suara.',
              color: Colors.green, // Warna aksen
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TtsScreen()),
                );
              },
            ),
          ],
        ),
      ),
      // Kita tidak memerlukan FloatingActionButton lagi
      // floatingActionButton: ...
    );
  }

  // ==========================================================
  // 3. WIDGET KUSTOM UNTUK TOMBOL KARTU YANG ELEGAN
  // ==========================================================
  /// Widget helper untuk membuat kartu navigasi yang bisa diklik.
  Widget _buildNavigationCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell( // Membuat widget bisa diklik
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.0), // Radius klik agar rapi
      child: Container(
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: Colors.white, // Latar belakang kartu
          borderRadius: BorderRadius.circular(16.0),
          // Bayangan (shadow) yang sangat halus untuk efek "terangkat"
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.12),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          // Garis tepi (border) yang tipis
          border: Border.all(color: Colors.grey.shade200, width: 1),
        ),
        child: Row(
          children: [
            // Ikon dengan latar belakang berwarna
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1), // Warna aksen tipis
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Icon(icon, size: 30.0, color: color), // Ikon
            ),
            const SizedBox(width: 16.0),
            
            // Kolom untuk Teks Judul dan Subjudul
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[700],
                        ),
                  ),
                ],
              ),
            ),
            // Ikon panah di sebelah kanan
            const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
          ],
        ),
      ),
    );
  }
}