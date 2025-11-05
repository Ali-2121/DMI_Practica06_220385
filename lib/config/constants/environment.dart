import 'package:flutter_dotenv/flutter_dotenv.dart';
// Esto importa la librería flutter_dotenv, la cual sirve para cargar variables de entorno desde un archivo llamado .env.
// Estas variables suelen ser claves secretas, tokens o URLs que no deben escribirse directamente en el código (por seguridad).


// Para entonces tener una clase llamada Environment, que se usará para centralizar el acceso a variables del entorno (en este caso, la clave de la API).
class Environment {

  static String theMovieDbKey = dotenv.env['THE_MOVIEDB_KEY'] ?? 'No hay api key';
  /*
  Se define una variable estática para leer la variable del .envm en caso de no existir se establece el string 
  diciendo que no hay api key

  Que la variable sea estática define que se puede acceder a la variable sin crear una instancia de la clase.
   */

}