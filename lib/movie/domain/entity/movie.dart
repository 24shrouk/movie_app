class Movie {
  final String backdropPath;
  final String title;
  final String overview;
  final int id;
  final List<int> genreIds;
  final double voteAverage;

  Movie({
    required this.backdropPath,
    required this.title,
    required this.overview,
    required this.id,
    required this.genreIds,
    required this.voteAverage,
  });
}
