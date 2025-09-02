import 'dart:async';
import 'dart:math';

enum ConnectionStatus { connected, disconnected }

class SpeedData {
  final double upload;   // Mbps
  final double download; // Mbps

  SpeedData(this.upload, this.download);
}

class ConnectionService {
  final _statusController = StreamController<ConnectionStatus>.broadcast();
  final _speedController = StreamController<SpeedData>.broadcast();

  bool _isConnected = false;
  Timer? _timer;
  final _random = Random();

  Stream<ConnectionStatus> get statusStream => _statusController.stream;
  Stream<SpeedData> get speedStream => _speedController.stream;

  void toggleConnection() {
    _isConnected = !_isConnected;
    _statusController.add(
      _isConnected ? ConnectionStatus.connected : ConnectionStatus.disconnected,
    );

    if (_isConnected) {
      // Comenzar a emitir velocidades simuladas cada segundo
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        final upload = _random.nextDouble() * 10; // 0-10 Mbps
        final download = _random.nextDouble() * 50; // 0-50 Mbps
        _speedController.add(SpeedData(upload, download));
      });
    } else {
      // Detener timer y emitir 0 en velocidades
      _timer?.cancel();
      _speedController.add(SpeedData(0, 0));
    }
  }

  void dispose() {
    _timer?.cancel();
    _statusController.close();
    _speedController.close();
  }
}
