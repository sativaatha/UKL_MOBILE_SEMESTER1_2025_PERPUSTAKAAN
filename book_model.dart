class BookModel {
  int id;
  String title;
  String overview;
  String publisher;
  String status; // Available atau Unavailable
  double voteAverage;
  String posterPath; // Path ke file gambar di assets

  BookModel({
    required this.id,
    required this.title,
    required this.overview,
    required this.publisher,
    required this.status,
    required this.voteAverage,
    required this.posterPath,
  });
}