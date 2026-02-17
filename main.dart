import 'package:flutter/material.dart';
import 'dart:async'; // Zamanlayıcı (Timer) için gerekli

void main() {
  runApp(const MaterialApp(
    home: PomodoroSayaci(),
    debugShowCheckedModeBanner: false,
  ));
}

class PomodoroSayaci extends StatefulWidget {
  const PomodoroSayaci({super.key});

  @override
  State<PomodoroSayaci> createState() => _PomodoroSayaciState();
}

class _PomodoroSayaciState extends State<PomodoroSayaci> {
  // Başlangıç süresi (saniye cinsinden) - 25 dakika = 1500 saniye
  int _kalanSure = 1500; 
  Timer? _zamanlayici;
  bool _calisiyorMu = false;

  void _sayaciBaslat() {
    if (_calisiyorMu) return; // Zaten çalışıyorsa tekrar başlatma

    _calisiyorMu = true;
    _zamanlayici = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_kalanSure > 0) {
          _kalanSure--;
        } else {
          _sayaciDurdur();
          // Süre bittiğinde bir uyarı verebiliriz
        }
      });
    });
  }

  void _sayaciDurdur() {
    _zamanlayici?.cancel();
    setState(() {
      _calisiyorMu = false;
    });
  }

  void _sayaciSifirla() {
    _sayaciDurdur();
    setState(() {
      _kalanSure = 1500;
    });
  }

  // Saniyeyi Dakika:Saniye formatına çeviren yardımcı fonksiyon
  String _sureyiFormatla(int saniye) {
    int dakika = saniye ~/ 60;
    int kalanSaniye = saniye % 60;
    // padLeft(2, '0') -> Saniye 9 ise '09' şeklinde görünmesini sağlar
    return '$dakika:${kalanSaniye.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(
        title: const Text('Pomodoro Sayacı'),
        backgroundColor: Colors.redAccent,
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Odaklanma Süresi',
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
          const SizedBox(height: 20),
          Text(
            _sureyiFormatla(_kalanSure),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 80,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: _calisiyorMu ? _sayaciDurdur : _sayaciBaslat,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _calisiyorMu ? Colors.orange : Colors.green,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: Text(_calisiyorMu ? 'DURDUR' : 'BAŞLAT'),
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: _sayaciSifirla,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: const Text('SIFIRLA'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}