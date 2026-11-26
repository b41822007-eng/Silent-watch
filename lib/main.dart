import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:async';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final cameras = await availableCameras();
  runApp(SilentWatchApp(cameras: cameras));
}

class SilentWatchApp extends StatelessWidget {
  final List<CameraDescription> cameras;
  const SilentWatchApp({super.key, required this.cameras});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ShopGuardPage(cameras: cameras),
    );
  }
}

class ShopGuardPage extends StatefulWidget {
  final List<CameraDescription> cameras;
  const ShopGuardPage({super.key, required this.cameras});
  @override
  State<ShopGuardPage> createState() => _ShopGuardPageState();
}

class _ShopGuardPageState extends State<ShopGuardPage> {
  CameraController? controller;
  bool isGuarding = false;
  String status = "Duka halilindwi";
  Timer? timer;
  int seconds = 0;

  @override
  void initState() {
    super.initState();
    initCamera();
  }

  Future<void> initCamera() async {
    await Permission.camera.request();
    await Permission.microphone.request();
    if (widget.cameras.isNotEmpty) {
      controller = CameraController(widget.cameras[0], ResolutionPreset.medium, enableAudio: true);
      await controller!.initialize();
      setState(() {});
    }
  }

  void startGuard() async {
    if (controller == null || !controller!.value.isInitialized) return;
    await controller!.startVideoRecording();
    setState(() {
      isGuarding = true;
      status = "DUKA LINALINDWA - Inarekodi Kimya...";
      seconds = 0;
    });
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      setState(() => seconds++);
    });
  }

  void stopGuard() async {
    final file = await controller!.stopVideoRecording();
    timer?.cancel();
    setState(() {
      isGuarding = false;
      status = "Imesimama. Video imehifadhiwa: ${file.path}";
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Video imehifadhiwa!")),
    );
  }

  String formatTime(int s) {
    final m = (s ~/ 60).toString().padLeft(2, '0');
    final sec = (s % 60).toString().padLeft(2, '0');
    return "$m:$sec";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("SILENTWATCH - DUKA", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: controller != null && controller!.value.isInitialized
                ? CameraPreview(controller!)
                : Center(child: CircularProgressIndicator(color: Colors.red)),
          ),
          Container(
            padding: EdgeInsets.all(16),
            color: isGuarding ? Colors.red : Colors.grey[900],
            child: Column(
              children: [
                Text(status, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                SizedBox(height: 8),
                Text(formatTime(seconds), style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: isGuarding ? Colors.white : Colors.red),
                    onPressed: isGuarding ? stopGuard : startGuard,
                    child: Text(
                      isGuarding ? "SIMAMISHA ULINZI" : "ANZA KULINDA DUKA",
                      style: TextStyle(color: isGuarding ? Colors.red : Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Text("Video inahifadhiwa kimya kwenye simu", style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
