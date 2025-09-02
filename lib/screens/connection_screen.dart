import 'package:flutter/material.dart';
import '../services/connection_service.dart';
import '../components/connection_status_widget.dart';

class ConnectionScreen extends StatefulWidget {
  const ConnectionScreen({super.key});

  @override
  State<ConnectionScreen> createState() => _ConnectionScreenState();
}

class _ConnectionScreenState extends State<ConnectionScreen> {
  final ConnectionService _service = ConnectionService();

  ConnectionStatus _status = ConnectionStatus.disconnected;
  SpeedData _speed = SpeedData(0, 0);

  @override
  void initState() {
    super.initState();
    _service.statusStream.listen((newStatus) {
      setState(() {
        _status = newStatus;
      });
    });
    _service.speedStream.listen((newSpeed) {
      setState(() {
        _speed = newSpeed;
      });
    });
  }

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isConnected = _status == ConnectionStatus.connected;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Estado de Conexión y Velocidad'),
      ),
      body: Center(
        child: ConnectionStatusWidget(
          status: _status,
          speed: _speed,
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _service.toggleConnection,
        icon: Icon(isConnected ? Icons.wifi_off : Icons.wifi),
        label: Text(isConnected ? 'Desconectar' : 'Conectar'),
      ),
    );
  }
}
