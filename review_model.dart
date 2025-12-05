class ReviewModel {
  final int id;
  final int bookId; 
  final int userId; 
  final String userName; 
  final double rating; 
  final String comment; 

  ReviewModel({
    required this.id,
    required this.bookId,
    required this.userId,
    required this.userName,
    required this.rating,
    required this.comment,
  });
}