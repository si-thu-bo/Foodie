import 'package:foodie/utils/vary.dart';
import 'package:foodie/utils/consts.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Kpo {
  static String SOCKET_ENDPOINT = "$BASE_URL/chat?token=${Vary.token}";
  static IO.Socket? socket;

  static getSocket() {
    socket = IO.io(
      SOCKET_ENDPOINT,
      IO.OptionBuilder().setTransports(['websocket']).build(),
    );
    socket?.onConnect((_) {
      print('Socket connected!');
    });
  }

}
