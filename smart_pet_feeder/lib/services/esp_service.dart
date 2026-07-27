import 'package:http/http.dart' as http;

class EspService {
  static const String espBase = 'http://192.168.43.122'; // <<-- your ESP32 IP
  static const String token = 'my-secret-token'; // same as ESP32

  static Future<void> feedNow() async {
    final url = Uri.parse('$espBase/feed?token=$token');
    final res = await http.get(url);
    print('ESP Response: ${res.body}');
  }
}
'