import 'package:clean_architecture/core/app_strings.dart';
import 'package:clean_architecture/core/utils/api_services.dart';
import 'package:clean_architecture/features/home/data/model/book_model.dart';
import 'package:clean_architecture/features/home/domain/entity/book_entity.dart';
import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';

abstract class HomeLocalDataSource {
  List<BookEntity> fetchFeaturedBooks();
  List<BookEntity> fetchNewestBooks();
}

class HomeLocalDataSourceImpl extends HomeLocalDataSource {
  @override
  List<BookEntity> fetchFeaturedBooks() {
    var box = Hive.box<BookEntity>(AppStrings.fetchFeaturedBooks);
    return box.values.toList();
  }

  @override
  List<BookEntity> fetchNewestBooks() {
    var box = Hive.box<BookEntity>(AppStrings.fetchNewestBooks);
    return box.values.toList();
  }
}
