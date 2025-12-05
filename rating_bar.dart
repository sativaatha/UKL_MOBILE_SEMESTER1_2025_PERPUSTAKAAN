import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class BookRatingBar extends StatelessWidget {
  final double initialRating;
  final bool isInteractive;
  final void Function(double)? onRatingUpdate;

  const BookRatingBar({
    super.key,
    required this.initialRating,
    this.isInteractive = false,
    this.onRatingUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return RatingBar.builder(
      initialRating: initialRating,
      minRating: 1,
      direction: Axis.horizontal,
      allowHalfRating: true,
      itemCount: 5,
      itemSize: 20.0,
      itemPadding: const EdgeInsets.symmetric(horizontal: 1.0),
      itemBuilder: (context, _) => const Icon(
        Icons.star,
        color: Colors.amber,
      ),
      onRatingUpdate: (rating) {
        if (isInteractive && onRatingUpdate != null) {
          onRatingUpdate!(rating);
        }
      },
      ignoreGestures: !isInteractive, 
      updateOnDrag: isInteractive,
    );
  }
}