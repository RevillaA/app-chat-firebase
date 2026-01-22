import 'package:firebase_database/firebase_database.dart';
import '../../domain/models/mensaje.dart';

class FirebaseService{
  // Instancia al firebase
  final DatabaseReference _ref = FirebaseDatabase.instance.ref('chat/general');

  //metodo para enviar sms
  Future <void> enviarMensaje(Mensaje mensaje) async{
    await _ref.push().set(mensaje.toJson());
  }

  //Metodo para recibir mensajes en tiempo real
  Stream<List<Mensaje>> recibirMensajes(){
    return _ref.onValue.map((event){
      //Obtener los datos
      final data = event.snapshot.value as Map<dynamic, dynamic>?;

      //No hay mensajes
      if(data == null) return[];

      //Convertir JSON en mensaje
      final mensajes = data.values
      .map((e) => Mensaje.fromJson(e))
      .toList();
      mensajes.sort((a,b)=> a.timestamp.compareTo(b.timestamp));
      return mensajes;
    });
  }

  //Leer mensaje
  //DatabaseReference get mensajeRef=> _ref;
}