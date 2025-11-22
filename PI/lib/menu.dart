import 'dart:io';
import 'usuario.dart';
import 'usuario_dao.dart';

class Menu {
  final UsuarioDao usuarioDao;

  Menu(this.usuarioDao);

  void exibir() async{
    while(true){
      print('\n Menu');
      print('1 - Inserir novo Usuário');
      print('2 - Listar Usuários');
      stdout.write('Escolha uma opção: ');
      String? opcao = stdin.readLineSync();

      if(opcao == '1'){
        stdout.write('Nome: ');
        String? nome = stdin.readLineSync();

        stdout.write('E-mail:');
        String? email = stdin.readLineSync();

        stdout.write('Senha: ');
        String senha = stdin.readLineSync() ?? '';

        Usuario usuario = Usuario(nome: nome!, email: email!, senha: senha);
        await usuarioDao.inserirUsuario(usuario);
      } else if (opcao == '2'){
        await usuarioDao.listarUsuarios();
      }else{
        print('Opção inválida. Tente novamente.');
      }


    }
  }

}