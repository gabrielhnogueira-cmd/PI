import 'balanca.dart';
import 'database_connection.dart';

class BalancaDao {
  final DatabaseConnection db;

  BalancaDao(this.db);

  Future<void> inserirBalanca(Balanca balanca) async {
    try {
      final conn = db.connection;
      if (conn != null) {
        await conn.query(
          'INSERT INTO balanca (id_usuario, identificacao, localizacao) VALUES (?, ?, ?)',
          [balanca.idUsuario, balanca.identificacao, balanca.localizacao],
        );
        print('Balança inserida com sucesso');
      } else {
        print('Conexão com o banco não está ativa!');
      }
    } catch (e) {
      print('Erro ao inserir balança: $e');
    }
  }

  Future<void> listarBalancas() async {
    try {
      final conn = db.connection;
      if (conn == null) {
        print('Conexão com banco de dados não está ativa');
        return;
      }
      var result = await conn.query(
        'SELECT id_balanca, id_usuario, identificacao, localizacao FROM balanca',
      );
      print('\nLista de Balancas');
      for (var row in result) {
        print(
          'ID: ${row[0]}, USUÁRIO: ${row[1]}, IDENTIFICAÇÃO: ${row[2]}, LOCALIZAÇÃO: ${row[3]}',
        );
      }
    } catch (e) {
      print('Erro ao listar balanças: $e');
    }
  }
}
