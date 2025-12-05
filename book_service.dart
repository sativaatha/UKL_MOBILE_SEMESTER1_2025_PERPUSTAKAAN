import '../models/book_model.dart';
import '../models/review_model.dart';

class BookService {
  // --- DATA DUMMY (Database Simulasi) ---
  
  // Array List untuk Data Buku
  static List<BookModel> bookList = [
    BookModel(
      id: 1,
      title: "Kebijakan Pendidikan",
      overview: "Konsep, model, dan isu strategis di Indonesia. Buku ini membahas konsep dasar, model implementasi, dan isu-isu strategis dalam kebijakan pendidikan di Indonesia, sangat relevan untuk studi lanjutan.",
      publisher: "Dr. Rahmat Fadhli, Ed.M.",
      status: "Available",
      voteAverage: 4.0,
      posterPath: "assets/Buku Misteri alam bawah laut.jpeg", // Pastikan path ini benar
    ),
    BookModel(
      id: 2,
      title: "Pararaton",
      overview: "Kisah Ken Arok dalam pusaran konstelasi konflik Panjalu-Jenggala, menceritakan strategi rumit, massif dan jitu Ken Arok mencapai kekuasaan. Sebuah karya sejarah epik.",
      publisher: "Otto Sukatno",
      status: "Available",
      voteAverage: 5.0,
      posterPath: "assets/Buku misteri berlian biru.jpeg",
    ),
    BookModel(
      id: 3,
      title: "Resep Nenek",
      overview: "Kumpulan resep masakan tradisional yang lezat dan mudah dibuat. Cocok untuk pemula yang ingin belajar warisan kuliner Nusantara.",
      publisher: "Nenek Moe",
      status: "Unavailable",
      voteAverage: 4.5,
      posterPath: "assets/Buku resep nenek.jpeg",
    ),
    BookModel(
      id: 4,
      title: "Sang Penari Malam",
      overview: "Kisah mistis dan romantis seorang penari di desa terpencil. Membawa pembaca ke dunia fantasi dan budaya lokal yang kental.",
      publisher: "Elex Media",
      status: "Available",
      voteAverage: 4.2,
      posterPath: "assets/Buku Sang penari malam.jpeg",
    ),
    BookModel(
      id: 5,
      title: "Sang Penari Malam",
      overview: "Kisah mistis dan romantis seorang penari di desa terpencil. Membawa pembaca ke dunia fantasi dan budaya lokal yang kental.",
      publisher: "Elex Media",
      status: "Available",
      voteAverage: 4.2,
      posterPath: "assets/Buku Sang penari malam.jpeg",
    ),
    BookModel(
      id: 6,
      title: "Sang Penari Malam",
      overview: "Kisah mistis dan romantis seorang penari di desa terpencil. Membawa pembaca ke dunia fantasi dan budaya lokal yang kental.",
      publisher: "Elex Media",
      status: "Available",
      voteAverage: 4.2,
      posterPath: "assets/Buku Sang penari malam.jpeg",
    ),
  ];

  // Array List untuk Data Ulasan
  static List<ReviewModel> reviewList = [
    ReviewModel(
      id: 1,
      bookId: 1,
      userId: 101,
      userName: "Budi Santoso",
      rating: 4.0,
      comment: "Isinya sangat mendalam dan relevan.",
    ),
    ReviewModel(
      id: 2,
      bookId: 1,
      userId: 102,
      userName: "Siti Rahma",
      rating: 4.5,
      comment: "Penjelasan yang runtut dan mudah dipahami.",
    ),
    ReviewModel(
      id: 3,
      bookId: 2,
      userId: 103,
      userName: "Ahmad",
      rating: 5.0,
      comment: "Kisah sejarah yang dikemas dengan alur yang menarik!",
    ),
  ];

  // --- FUNGSI READ (Ambil Data) ---
  List<BookModel> getBooks() => bookList;

  BookModel? getBookById(int id) {
    try {
      return bookList.firstWhere((book) => book.id == id);
    } catch (e) {
      return null;
    }
  }

  List<ReviewModel> getReviewsByBookId(int bookId) {
    return reviewList.where((review) => review.bookId == bookId).toList();
  }

  // --- FUNGSI CREATE (Tambah Data) ---
  void addBook(BookModel newBook) {
    int newId = bookList.isNotEmpty ? bookList.last.id + 1 : 1;
    newBook.id = newId;
    bookList.add(newBook);
  }

  void addReview(ReviewModel newReview) {
    int newId = reviewList.isNotEmpty ? reviewList.last.id + 1 : 1;
    final finalReview = ReviewModel(
      id: newId, 
      bookId: newReview.bookId, 
      userId: newReview.userId, 
      userName: newReview.userName, 
      rating: newReview.rating, 
      comment: newReview.comment
    );
    reviewList.add(finalReview);
    _recalculateAverageRating(newReview.bookId);
  }

  // --- FUNGSI UPDATE (Ubah Data) ---
  bool updateBook(BookModel updatedBook) {
    int index = bookList.indexWhere((book) => book.id == updatedBook.id);
    if (index != -1) {
      final oldVoteAverage = bookList[index].voteAverage;
      
      bookList[index] = updatedBook;
      bookList[index].voteAverage = oldVoteAverage; 
      return true;
    }
    return false;
  }

  // --- FUNGSI DELETE (Hapus Data) ---
  bool deleteBook(int id) {
    int initialLength = bookList.length;
    bookList.removeWhere((book) => book.id == id);
    reviewList.removeWhere((review) => review.bookId == id); // Hapus ulasan terkait
    return bookList.length < initialLength;
  }
  
  // --- FUNGSI UTILITY INTERNAL ---
  void _recalculateAverageRating(int bookId) {
    final bookReviews = getReviewsByBookId(bookId);
    if (bookReviews.isEmpty) return;

    final totalRating = bookReviews.fold(0.0, (sum, item) => sum + item.rating);
    final averageRating = totalRating / bookReviews.length;

    int index = bookList.indexWhere((book) => book.id == bookId);
    if (index != -1) {
      bookList[index].voteAverage = double.parse(averageRating.toStringAsFixed(1)); 
    }
  }
}