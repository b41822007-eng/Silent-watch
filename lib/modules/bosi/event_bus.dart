import 'dart:async';

class AppEvent {
  final String type;
  final Map<String, dynamic> data;
  AppEvent(this.type, this.data);
}

class BosiBus {
  static final _controller = StreamController<AppEvent>.broadcast();
  static void send(AppEvent e) => _controller.add(e);
  static Stream<AppEvent> listen() => _controller.stream;
}
