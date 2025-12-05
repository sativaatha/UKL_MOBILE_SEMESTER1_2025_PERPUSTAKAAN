import 'package:flutter/material.dart';
import '../services/book_service.dart';
import '../models/book_model.dart';
import '../widgets/auto_scroll_carousel.dart';
import '../widgets/book_item.dart';
import 'book_detail_screen.dart'; 
import '../widgets/BookItemPopular.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});

  // Data buku dari service
  final BookService _bookService = BookService();

  // Fungsi untuk membuat list scroll horizontal
  Widget _buildHorizontalList(BuildContext context, String title, List<BookModel> books) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 200, // Tinggi tetap untuk list horizontal
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return Padding(
                padding: const EdgeInsets.only(right: 15.0),
                child: BookItem(
                  book: book,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookDetailScreen(bookId: book.id),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final allBooks = _bookService.getBooks();
    
    // Data untuk carousel (menggunakan 3 buku pertama)
    final carouselImages = allBooks.take(3).map((b) => b.posterPath).toList();

    // Data untuk list scroll horizontal
    final recentlyAccessed = allBooks; // Semua buku untuk contoh "Terakhir Diakses"
    final recommended = allBooks.reversed.toList(); // List terbalik untuk contoh "Rekomendasi"
    final popular = allBooks.where((b) => b.voteAverage >= 4.5).toList(); // Rating tinggi untuk "Popular"

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // Menghilangkan tombol back pada tab utama
        title: const Text('Beranda'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Search Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                ),
                onTap: () {
                  // Tambahkan logic search di sini jika diperlukan
                },
              ),
            ),
            
            // 2. Carousel Slider
            AutoScrollCarousel(imageUrls: carouselImages),
            
            const SizedBox(height: 20),

            // 3. Bagian Terakhir Diakses (Horizontal Scroll)
            _buildHorizontalList(context, 'Terakhir Diakses', recentlyAccessed),
            
            const SizedBox(height: 20),

            // 4. Bagian Rekomendasi (Horizontal Scroll)
            _buildHorizontalList(context, 'Rekomendasi', recommended),

            const SizedBox(height: 20),
            
            // 5. Bagian Popular (Horizontal Scroll)
            // Popular
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
  child: Text(
    "Popular",
    style: Theme.of(context)
        .textTheme
        .titleLarge!
        .copyWith(fontWeight: FontWeight.bold),
  ),
),

SizedBox(
  height: 260,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    itemCount: popular.length,
    itemBuilder: (context, index) {
      final book = popular[index];
      return Padding(
        padding: const EdgeInsets.only(right: 15),
        child: BookItemPopular(
          book: book,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BookDetailScreen(bookId: book.id),
              ),
            );
          },
        ),
      );
    },
  ),
),

            
            const SizedBox(height: 20),
          ],
        ),
        
      ),
    );
  }
}