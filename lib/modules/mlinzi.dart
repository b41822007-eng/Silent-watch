// MLINZI - Mlinzi wa SilentWatch
// Kazi: Kulinda duka, kuchukua hatua wakati kuna hatari

import 'bosi/event_bus.dart';

class Mlinzi {
  bool _mlinziAnafanyaKazi = false;
  bool _dukaLinalindwa = false;
  int _idadiYaHatari = 0;

  bool get mlinziAnafanyaKazi => _mlinziAnafanyaKazi;
  bool get dukaLinalindwa => _dukaLinalindwa;
  int get idadiYaHatari => _idadiYaHatari;

  void washa() {
    _mlinziAnafanyaKazi = true;
    _dukaLinalindwa = true;
    BosiBus.send(AppEvent('MLINZI_WASHWA', {
      'muda': DateTime.now().toString(),
    }));
  }

  void zima() {
    _mlinziAnafanyaKazi = false;
    _dukaLinalindwa = false;
  }

  // Mlinzi ameona hatari - chukua hatua!
  void nimeonaHatari(String eneo, String aina) {
    if (!_mlinziAnafanyaKazi) return;
    _idadiYaHatari++;
    BosiBus.send(AppEvent('HATARI_IMEONEKANA', {
      'eneo': eneo,
      'aina': aina,
      'idadi': _idadiYaHatari,
      'muda': DateTime.now().toString(),
    }));
  }

  // Duka liko salama
  void dukaLikoSalama() {
    BosiBus.send(AppEvent('DUKA_LIKO_SALAMA', {
      'muda': DateTime.now().toString(),
    }));
  }
}