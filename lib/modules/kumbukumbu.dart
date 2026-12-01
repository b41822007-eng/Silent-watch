// KUMBUKUMBU - Kumbukumbu ya SilentWatch
// Kazi: Kuhifadhi kila tukio lililotokea dukani

import 'bosi/event_bus.dart';

class Kumbukumbu {
  bool _kumbukumbuInafanyaKazi = false;
  final List<Map<String, dynamic>> _matukio = [];

  bool get kumbukumbuInafanyaKazi => _kumbukumbuInafanyaKazi;
  List<Map<String, dynamic>> get matukio => _matukio;
  int get idadiYaMatukio => _matukio.length;

  void washa() {
    _kumbukumbuInafanyaKazi = true;
    BosiBus.send(AppEvent('KUMBUKUMBU_WASHWA', {
      'muda': DateTime.now().toString(),
    }));
  }

  void zima() {
    _kumbukumbuInafanyaKazi = false;
  }

  // Hifadhi tukio jipya
  void hifadhiTukio(String aina, Map<String, dynamic> taarifa) {
    if (!_kumbukumbuInafanyaKazi) return;
    _matukio.add({
      'aina': aina,
      'muda': DateTime.now().toString(),
      ...taarifa,
    });
    BosiBus.send(AppEvent('TUKIO_LIMEHIFADHIWA', {
      'aina': aina,
      'idadi': _matukio.length,
    }));
  }

  // Futa kumbukumbu zote
  void futaZote() {
    _matukio.clear();
    BosiBus.send(AppEvent('KUMBUKUMBU_IMEFUTWA', {
      'muda': DateTime.now().toString(),
    }));
  }

  // Pata matukio ya aina fulani
  List<Map<String, dynamic>> pataMatukio(String aina) {
    return _matukio.where((tukio) => tukio['aina'] == aina).toList();
  }
}