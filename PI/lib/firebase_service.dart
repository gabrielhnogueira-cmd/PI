import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';

class FirebaseService {
  final String baseUrl;
  final String authToken;

  FirebaseService(this.baseUrl, this.authToken);

  Future<bool> enviarPeso(double peso) async {
    final url = Uri.parse('$baseUrl/peso.json?auth=$authToken');
  final dataFormatada = DateFormat('dd/MM/yyyy HH:mm:ss').format(DateTime.now());
  final body = jsonEncode({'valor': peso, 'timestamp': dataFormatada});
    final response = await http.patch(url, body: body, headers: {'Content-Type': 'application/json'});
    if (response.statusCode == 200) {
      return true;
    } else {
      print('Erro ao enviar peso: ${response.statusCode}');
      return false;
    }
  }
}