import 'package:socket_io_client/socket_io_client.dart';

class SocketClient {
  Socket? socket;
  static final SocketClient _instance = SocketClient._internal();

  SocketClient._internal() {
    const server = 'http://10.0.2.2:3000';
    socket = io(server, <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': true,
    });

    socket?.connect();
  }

  static SocketClient get instance => _instance;
  factory SocketClient() => _instance;
}
