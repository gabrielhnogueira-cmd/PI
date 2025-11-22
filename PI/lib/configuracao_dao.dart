import 'configuracao.dart';
import 'database_connection.dart';

class ConfiguracaoDao {
  final DatabaseConnection db;

  ConfiguracaoDao(this.db);

  Future<void> inserirConfiguracao(Configuracao config) async {
    try {
      final conn = db.connection;
      if (conn != null) {
        await conn.query(
          'INSERT INTO configuracao (id_balanca, fator_calibracao, offset, unidade) VALUES (?, ?, ?, ?)',
          [config.idBalanca, config.fatorCalibracao, config.offset, config.unidade],
        );
        print('Configuração inserida com sucesso');
      } else {
        print('Conexão com o banco não está ativa!');
      }
    } catch (e) {
      print('Erro ao inserir configuração: $e');
    }
  }

  Future<void> listarConfiguracoes() async {
    try {
      final conn = db.connection;
      if (conn == null) {
        print('Conexão com banco de dados não está ativa');
        return;
      }
      var result = await conn.query(
        'SELECT id_config, id_balanca, fator_calibracao, offset, unidade FROM configuracao',
      );
      print('\nLista de Configurações');
      for (var row in result) {
        print(
          'ID: ${row[0]}, BALANÇA: ${row[1]}, FATOR: ${row[2]}, OFFSET: ${row[3]}, UNIDADE: ${row[4]}',
        );
      }
    } catch (e) {
      print('Erro ao listar configurações: $e');
    }
  }
}
