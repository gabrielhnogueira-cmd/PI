import 'evento.dart';
import 'database_connection.dart';

class EventoDao {
  final DatabaseConnection db;

  EventoDao(this.db);

  Future<void> inserirEvento(Evento evento) async {
    try {
      final conn = db.connection;
      if (conn != null) {
        await conn.query(
          'INSERT INTO evento (id_balanca, situacao, registrado_em) VALUES (?, ?, ?)',
          [evento.idBalanca, evento.situacao, evento.registradoEm?.toIso8601String()],
        );
        print('Evento inserido com sucesso');
      } else {
        print('Conexão com o banco não está ativa!');
      }
    } catch (e) {
      print('Erro ao inserir evento: $e');
    }
  }

  Future<void> listarEventos() async {
    try {
      final conn = db.connection;
      if (conn == null) {
        print('Conexão com banco de dados não está ativa');
        return;
      }
      var result = await conn.query(
        'SELECT id_evento, id_balanca, tipo, registrado_em FROM evento',
      );
      print('\nLista de Eventos');
      for (var row in result) {
        print(
          'ID: ${row[0]}, BALANÇA: ${row[1]}, TIPO: ${row[2]}, DATA: ${row[3]}',
        );
      }
    } catch (e) {
      print('Erro ao listar eventos: $e');
    }
  }
}
