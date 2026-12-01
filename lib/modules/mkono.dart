// MKONO - Mikono ya SilentWatch
// Kazi: Kufanya vitendo dukani - kufunga mlango, kuwasha taa, kupiga kengele

import 'bosi/event_bus.dart';

class Mkono {
  bool _mkonoUnafanyaKazi = false;
  bool _mlangoUmefungwa = false;
  bool _taaZimewashwa = false;

  bool get mkonoUnafanyaKazi => _mkonoUnafanyaKazi;
  bool get mlangoUmefungwa => _mlangoUmefungwa;
  bool get taaZimewashwa => _taaZimewashwa;

  void washa() {
    _mkonoUnafanyaKazi = true;
    BosiBus.send(AppEvent('MKONO_WASHWA', {
      'muda': DateTime.now().toString(),
    }));
  }

  void zima() {
    _mkonoUnafanyaKazi = false;
  }

  // Funga mlango wa duka
  void fungaMlango() {
    if (!_mkonoUnafanyaKazi) return;
    _mlangoUmefungwa = true;
    BosiBus.send(AppEvent('MLANGO_UMEFUNGWA', {
      'muda': DateTime.now().toString(),
    }));
  }

  // Fungua mlango
  void funguaMlango() {
    if (!_mkonoUnafanyaKazi) return;
    _mlangoUmefungwa = false;
    BosiBus.send(AppEvent('MLANGO_UMEFUNGULIWA', {
      'muda': DateTime.now().toString(),
    }));
  }

  // Washa taa zote
  void washaTaa() {
    if (!_mkonoUnafanyaKazi) return;
    _taaZimewashwa = true;
    BosiBus.send(AppEvent('TAA_ZIMEWASHWA', {
      'muda': DateTime.now().toString(),
    }));
  }

  // Piga kengele ya hatari
  void pigaKengele() {
    if (!_mkonoUnafanyaKazi) return;
    BosiBus.send(AppEvent('KENGELE_IMELIA', {
      'muda': DateTime.now().toString(),
    }));
  }
}