// BOSI BRAIN - Ubongo wa SilentWatch

class BosiAlert {
  final String eneo;
  final String aina; // Wizi, Ajali, Salama
  final String muda;
  BosiAlert({required this.eneo, required this.aina, required this.muda});
}

class BosiBrain {
  static List<BosiAlert> getAlerts() {
    return [
      BosiAlert(eneo: 'Nyakato', aina: 'Wizi', muda: 'Dakika 5'),
      BosiAlert(eneo: 'Pasiansi', aina: 'Ajali', muda: 'Dakika 12'),
      BosiAlert(eneo: 'Nyakato', aina: 'Wizi', muda: 'Dakika 20'),
      BosiAlert(eneo: 'Ilemela', aina: 'Salama', muda: 'Dakika 30'),
      BosiAlert(eneo: 'Rock City', aina: 'Wizi', muda: 'Saa 1'),
    ];
  }

  static String eneoHatariZaidi() {
    var alerts = getAlerts();
    Map<String, int> hesabu = {};
    for (var a in alerts) {
      if (a.aina != 'Salama') {
        hesabu[a.eneo] = (hesabu[a.eneo] ?? 0) + 1;
      }
    }
    String hatari = 'Hakuna';
    int kubwa = 0;
    hesabu.forEach((eneo, idadi) {
      if (idadi > kubwa) {
        kubwa = idadi;
        hatari = eneo;
      }
    });
    return hatari;
  }

  static String ripoti() {
    var alerts = getAlerts();
    int wizi = alerts.where((a) => a.aina == 'Wizi').length;
    int ajali = alerts.where((a) => a.aina == 'Ajali').length;
    int salama = alerts.where((a) => a.aina == 'Salama').length;
    return 'Leo Mwanza: Wizi $wizi, Ajali $ajali, Salama $salama. Eneo hatari zaidi: ${eneoHatariZaidi()}';
  }

  static String pangaSOS(String aina) {
    if (aina == 'Mtoto') return '🔴 HARAKA SANA - Mtoto hatarini!';
    if (aina == 'Ajali') return '🟠 HARAKA - Msaada wa Hospitali!';
    if (aina == 'Wizi') return '🟡 TAHADHARI - Polisi wanahitajika!';
    return '🟢 Kawaida';
  }
}
