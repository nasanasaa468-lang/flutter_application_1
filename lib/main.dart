import 'package:flutter/material.dart';
import 'dart:ui';
import 'dart:math';
import 'dart:async';

void main() {
  runApp(const AyIziApp());
}

class AyIziApp extends StatelessWidget {
  const AyIziApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "TUA: Gökyüzünün Ötesi",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark),
      home: const SpaceHomePage(),
    );
  }
}

// --- 1. SAYFA: GİRİŞ VE FIRLATMA ---
class SpaceHomePage extends StatefulWidget {
  const SpaceHomePage({super.key});

  @override
  State<SpaceHomePage> createState() => _SpaceHomePageState();
}

class _SpaceHomePageState extends State<SpaceHomePage>
    with TickerProviderStateMixin {
  late AnimationController _starController;
  late AnimationController _rocketController;
  late Animation<double> _rocketOffset;
  bool isTurkish = true;

  @override
  void initState() {
    super.initState();
    _starController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
    _rocketController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _rocketOffset = Tween<double>(begin: 0, end: -1000).animate(
      CurvedAnimation(parent: _rocketController, curve: Curves.easeInQuart),
    );
  }

  @override
  void dispose() {
    _starController.dispose();
    _rocketController.dispose();
    super.dispose();
  }

  void _launch() async {
    await _rocketController.forward();
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const MissionControlPage()),
    ).then((_) => _rocketController.reset());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF010206),
      body: Stack(
        children: [
          AnimatedBuilder(
            animation: _starController,
            builder: (c, w) => CustomPaint(
              painter: StarPainter(_starController.value),
              child: Container(),
            ),
          ),
          Center(
            child: Container(
              width: MediaQuery.of(context).size.width * 0.85,
              height: MediaQuery.of(context).size.height * 0.75,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.03),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white10),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(50.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isTurkish
                                ? "TUA: MİLLİ UZAY PROGRAMI"
                                : "TUA: NATIONAL SPACE PROGRAM",
                            style: const TextStyle(
                              fontSize: 35,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            width: 50,
                            height: 4,
                            color: Colors.redAccent,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            isTurkish
                                ? "Cumhuriyetimizin 100. yılında Ay'a yolculuk başlıyor!"
                                : "The journey to the Moon begins in the 100th year of our Republic!",
                            style: const TextStyle(
                              fontSize: 18,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 40),
                          ElevatedButton.icon(
                            onPressed: _launch,
                            icon: const Icon(Icons.rocket_launch),
                            label: Text(
                              isTurkish ? "GÖREVE BAŞLA" : "START MISSION",
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 40,
                                vertical: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: AnimatedBuilder(
                      animation: _rocketOffset,
                      builder: (context, child) => Transform.translate(
                        offset: Offset(0, _rocketOffset.value),
                        child: Center(
                          child: Image.network(
                            'https://upload.wikimedia.org/wikipedia/tr/0/08/TUA_logo.png',
                            height: 200,
                            errorBuilder: (c, e, s) => const Icon(
                              Icons.rocket,
                              size: 150,
                              color: Colors.redAccent,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- 2. SAYFA: KONTROL PANELİ VE AY'A İNİŞ ---
class MissionControlPage extends StatefulWidget {
  const MissionControlPage({super.key});

  @override
  State<MissionControlPage> createState() => _MissionControlPageState();
}

class _MissionControlPageState extends State<MissionControlPage> {
  double speed = 27500.0;
  int distance = 100; // Simülasyon hızlı bitsin diye 100'den başlattım
  double fuel = 94.0;
  bool isLanded = false;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
      if (mounted) {
        setState(() {
          if (distance > 0) {
            distance -= 1; // Hızla Ay'a yaklaşıyoruz
            speed -= 50; // Yavaşlıyoruz (İniş modu)
            fuel -= 0.02;
          } else {
            isLanded = true; // AY'A İNİLDİ!
            _timer.cancel();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF010206),
      body: isLanded ? _buildSuccessScreen() : _buildControlPanel(),
    );
  }

  // AY'A İNİŞ BAŞARILI EKRANI
  Widget _buildSuccessScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.star, color: Colors.yellow, size: 100),
          const SizedBox(height: 20),
          const Text(
            "GÖREV BAŞARILI!",
            style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.bold,
              color: Colors.redAccent,
              letterSpacing: 5,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "TÜRK BAYRAĞI AY YÜZEYİNDE!",
            style: TextStyle(fontSize: 20, color: Colors.white70),
          ),
          const SizedBox(height: 50),
          // Sembolik Ay ve Bayrak Alanı
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white24, width: 2),
            ),
            child: const Icon(Icons.flag, color: Colors.red, size: 80),
          ),
          const SizedBox(height: 50),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("ÜSSE GERİ DÖN"),
          ),
        ],
      ),
    );
  }

  // KONTROL PANELİ EKRANI
  Widget _buildControlPanel() {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        children: [
          const SizedBox(height: 40),
          const Text(
            "KONTROL MERKEZİ",
            style: TextStyle(
              fontSize: 24,
              letterSpacing: 4,
              color: Colors.white54,
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              children: [
                _buildCard(
                  "HIZ",
                  "${speed.toStringAsFixed(0)} KM/S",
                  Colors.orangeAccent,
                ),
                _buildCard("AY MESAFESİ", "$distance KM", Colors.blueAccent),
                _buildCard(
                  "YAKIT",
                  "%${fuel.toStringAsFixed(1)}",
                  Colors.greenAccent,
                ),
                _buildCard("DURUM", "ALÇALMA", Colors.redAccent),
              ],
            ),
          ),
          const LinearProgressIndicator(
            color: Colors.redAccent,
            backgroundColor: Colors.white10,
          ),
          const SizedBox(height: 20),
          const Text(
            "İNİŞE GEÇİLDİ - SİSTEMLER NORMAL",
            style: TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(String t, String v, Color c) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c.withOpacity(0.2)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(t, style: const TextStyle(fontSize: 12, color: Colors.white38)),
          const SizedBox(height: 10),
          Text(
            v,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: c,
            ),
          ),
        ],
      ),
    );
  }
}

// ARKA PLAN YILDIZLARI
class StarPainter extends CustomPainter {
  final double p;
  StarPainter(this.p);
  @override
  void paint(Canvas canvas, Size size) {
    final r = Random(42);
    for (int i = 0; i < 150; i++) {
      canvas.drawCircle(
        Offset(
          r.nextDouble() * size.width,
          (r.nextDouble() * size.height + (p * size.height)) % size.height,
        ),
        r.nextDouble() * 2,
        Paint()..color = Colors.white.withOpacity(r.nextDouble()),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => true;
}
