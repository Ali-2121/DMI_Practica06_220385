import 'package:cinemapedia_220385/config/helpers/human_formamats.dart';
import 'package:cinemapedia_220385/domain/entities/movie.dart';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:go_router/go_router.dart';

class MovieHorizontalListview extends StatefulWidget {
  final List<Movie> movies;
  final String? title;
  final String? subTitle;
  final VoidCallback? loadNextPage;

  const MovieHorizontalListview({
    super.key,
    required this.movies,
    this.title,
    this.subTitle,
    this.loadNextPage,
  });

  @override
  State<MovieHorizontalListview> createState() =>
      _MovieHorizontalListviewState();
}

class _MovieHorizontalListviewState extends State<MovieHorizontalListview> {
  // 1. Declarar scrollController como una propiedad de la clase.
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // 2. Colocar la lógica de escucha dentro de initState.
    scrollController.addListener(() {
      if (widget.loadNextPage == null) return;
      // Usamos el check de nullidad solo una vez, ya que hicimos 'return' antes
      if (scrollController.position.pixels + 200 >=
          scrollController.position.maxScrollExtent) {
        print('Cargando las películas siguientes');
        widget.loadNextPage!();
      }
    });
  }

  @override
  void dispose() {
    // 3. Disponer el controlador en dispose.
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 4. Este es el ÚNICO método build. Contiene el return.
    return SizedBox(
      height: 360,
      child: Column(
        children: [
          if (widget.title != null || widget.subTitle != null)
            _CurrDate(place: widget.title, formateDate: widget.subTitle),

          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: widget.movies.length,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return _Slide(movie: widget.movies[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final Movie movie;
  const _Slide({required this.movie});

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      width: 150,
      child: Column(
        mainAxisSize: MainAxisSize.min, // 🔹 Evita overflow vertical
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              width: 150,
              height: 220, // 🔹 Altura fija para evitar overflow
              child: Image.network(
                movie.posterPath,
                fit: BoxFit.cover, // 🔹 Asegura que la imagen se recorte bien
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress != null) {
                    return const Center(
                      child: SizedBox(
                        width: 25,
                        height: 25,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    );
                  }
                  return GestureDetector(
                    onTap: () => context.push('/movie/${movie.id}'),
                    child: FadeIn(child: child),
                  );
                },
                errorBuilder: (context, error, stackTrace) => const Center(
                  child: Icon(Icons.broken_image, size: 40, color: Colors.grey),
                ),
              ),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            movie.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textStyles.titleSmall,
          ),

          Row(
            children: [
              Icon(
                Icons.star_half_outlined,
                color: Colors.amberAccent.shade700,
                size: 18,
              ),
              const SizedBox(width: 3),
              Text(
                '${movie.voteAverage}',
                style: textStyles.bodyMedium?.copyWith(
                  color: Colors.yellow.shade800,
                ),
              ),
              Spacer(),
              Flexible(
                child: Text(
                  HumanFormats.humanReadbleNumber(movie.popularity),
                  overflow: TextOverflow.ellipsis,
                  style: textStyles.bodySmall?.copyWith(
                    color: Colors.blueGrey.shade800,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CurrDate extends StatelessWidget {
  final String? place;
  final String? formateDate;

  const _CurrDate({this.place, this.formateDate});

  @override
  Widget build(BuildContext context) {
    final placeStyle = Theme.of(context).textTheme.titleMedium;

    return Container(
      padding: const EdgeInsets.only(top: 10),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          if (place != null) Text(place!, style: placeStyle),
          Spacer(),
          if (formateDate != null)
            FilledButton.tonal(onPressed: () {}, child: Text(formateDate!)),
        ],
      ),
    );
  }
}
