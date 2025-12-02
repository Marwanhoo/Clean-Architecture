import 'package:clean_architecture/features/home/domain/entity/book_entity.dart';
import 'package:equatable/equatable.dart';

class BookModel extends BookEntity {
  const BookModel({
    required super.id,
    super.title,
    super.subtitle,
    super.authors,
    super.publishedDate,
    super.pageCount,
    super.thumbnail,
    super.language,
    super.previewLink,
    super.infoLink,
    super.description,
    super.categories,
  }) ;

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'],
      title: json['volumeInfo']['title'],
      subtitle: json['volumeInfo']['subtitle'],
      //authors: json['volumeInfo']['authors'],
      authors: (json['volumeInfo']['authors'] as List?)
          ?.map((e) => e.toString())
          .toList(),
      publishedDate: json['volumeInfo']['publishedDate'],
      pageCount: json['volumeInfo']['pageCount'],
      thumbnail: json['volumeInfo']['imageLinks']?['thumbnail'],
      language: json['volumeInfo']['language'],
      previewLink: json['volumeInfo']['previewLink'],
      infoLink: json['volumeInfo']['infoLink'],
      description: json['volumeInfo']['description'],
      categories:
          (json['volumeInfo']?['categories'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }
}
