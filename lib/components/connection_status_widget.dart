import 'package:flutter/material.dart';
import '../services/connection_service.dart';

class ConnectionStatusWidget extends StatelessWidget {
  final ConnectionStatus status;
  final SpeedData speed;

  const ConnectionStatusWidget({
    super.key,
    required this.status,
    required this.speed,
  });

  @override
  Widget build(BuildContext context) {
    final isConnected = status == ConnectionStatus.connected;

    String formatSpeed(double speed) => speed.toStringAsFixed(2);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          isConnected ? Icons.wifi : Icons.wifi_off,
          size: 100,
          color: isConnected ? Colors.green : Colors.red,
        ),
        const SizedBox(height: 16),
        Text(
          isConnected ? 'Conectado' : 'Desconectado',
          style: TextStyle(
            fontSize: 24,
            color: isConnected ? Colors.green : Colors.red,
          ),
        ),
        const SizedBox(height: 32),
        if (isConnected) ...[
          Text(
            'Velocidad de subida: ${formatSpeed(speed.upload)} Mbps',
            style: const TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 8),
          Text(
            'Velocidad de bajada: ${formatSpeed(speed.download)} Mbps',
            style: const TextStyle(fontSize: 18),
          ),
        ] else
          const Text(
            'No hay conexión, no hay velocidad',
            style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
          ),
      ],
    );
  }
}
