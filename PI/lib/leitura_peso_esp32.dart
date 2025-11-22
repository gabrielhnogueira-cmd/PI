import 'package:http/http.dart' as http;
import 'dart:convert';

class LeituraPesoESP32 {
  final String ipESP32;

  LeituraPesoESP32(this.ipESP32);

  Future<double?> lerPeso() async {
    try {
      final url = Uri.parse('http://172.20.10.3/peso');
        final response = await http.get(url).timeout(Duration(seconds: 10));
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return (json['valor'] as num).toDouble();
      }
    } catch (e) {
      print('Erro ao ler peso: $e');
    }
    return null;
  }
}