// SAUTI - Sauti ya SilentWatch
// Kazi: Kuongea na kutoa onyo dukani

import 'bosi/event_bus.dart';

class Sauti {
  bool _sautiInafanyaKazi = false;
  String _ujumbeWaMwisho = '';

  bool get sautiInafanyaKazi => _sautiInafanyaKazi;
  String get ujumbeWaMwisho => _ujumbeWaMwisho;

  void washa() {
    _sautiInafanyaKazi = true;
    BosiBus.send(AppEvent('SAUTI_WASHWA', {
      'muda': DateTime.now().toString(),
    }));
  }

  void zima() {
    _sautiInafanyaKazi = false;
  }

  // Sema ujumbe dukani
  void sema(String ujumbe) {
    if (!_sautiInafanyaKazi) return;
    _ujumbeWaMwisho = ujumbe;
    BosiBus.send(AppEvent('SAUTI_IMETOLEWA', {
      'ujumbe': ujumbe,
      'muda': DateTime.now().toString(),
    }));
  }

  // Onyo la mwizi
  void onyaMwizi() {
    sema('Tafadhali toka dukani sasa! Polisi wamejulishwa!');
  }

  // Karibu mteja
  void karibuMteja() {
    sema('Karibu sana dukani kwetu!');
  }
}