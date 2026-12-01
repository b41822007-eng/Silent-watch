// MTANDAO - Mtandao wa SilentWatch
// Kazi: Kumtumia mmiliki ujumbe na taarifa

import 'bosi/event_bus.dart';

class Mtandao {
  bool _mtandaoUnafanyaKazi = false;
  bool _umeunganishwa = false;
  String _ujumbeWaMwisho = '';

  bool get mtandaoUnafanyaKazi => _mtandaoUnafanyaKazi;
  bool get umeunganishwa => _umeunganishwa;
  String get ujumbeWaMwisho => _ujumbeWaMwisho;

  void washa() {
    _mtandaoUnafanyaKazi = true;
    _umeunganishwa = true;
    BosiBus.send(AppEvent('MTANDAO_WASHWA', {
      'muda': DateTime.now().toString(),
    }));
  }

  void zima() {
    _mtandaoUnafanyaKazi = false;
    _umeunganishwa = false;
  }

  // Tuma ujumbe kwa mmiliki
  void tumaUjumbe(String namba, String ujumbe) {
    if (!_mtandaoUnafanyaKazi) return;
    _ujumbeWaMwisho = ujumbe;
    BosiBus.send(AppEvent('UJUMBE_UMETUMWA', {
      'namba': namba,
      'ujumbe': ujumbe,
      'muda': DateTime.now().toString(),
    }));
  }

  // Tuma taarifa ya hatari
  void tumaTaarifaHatari(String eneo, String aina) {
    tumaUjumbe('Mmiliki', 'HATARI dukani! $aina imetokea $eneo. Angalia sasa!');
  }
}