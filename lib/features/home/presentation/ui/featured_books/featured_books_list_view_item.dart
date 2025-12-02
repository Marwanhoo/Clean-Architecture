import 'package:clean_architecture/features/home/domain/entity/book_entity.dart';
import 'package:flutter/material.dart';

// class FeaturedBooksListViewItem extends StatelessWidget {
//   const FeaturedBooksListViewItem({super.key, required this.bookEntity});
//   final BookEntity bookEntity;
//
//   @override
//   Widget build(BuildContext context) {
//     return AspectRatio(
//       aspectRatio: 2.5 / 4,
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(10),
//           color: Colors.white,
//           image: DecorationImage(
//             image: NetworkImage("${bookEntity.thumbnail}"),
//            onError: (exception, stackTrace){
//
//            },
//             //fit: BoxFit.cover,
//             fit: BoxFit.fill,
//           ),
//         ),
//       ),
//     );
//   }
// }


class FeaturedBooksListViewItem extends StatelessWidget {
  const FeaturedBooksListViewItem({super.key, required this.bookEntity});
  final BookEntity bookEntity;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.5 / 4,
      child: ClipRRect(
        // 1. We use ClipRRect to apply the border radius
        borderRadius: BorderRadius.circular(16),
        child: Image.network(
          bookEntity.thumbnail ?? "", // Handle null safety
          fit: BoxFit.fill,

          // 2. This builder runs if the image fails to load
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[200], // Placeholder background
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.broken_image, size: 30, color: Colors.grey),
                  SizedBox(height: 4),
                  Text("No Image", style: TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
            );
          },

          // 3. Optional: Show a loader while waiting
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}


// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:clean_architecture/features/home/domain/entity/book_entity.dart';
// import 'package:flutter/material.dart';
//
// class FeaturedBooksListViewItem extends StatelessWidget {
//   const FeaturedBooksListViewItem({super.key, required this.bookEntity});
//   final BookEntity bookEntity;
//
//   @override
//   Widget build(BuildContext context) {
//     return AspectRatio(
//       aspectRatio: 2.5 / 4,
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(16),
//         child: CachedNetworkImage(
//           imageUrl: bookEntity.thumbnail ?? "",
//           fit: BoxFit.fill,
//
//           // Widget displayed while loading
//           placeholder: (context, url) => const Center(
//             child: CircularProgressIndicator(),
//           ),
//
//           // Widget displayed on error
//           errorWidget: (context, url, error) => Container(
//             color: Colors.grey[200],
//             child: const Icon(Icons.error_outline, size: 30),
//           ),
//         ),
//       ),
//     );
//   }
// }