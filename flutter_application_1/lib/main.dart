import 'package:flutter/material.dart';

void main() => runApp(const UzayLimaniApp());

class UzayLimaniApp extends StatelessWidget {
  const UzayLimaniApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF03050C),
        primaryColor: const Color(0xFF00FFFF),
      ),
      home: const SplashScreen(),
    );
  }
}

// --- 1. GİRİŞ EKRANI (SPLASH) ---
class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0A0E21), Color(0xFF03050C)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.rocket_launch,
                size: 100, color: Color(0xFF00FFFF)),
            const SizedBox(height: 40),
            const Text("TÜRKİYE\nUZAY LİMANI",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4)),
            const SizedBox(height: 10),
            const Text("81 İL TAM KAPSAMLI ANALİZ",
                style: TextStyle(color: Color(0xFF00FFFF))),
            const SizedBox(height: 80),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00FFFF),
                foregroundColor: Colors.black,
                padding:
                    const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const MapSelectionScreen())),
              child: const Text("SİMÜLASYONU BAŞLAT",
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

// --- 2. ŞEHİR SEÇİM EKRANI ---
class MapSelectionScreen extends StatefulWidget {
  const MapSelectionScreen({Key? key}) : super(key: key);
  @override
  State<MapSelectionScreen> createState() => _MapSelectionScreenState();
}

class _MapSelectionScreenState extends State<MapSelectionScreen> {
  final List<String> tumIller = [
    "Adana",
    "Adıyaman",
    "Afyonkarahisar",
    "Ağrı",
    "Amasya",
    "Ankara",
    "Antalya",
    "Artvin",
    "Aydın",
    "Balıkesir",
    "Bilecik",
    "Bingöl",
    "Bitlis",
    "Bolu",
    "Burdur",
    "Bursa",
    "Çanakkale",
    "Çankırı",
    "Çorum",
    "Denizli",
    "Diyarbakır",
    "Edirne",
    "Elazığ",
    "Erzincan",
    "Erzurum",
    "Eskişehir",
    "Gaziantep",
    "Giresun",
    "Gümüşhane",
    "Hakkari",
    "Hatay",
    "Isparta",
    "Mersin",
    "İstanbul",
    "İzmir",
    "Kars",
    "Kastamonu",
    "Kayseri",
    "Kırklareli",
    "Kırşehir",
    "Kocaeli",
    "Konya",
    "Kütahya",
    "Malatya",
    "Manisa",
    "Kahramanmaraş",
    "Mardin",
    "Muğla",
    "Muş",
    "Nevşehir",
    "Niğde",
    "Ordu",
    "Rize",
    "Sakarya",
    "Samsun",
    "Siirt",
    "Sinop",
    "Sivas",
    "Tekirdağ",
    "Tokat",
    "Trabzon",
    "Tunceli",
    "Şanlıurfa",
    "Uşak",
    "Van",
    "Yozgat",
    "Zonguldak",
    "Aksaray",
    "Bayburt",
    "Karaman",
    "Kırıkkale",
    "Batman",
    "Şırnak",
    "Bartın",
    "Ardahan",
    "Iğdır",
    "Yalova",
    "Karabük",
    "Kilis",
    "Osmaniye",
    "Düzce"
  ];

  List<String> filtrelenmisIller = [];
  String aramaMetni = "";

  @override
  void initState() {
    super.initState();
    filtrelenmisIller = tumIller;
  }

  void _aramaYap(String deger) {
    setState(() {
      aramaMetni = deger;
      filtrelenmisIller = tumIller
          .where((il) => il.toLowerCase().contains(deger.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("STRATEJİK BÖLGE ANALİZİ")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              onChanged: _aramaYap,
              decoration: InputDecoration(
                hintText: "İl ara...",
                prefixIcon: const Icon(Icons.search, color: Color(0xFF00FFFF)),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 2.2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: filtrelenmisIller.length,
              itemBuilder: (context, index) {
                String sehir = filtrelenmisIller[index];
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF121523)),
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              AnalysisPanel(cityName: sehir))),
                  child: Text(sehir, style: const TextStyle(fontSize: 10)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// --- 3. ANALİZ PANELİ (YENİLENMİŞ) ---
class AnalysisPanel extends StatelessWidget {
  final String cityName;
  const AnalysisPanel({Key? key, required this.cityName}) : super(key: key);

  Map<String, dynamic> _getVeri(String sehir) {
    if (sehir == "Denizli") return {"m": 77, "g": 65, "l": 80};
    if (sehir == "Konya") return {"m": 92, "g": 98, "l": 85};
    if (sehir == "Mersin") return {"m": 95, "g": 82, "l": 96};
    if (sehir == "Ankara") return {"m": 80, "g": 85, "l": 98};
    return {
      "m": 60 + (sehir.length * 2) % 35,
      "g": 50 + (sehir.length * 3) % 45,
      "l": 55 + (sehir.length * 4) % 40,
    };
  }

  // --- ANALİZ VE AÇIKLAMA MANTIĞI ---
  String _analizMetniUret(double m, double g, double l) {
    if (m >= 90 && g >= 90) {
      return "KRİTİK ONAY: $cityName, hem meteorolojik hem de jeolojik açıdan en güvenli bölgedir. Fırlatma maliyeti minimum seviyededir.";
    } else if (g < 70) {
      return "RİSKLİ BÖLGE: Sismik stabilite düşük. Altyapı maliyeti yüksek olabilir, ancak lojistik destekle telafi edilebilir.";
    } else if (m < 75) {
      return "METEOROLOJİK KISIT: Yılın belirli dönemlerinde fırlatma operasyonları hava şartları nedeniyle ertelenebilir.";
    } else {
      return "STRATEJİK UYGUNLUK: Bölge genel standartları karşılamaktadır. Operasyonel saha hazırlıkları başlatılabilir.";
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = _getVeri(cityName);
    final analiz = _analizMetniUret(
        data['m'].toDouble(), data['g'].toDouble(), data['l'].toDouble());

    return Scaffold(
      appBar: AppBar(title: Text("$cityName ANALİZ RAPORU")),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            _buildStatBar("METEOROLOJİK UYGUNLUK", data['m'].toDouble()),
            _buildStatBar("JEOLOJİK STABİLİTE", data['g'].toDouble()),
            _buildStatBar("LOJİSTİK KAPASİTE", data['l'].toDouble()),
            const SizedBox(height: 40),

            // ANALİZ AÇIKLAMA KUTUSU
            Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF0A0E21),
                border:
                    Border.all(color: const Color(0xFF00FFFF).withOpacity(0.5)),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("SİSTEM DEĞERLENDİRMESİ",
                      style: TextStyle(
                          color: Color(0xFF00FFFF),
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(analiz,
                      style: const TextStyle(
                          color: Colors.white70, fontStyle: FontStyle.italic)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatBar(String title, double val) {
    Color color = val >= 90
        ? Colors.greenAccent
        : (val >= 70 ? Colors.yellowAccent : Colors.redAccent);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(title),
            Text("%${val.toInt()}",
                style: TextStyle(color: color, fontWeight: FontWeight.bold))
          ]),
          const SizedBox(height: 8),
          LinearProgressIndicator(
              value: val / 100,
              color: color,
              backgroundColor: Colors.white10,
              minHeight: 12),
        ],
      ),
    );
  }
}
