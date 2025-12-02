import 'package:clean_architecture/features/home/domain/entity/book_entity.dart';
import 'package:hive_flutter/hive_flutter.dart';

void saveData({required List<BookEntity> data, required String nameBox}) {
  var box = Hive.box<BookEntity>(nameBox);
  box.addAll(data);
}
