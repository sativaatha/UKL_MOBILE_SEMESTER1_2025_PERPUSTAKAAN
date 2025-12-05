// PASTIKAN SEMUA JALUR IMPORT RELATIF:
import 'package:flutter/material.dart';
import '../models/book_model.dart';
import '../models/review_model.dart';
import '../services/book_service.dart';
import '../widgets/rating_bar.dart';

class BookDetailScreen extends StatefulWidget {
  final int bookId;

  const BookDetailScreen({super.key, required this.bookId});

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  final BookService _bookService = BookService();
  
  late BookModel? _book;
  late List<ReviewModel> _reviews;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    setState(() {
      _book = _bookService.getBookById(widget.bookId);
      _reviews = _bookService.getReviewsByBookId(widget.bookId);
    });
  }

  // Menampilkan Modal/Dialog untuk Memberikan Ulasan
  void _showReviewModal() {
    double tempRating = 0.0;
    String reviewText = '';
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Berikan Ulasan & Rating'),
          content: SingleChildScrollView(
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Bintang Anda:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Center(
                    child: BookRatingBar(
                      initialRating: 0.0,
                      isInteractive: true,
                      onRatingUpdate: (rating) {
                        tempRating = rating; // Simpan rating sementara
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    onChanged: (value) => reviewText = value,
                    decoration: const InputDecoration(
                      labelText: 'Ulasan Anda (Opsional)',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                  ),
                ],
              ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (tempRating == 0.0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Anda harus memberikan rating bintang!')),
                  );
                  return;
                }
                
                final newReview = ReviewModel(
                  id: 0, 
                  bookId: widget.bookId,
                  userId: 999, // User ID dummy untuk demo
                  userName: "Pengguna (Anda)",
                  rating: tempRating,
                  comment: reviewText.isEmpty ? "(Tidak ada komentar)" : reviewText,
                );
                
                _bookService.addReview(newReview);
                _loadData(); 

                Navigator.pop(context); 
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Ulasan berhasil disimpan!')),
                );
              },
              child: const Text('Kirim Ulasan'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_book == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Detail Konten")),
        body: const Center(child: Text("Buku tidak ditemukan.")),
      );
    }
    
    // Menggunakan ! (null assertion) karena kita sudah cek di atas
    final book = _book!; 

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Konten"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- BAGIAN DETAIL ATAS (JUDUL, RATING, GAMBAR) ---
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(
                    book.posterPath,
                    width: 100,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.title,
                        style: Theme.of(context).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        book.publisher,
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Colors.grey[700]),
                      ),
                      const SizedBox(height: 8),
                      // Rating Bar
                      Row(
                        children: [
                          BookRatingBar(initialRating: book.voteAverage),
                          const SizedBox(width: 8),
                          Text('(${book.voteAverage})'),
                          
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Tombol "Berikan Ulasan"
                      ElevatedButton(
                        onPressed: _showReviewModal, 
                        child: const Text('Berikan Ulasan'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // --- BAGIAN SINOPSIS BUKU ---
            Text('Sinopsis Buku', style: Theme.of(context).textTheme.titleLarge),
            const Divider(),
            Text(book.overview, textAlign: TextAlign.justify),
            const SizedBox(height: 16),

            // --- BAGIAN STATUS KETERSEDIAAN ---
            Text('Status', style: Theme.of(context).textTheme.titleLarge),
            const Divider(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: book.status == 'Available' ? Colors.green[100] : Colors.red[100],
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                book.status,
                style: TextStyle(
                  color: book.status == 'Available' ? Colors.green[800] : Colors.red[800],
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // --- BAGIAN ULASAN PENGGUNA ---
            Text('Ulasan Pengguna (${_reviews.length})', style: Theme.of(context).textTheme.titleLarge),
            const Divider(),
            if (_reviews.isEmpty)
              const Text('Belum ada ulasan untuk buku ini.')
            else
              ..._reviews.map((review) => Padding(
                padding: const EdgeInsets.only(bottom: 15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(review.userName, style: const TextStyle(fontWeight: FontWeight.bold)),
                        BookRatingBar(initialRating: review.rating),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(review.comment),
                  ],
                ),
              )).toList(),
          ],
        ),
      ),
    );
  }
}