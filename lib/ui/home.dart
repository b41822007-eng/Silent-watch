import 'package:flutter/material.dart';
import 'login.dart';
import '../modules/bosi/bosi_brain.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  bool _sosActive = false;
  bool _notify = true;

  final List<String> _titles = ['Home', 'Alerts', 'Map', 'Settings'];

  Widget _buildHome() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.grey[900], borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                Icon(Icons.shield, size: 50, color: Colors.green),
                SizedBox(height: 10),
                Text('System Active', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text('SilentWatch inakulinda - Mwanza', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text('Hali ya Hatari?', style: TextStyle(fontSize: 18)),
          SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _sosActive ? Colors.grey : Colors.red, padding: EdgeInsets.symmetric(horizontal: 50, vertical: 18), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
            onPressed: () {
              setState(() => _sosActive = !_sosActive);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_sosActive ? 'SOS IMETUMWA! Tusaidie!' : 'SOS Imezimwa')));
            },
            child: Text(_sosActive ? 'SOS IMETUMWA' : 'BONYEZA SOS', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          ),
          SizedBox(height: 20),
          Text(_sosActive ? 'Msaada unakuja...' : 'Uko salama. Bonyeza SOS ukiwa hatarini.', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildAlerts() {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        // KADI YA BOSI - Ripoti ya Akili
Container(
  width: double.infinity,
  padding: EdgeInsets.all(16),
  margin: EdgeInsets.only(bottom: 12),
  decoration: BoxDecoration(
    color: Colors.purple.shade50,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: Colors.purple),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('🤖 BOSI - RIPOTI YA LEO', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      SizedBox(height: 8),
      Text(BosiBrain.ripoti()),
      SizedBox(height: 8),
      Text('⚠️ Eneo hatari zaidi: ${BosiBrain.eneoHatariZaidi()}', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
    ],
  ),
),
        ListTile(leading: Icon(Icons.warning, color: Colors.orange), title: Text('Mwanza - Nyakato'), subtitle: Text('Wizi uliripotiwa - Dakika 5 zilizopita')),
        ListTile(leading: Icon(Icons.local_hospital, color: Colors.red), title: Text('Mwanza - Pasiansi'), subtitle: Text('Ajali - Msaada unahitajika')),
        ListTile(leading: Icon(Icons.check_circle, color: Colors.green), title: Text('Mwanza - Ilemela'), subtitle: Text('Eneo salama - Hakuna tatizo')),
      ],
    );
  }

  Widget _buildMap() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.map, size: 100, color: Colors.green),
          SizedBox(height: 20),
          Text('Ramani ya Mwanza', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text('Nyakato • Pasiansi • Ilemela • Rock City', style: TextStyle(color: Colors.grey)),
          SizedBox(height: 20),
          Text('Ramani halisi itakuja hapa (Google Maps)', style: TextStyle(color: Colors.green)),
        ],
      ),
    );
  }

  Widget _buildSettings() {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        ListTile(leading: Icon(Icons.person), title: Text('Gallant - Mwanza'), subtitle: Text('Mtumiaji wa SilentWatch')),
        SwitchListTile(title: Text('Pokea Taarifa (Notifications)'), value: _notify, onChanged: (v) => setState(() => _notify = v)),
        ListTile(leading: Icon(Icons.info), title: Text('Kuhusu App'), subtitle: Text('SilentWatch v1.0 - Made by Gallant')),
        SizedBox(height: 20),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red, padding: EdgeInsets.symmetric(vertical: 14)),
          onPressed: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()));
          },
          child: Text('TOKA / LOGOUT', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('SilentWatch - ${_titles[_index]}'), backgroundColor: Colors.black),
      body: _index == 0 ? _buildHome() : _index == 1 ? _buildAlerts() : _index == 2 ? _buildMap() : _buildSettings(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _index = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Alerts'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Map'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
