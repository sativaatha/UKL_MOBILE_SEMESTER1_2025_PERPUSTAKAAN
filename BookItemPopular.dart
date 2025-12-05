import 'package:flutter/material.dart';
import '../models/book_model.dart';

class BookItemPopular extends StatelessWidget {
  final BookModel book;
  final VoidCallback onTap;

  const BookItemPopular({
    super.key,
    required this.book,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 130,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster Buku
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                book.posterPath,
                width: 130,
                height: 160,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 6),

            // Judul Buku
            Text(
              book.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 4),

            // Rating
            Row(
              children: [
                const Icon(Icons.star, size: 16, color: Colors.amber),
                const SizedBox(width: 4),
                Text(
                  book.voteAverage.toString(),
                  style: const TextStyle(fontSize: 13),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
