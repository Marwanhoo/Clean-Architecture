import 'package:clean_architecture/core/errors/failure.dart';
import 'package:clean_architecture/core/use_cases/use_cases.dart';
import 'package:clean_architecture/features/home/domain/entity/book_entity.dart';
import 'package:clean_architecture/features/home/domain/repository/home_repository.dart';
import 'package:dartz/dartz.dart';

class FetchFeaturedBooksUseCase extends UseCaseNoParam<List<BookEntity>> {
  final HomeRepository homeRepository;
  FetchFeaturedBooksUseCase({required this.homeRepository});

  @override
  Future<Either<Failure, List<BookEntity>>> call() async {
    return await homeRepository.fetchFeaturedBooks();
  }
}

