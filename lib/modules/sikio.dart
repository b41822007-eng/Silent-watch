// SIKIO - Masikio ya SilentWatch
// Kazi: Kusikiliza sauti dukani, kugundua kelele za hatari

import 'bosi/event_bus.dart';

class Sikio {
  bool _sikioLinafanyaKazi = false;

  bool get sikioLinafanyaKazi => _sikioLinafanyaKazi;

  void washa() {
    _sikioLinafanyaKazi = true;
    BosiBus.send(AppEvent('SIKIO_WASHWA', {
      'eneo': 'Duka',
      'muda': DateTime.now().toString(),
    }));
  }

  void zima() {
    _sikioLinafanyaKazi = false;
  }

  // Sikio limesikia kelele kubwa
  void nimesikiaKelele(String eneo, int kiwango) {
    if (!_sikioLinafanyaKazi) return;
    // Kiwango 0-100, kama ni kubwa kuliko 70 ni hatari
    if (kiwango > 70) {
      BosiBus.send(AppEvent('KELELE_KUBWA', {
        'eneo': eneo,
        'kiwango': kiwango,
        'muda': DateTime.now().toString(),
      }));
    }
  }

  // Sikio limesikia kioo kinavunjwa
  void nimesikiaKioo(String eneo) {
    if (!_sikioLinafanyaKazi) return;
    BosiBus.send(AppEvent('KIOO_KIMEVUNJWA', {
      'eneo': eneo,
      'muda': DateTime.now().toString(),
    }));
  }
}