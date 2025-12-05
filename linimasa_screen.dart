import 'package:flutter/material.dart';
import '../services/book_service.dart';
import '../models/book_model.dart';
import '../widgets/rating_bar.dart';
import 'add_update_book_screen.dart';
import 'book_detail_screen.dart';

class LinimasaScreen extends StatefulWidget {
  const LinimasaScreen({super.key});

  @override
  State<LinimasaScreen> createState() => _LinimasaScreenState();
}

class _LinimasaScreenState extends State<LinimasaScreen> {
  final BookService _bookService = BookService();
  List<BookModel> _books = [];

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }

  // Muat ulang daftar buku
  void _loadBooks() {
    setState(() {
      _books = _bookService.getBooks();
    });
  }

  // Konfirmasi dan Hapus Buku
  void _deleteBook(int id, String title) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Apakah Anda yakin ingin menghapus buku "$title"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              _bookService.deleteBook(id);
              _loadBooks(); // Muat ulang list setelah menghapus
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Buku "$title" berhasil dihapus.')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Linimasa'),
        actions: [
          // Tombol Tambah Buku
          IconButton(
            icon: const Icon(Icons.add_box),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddUpdateBookScreen(),
                ),
              );
              _loadBooks(); // Muat ulang list setelah kembali dari Add
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _books.length,
        itemBuilder: (context, index) {
          final book = _books[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            child: InkWell(
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BookDetailScreen(bookId: book.id),
                  ),
                );
                _loadBooks(); // Muat ulang jika rating berubah
              },
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Gambar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4.0),
                      child: Image.asset(
                        book.posterPath,
                        width: 80,
                        height: 120,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 15),
                    
                    // Detail & Rating
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            book.title,
                            style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(book.publisher, style: const TextStyle(color: Colors.grey)),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              BookRatingBar(initialRating: book.voteAverage),
                              const SizedBox(width: 5),
                              Text('(${book.voteAverage})'),
                            ],
                          ),
                          const SizedBox(height: 10),
                          
                          // Tombol Aksi (Edit & Hapus)
                          Row(
                            children: [
                              ElevatedButton.icon(
                                onPressed: () async {
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => AddUpdateBookScreen(book: book),
                                    ),
                                  );
                                  _loadBooks(); // Muat ulang list setelah update
                                },
                                icon: const Icon(Icons.edit, size: 18),
                                label: const Text('Edit'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                ),
                              ),
                              const SizedBox(width: 10),
                              ElevatedButton.icon(
                                onPressed: () => _deleteBook(book.id, book.title),
                                icon: const Icon(Icons.delete, size: 18),
                                label: const Text('Hapus'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}