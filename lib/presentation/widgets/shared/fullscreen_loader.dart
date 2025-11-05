import 'package:flutter/material.dart';

class FullscreenLoader extends StatelessWidget {
  const FullscreenLoader({super.key});

  Stream<String> getLoadingMessages() {
    final messages = <String>[
      'Estableciendo elementos de comunicación',
      'Conectando al API TheMovieDB',
      'Obteniendo las películas que actualmente se proyectan',
      'Obteniendo los próximos estrenos',
      'Obteniendo las películas mejor valoradas',
      'Obteniendo las mejores películas mexicanas',
      'Todo listo...comencemos',
    ];

    return Stream.periodic(const Duration(milliseconds: 100), (step) {
      return messages[step];
    }).take(messages.length);
  }

 @override
Widget build(BuildContext context) {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Bienvenido/a a Cinemapedia - 220385'),
        const SizedBox(height: 10),
        const CircularProgressIndicator(strokeWidth: 2),
        const SizedBox(height: 10),
        StreamBuilder<String>(
          stream: getLoadingMessages(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Text('Cargando...');
            }
            return Text(snapshot.data!);
          },
        ),
      ],
    ),
  );
}

}
