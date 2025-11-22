import 'package:esp32_realtime/leitura_peso_esp32.dart';
import 'package:esp32_realtime/firebase_service.dart';
import 'package:esp32_realtime/auth_service.dart';
import 'dart:async';
import 'package:esp32_realtime/database_config.dart';
import 'package:esp32_realtime/database_connection.dart';
import 'package:esp32_realtime/leitura_peso.dart';
import 'package:esp32_realtime/leitura_peso_dao.dart';
import 'package:esp32_realtime/evento.dart';
import 'package:esp32_realtime/evento_dao.dart';

void main() async {
  final leitor = LeituraPesoESP32('172.20.10.3');
  final authService = AuthService();
  final token = await authService.autenticarAnonimamente();

  if (token == null) {
    print('Não foi possível autenticar no Firebase.');
    return;
  }

  final firebase = FirebaseService('https://balan-50ce4-default-rtdb.firebaseio.com/', token);

  final config = DatabaseConfig(
    host: 'localhost', 
    port: 3306, 
    user: 'root', 
    password: 'Gabriel123.', 
    dbName: 'iot_balanca',
  );
  final db = DatabaseConnection(config);
  final conectado = await db.connect(); 
  if (!conectado) {
    print('Não foi possível conectar ao banco de dados!');
    return;
  }

  final leituraPesoDao = LeituraPesoDao(db);
  final eventoDao = EventoDao(db);

    bool podeEnviarPeso = true;

  Timer.periodic(Duration(seconds: 10), (timer) async {
    final peso = await leitor.lerPeso();
    String situacao;
      if (peso != null) {
        if (peso > 5) {
          if (podeEnviarPeso) {
            final sucesso = await firebase.enviarPeso(peso);
            final leitura = LeituraPeso(
              idBalanca: 1,
              peso: peso,
            );
            await leituraPesoDao.inserirLeitura(leitura);
            situacao = sucesso ? 'ativo' : 'inativo';
            await eventoDao.inserirEvento(Evento(
              idBalanca: 1,
              situacao: situacao,
              registradoEm: DateTime.now(),
            ));
            if (sucesso) {
              print('Peso enviado para o Firebase e salvo no MySQL!');
            } else {
              print('Falha ao enviar peso para o Firebase, mas salvo no MySQL.');
            }
            podeEnviarPeso = false;
          } else {
            print('Peso já foi enviado.');
          }
        } else {
          podeEnviarPeso = true;
          print('Peso pronto para novo envio.');
        }
      } else {
        print('Não foi possível ler o peso.');
        await eventoDao.inserirEvento(Evento(
          idBalanca: 1,
          situacao: 'inativo',
          registradoEm: DateTime.now(),
        ));
      }
  });
}