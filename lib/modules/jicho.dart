// JICHO - Macho ya SilentWatch
// Kazi: Kuona, kutambua mtu, kutuma taarifa kwa Bosi

import 'bosi/event_bus.dart';

class Jicho {
  bool _kameraInafanyaKazi = false;

  bool get kameraInafanyaKazi => _kameraInafanyaKazi;

  // Washa kamera
  void washa() {
    _kameraInafanyaKazi = true;
    BosiBus.send(AppEvent('JICHO_WASHWA', {
      'eneo': 'Duka',
      'muda': DateTime.now().toString(),
    }));
  }

  // Zima kamera
  void zima() {
    _kameraInafanyaKazi = false;
    BosiBus.send(AppEvent('JICHO_ZIMWA', {
      'eneo': 'Duka',
      'muda': DateTime.now().toString(),
    }));
  }

  // Jicho limeona mtu
  void nimeonaMtu(String eneo) {
    if (!_kameraInafanyaKazi) return;
    BosiBus.send(AppEvent('MTU_AMEINGIA', {
      'eneo': eneo,
      'muda': DateTime.now().toString(),
    }));
  }

  // Jicho limeona kitu cha hatari
  void nimeonaHatari(String eneo, String aina) {
    if (!_kameraInafanyaKazi) return;
    BosiBus.send(AppEvent('HATARI', {
      'eneo': eneo,
      'aina': aina,
      'muda': DateTime.now().toString(),
    }));
  }
}