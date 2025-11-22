import 'leitura_peso.dart';
import 'database_connection.dart';

class LeituraPesoDao {
  final DatabaseConnection db;

  LeituraPesoDao(this.db);

  Future<void> inserirLeitura(LeituraPeso leitura) async {
    try {
      final conn = db.connection;
      if (conn != null) {
        await conn.query(
          'INSERT INTO leiturapeso (id_balanca, peso) VALUES (?, ?)',
          [leitura.idBalanca, leitura.peso],
        );
        print('Leitura inserida com sucesso');
      } else {
        print('Conexão com o banco não está ativa!');
      }
    } catch (e) {
      print('Erro ao inserir leitura: $e');
    }
  }

  Future<void> listarLeituras() async {
    try {
      final conn = db.connection;
      if (conn == null) {
        print('Conexão com banco de dados não está ativa');
        return;
      }
      var result = await conn.query(
        'SELECT id_leitura, id_balanca, peso, registrado_em FROM leiturapeso',
      );
      print('\nLista de Leituras de Peso');
      for (var row in result) {
        print(
          'ID: ${row[0]}, BALANÇA: ${row[1]}, PESO: ${row[2]}, DATA: ${row[3]}',
        );
      }
      if (result.isEmpty) {
        print('Nenhuma leitura encontrada');
      }
    } catch (e) {
      print('Erro ao listar leituras: $e');
    }
  }
}
