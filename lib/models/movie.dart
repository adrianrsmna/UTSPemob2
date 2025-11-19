class Movie {
  final String id;
  final String title;
  final String year;
  final String posterUrl;
  final double rating;
  final String category;
  final String director;
  final String duration;
  final String synopsis;
  final List<String> cast;

  Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.posterUrl,
    required this.rating,
    required this.category,
    required this.director,
    required this.duration,
    required this.synopsis,
    required this.cast,
  });
}