import 'package:esp32_realtime/usuario_dao.dart';
import 'package:esp32_realtime/menu.dart';
import 'package:esp32_realtime/database_config.dart';
import 'package:esp32_realtime/database_connection.dart';

void main() async {
  final config = DatabaseConfig(
    host: 'localhost', 
    port: 3306, 
    user: 'root', 
    password: 'Gabriel123.', 
    dbName: 'iot_balanca',
    );
  
  final db = DatabaseConnection(config);

 bool conectado = await db.connect();
   if(conectado){
      final usuarioDao = UsuarioDao(db);
      final menu = Menu(usuarioDao);
      menu.exibir();
   }else{
     print('Não foi possivel iniciar o sistema por erro de conexão');
  } 
}