import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'book_entity.g.dart';

@HiveType(typeId: 0)
class BookEntity extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String? title;

  @HiveField(2)
  final String? subtitle;

  @HiveField(3)
  final List<String>? authors;

  @HiveField(4)
  final String? publishedDate;

  @HiveField(5)
  final int? pageCount;

  @HiveField(6)
  final String? thumbnail;

  @HiveField(7)
  final String? language;

  @HiveField(8)
  final String? previewLink;

  @HiveField(9)
  final String? infoLink;

  @HiveField(10)
  final String? description;

  @HiveField(11)
  final List<String>? categories;

  const BookEntity({
    required this.id,
    this.title,
    this.subtitle,
    this.authors,
    this.publishedDate,
    this.pageCount,
    this.thumbnail,
    this.language,
    this.previewLink,
    this.infoLink,
    this.description,
    this.categories,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    subtitle,
    authors,
    publishedDate,
    pageCount,
    thumbnail,
    language,
    previewLink,
    infoLink,
    description,
    categories,
  ];
}
