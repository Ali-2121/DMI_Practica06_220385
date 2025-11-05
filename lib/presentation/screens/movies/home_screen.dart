import 'package:cinemapedia_220385/presentation/providers/providers.dart';
import 'package:cinemapedia_220385/presentation/widgets/widgets.dart';
// Se importa el archivo con los providers
import 'package:flutter/material.dart';
// Importación de widgets y utilidades de Flutter, directo de flutter
import 'package:flutter_riverpod/flutter_riverpod.dart';
// Importación de la librería Riverpod para manejo de estado

//Declara un StatelessWidget llamado HomeScreen. Es la pantalla principal que se mostrará en la navegación.
class HomeScreen extends StatelessWidget {
  // Una constante estática con el identificador name. Se usa para la navegación en rutas
  static const name = 'home-screen';

  // Constructor. super.key pasa la Key al StatelessWidget.
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: _HomeView(),
      bottomNavigationBar: CustomBottomNavigationBar(),
    );
  }
}

// Creación del HomeView que extiende de ConsumerStatefulWidget, que es la versión de StatefulWidget integrada con Riverpod: el State resultante tendrá acceso a ref (para leer/watch providers).
class _HomeView extends ConsumerStatefulWidget {
  const _HomeView();

  @override
  _HomeViewState createState() => _HomeViewState();
  // createState() crea la instancia del estado _HomeViewState.
}

// Creación de la clase de estado _HomeViewState
class _HomeViewState extends ConsumerState<_HomeView> {
  @override
  // initState() se ejecuta una vez cuando el estado se crea
  void initState() {
    super.initState();

    ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();
    ref.read(popularMoviesProvider.notifier).loadNextPage();
    ref.read(upcomingMoviesProvider.notifier).loadNextPage();
    ref.read(topratedMoviesProvider.notifier).loadNextPage();
    ref.read(mexicanMoviesProvider.notifier).loadNextPage();

    //Esto ama a un método del notifier que —por convención— pide al API/servicio la siguiente página de películas "now playing" y actualiza el estado interno del provider con los resultados.
    // ESto inicia la carga de (al menos) la primera página de películas "Now Playing".
  }

  @override
  // build se ejecuta cada vez que Flutter necesita (re)dibujar este widget.
  // Cualquier cambio en el provider (por ejemplo, nuevas películas cargadas) disparará un rebuild.
  Widget build(BuildContext context) {
    final initialLoading = ref.watch(initialLoadingProvider);
    if (initialLoading) return FullscreenLoader();
    final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider);
    final slideShowMovies = ref.watch(moviesSlideshowProvider);
    final popular = ref.watch(popularMoviesProvider);
    final topRated = ref.watch(topratedMoviesProvider);
    final upComingMovies = ref.watch(upcomingMoviesProvider);
    final mexicanMovies = ref.watch(mexicanMoviesProvider);

    // se subscribe al provider: cuando su estado cambia, este build se volverá a ejecutar automáticamente

    // Se devuelve un ListView.builder que crea una lista

    return CustomScrollView(
      slivers: [
        const SliverAppBar(
          floating: true,
          flexibleSpace: FlexibleSpaceBar(title: CustomAppBar()),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              return Column(
                children: [
                  MoviesSlideShow(movies: slideShowMovies),

                  MovieHorizontalListview(
                    movies: nowPlayingMovies,
                    title: 'En cines',
                    subTitle: 'Martes 28 de octubre',
                    loadNextPage: () => ref
                        .read(nowPlayingMoviesProvider.notifier)
                        .loadNextPage(),
                  ),

                  MovieHorizontalListview(
                    movies: upComingMovies,
                    title: 'Próximamente en cines',
                    subTitle: 'Este mes',
                    loadNextPage: () => ref
                        .read(upcomingMoviesProvider.notifier)
                        .loadNextPage(),
                  ),

                  MovieHorizontalListview(
                    movies: popular,
                    title: 'Populares',
                    subTitle: 'Este mes',
                    loadNextPage: () =>
                        ref.read(popularMoviesProvider.notifier).loadNextPage(),
                  ),

                  MovieHorizontalListview(
                    movies: topRated,
                    title: 'Mejor valoradas',
                    subTitle: 'Este mes',
                    loadNextPage: () => ref
                        .read(topratedMoviesProvider.notifier)
                        .loadNextPage(),
                  ),

                  MovieHorizontalListview(
                    movies: mexicanMovies,
                    title: 'Cine mexicano',
                    subTitle: 'Este mes',
                    loadNextPage: () =>
                        ref.read(mexicanMoviesProvider.notifier).loadNextPage(),
                  ),

                  const SizedBox(height: 20),
                ],
              );
            },
            childCount: 1, // Solo queremos 1 columna grande
          ),
        ),
      ],
    );
  }
}

// Al abrir la pantalla se solicita la carga de películas y, cuando las trae el provider, la UI muestra la lista actualizada.
