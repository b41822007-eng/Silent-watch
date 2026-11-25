import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  bool _sosActive = false;

  final List<String> _titles = ['Home', 'Alerts', 'Map', 'Settings'];

  Widget _buildHome() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(16),
            ),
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
            style: ElevatedButton.styleFrom(
              backgroundColor: _sosActive ? Colors.grey : Colors.red,
              padding: EdgeInsets.symmetric(horizontal: 50, vertical: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            onPressed: () {
              setState(() => _sosActive = !_sosActive);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(_sosActive ? 'SOS IMETUMWA! Tusaidie!' : 'SOS Imezimwa')),
              );
            },
            child: Text(_sosActive ? 'SOS IMETUMWA' : 'BON YEZA SOS', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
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
        ListTile(leading: Icon(Icons.warning, color: Colors.orange), title: Text('Mwanza - Nyakato'), subtitle: Text('Wizi uliripotiwa - Dakika 5 zilizopita')),
        ListTile(leading: Icon(Icons.local_hospital, color: Colors.red), title: Text('Mwanza - Pasiansi'), subtitle: Text('Ajali - Msaada unahitajika')),
        ListTile(leading: Icon(Icons.check_circle, color: Colors.green), title: Text('Mwanza - Ilemela'), subtitle: Text('Eneo salama - Hakuna tatizo')),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('SilentWatch - ${_titles[_index]}'), backgroundColor: Colors.black),
      body: _index == 0 ? _buildHome() : _index == 1 ? _buildAlerts() : Center(child: Text('Uko kwenye ${_titles[_index]}', style: TextStyle(fontSize: 22))),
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
