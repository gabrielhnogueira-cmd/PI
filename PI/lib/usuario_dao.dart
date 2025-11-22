import 'usuario.dart';
import 'database_connection.dart';

class UsuarioDao {
  final DatabaseConnection db;

  UsuarioDao(this.db);

  Future<void> inserirUsuario(Usuario usuario) async {
    try {
      final conn = db.connection;

      if (conn != null) {
        await conn.query(
          'INSERT INTO usuario (nome, email, senha) VALUES (?,?,?)',
          [usuario.nome, usuario.email, usuario.senha],
        );
        print('Usuário inserido com sucesso');
      } else {
        print('Conexão com o banco não esta ativa!');
      }
    } catch (e) {
      print('Erro ao inserir o usuário: $e');
    }
  }

  Future<void> listarUsuarios() async {
    try {
      final conn = db.connection;
      if (conn == null) {
        print('Conexão com banco de dados não esta ativa');
        return;
      }
      var result = await conn.query(
        'SELECT id, nome, email, senha FROM usuario',
      );
      print('\n Lista de Usuarios');
      for (var row in result) {
        print(
          'ID: ${row[0]}, NOME: ${row[1]}, E-MAIL: ${row[2]}, SENHA: ${row[3]}',
        );
      }
      if (result.isEmpty) {
        print('Nenhum Usuario encontrado');
      }
    } catch (e) {
      print('Erro ao listar usuários: $e');
    }
  }
}
