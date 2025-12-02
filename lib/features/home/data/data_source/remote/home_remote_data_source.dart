import 'package:clean_architecture/core/app_strings.dart';
import 'package:clean_architecture/core/utils/api_services.dart';
import 'package:clean_architecture/core/utils/save_data.dart';
import 'package:clean_architecture/features/home/data/model/book_model.dart';
import 'package:clean_architecture/features/home/domain/entity/book_entity.dart';
import 'package:dio/dio.dart';

abstract class HomeRemoteDataSource {
  Future<List<BookEntity>> fetchFeaturedBooks();
  Future<List<BookEntity>> fetchNewestBooks();
}

class HomeRemoteDataSourceImpl extends HomeRemoteDataSource {
  final ApiServices apiServices;
  HomeRemoteDataSourceImpl({required this.apiServices});
  @override
  Future<List<BookEntity>> fetchFeaturedBooks() async {
    var data = await apiServices.get(
      url:
          "https://www.googleapis.com/books/v1/volumes?q=subject:programming&Filtering=free-ebooks",
    );
    List<BookEntity> books = [];
    for (var item in data['items']) {
      books.add(BookModel.fromJson(item));
    }

    // Save Data Local
    saveData(data: books, nameBox: AppStrings.fetchFeaturedBooks);

    return books;
  }

  @override
  Future<List<BookEntity>> fetchNewestBooks() async {
    var data = await apiServices.get(
      url:
          "https://www.googleapis.com/books/v1/volumes?q=subject:programming&Filtering=free-ebooks&Sorting=newest",
    );
    List<BookEntity> books = [];
    for (var item in data['items']) {
      books.add(BookModel.fromJson(item));
    }


    saveData(data: books, nameBox: AppStrings.fetchNewestBooks);
    return books;
  }
}
