import 'package:clean_architecture/features/home/domain/entity/book_entity.dart';
import 'package:equatable/equatable.dart';

abstract class FeaturedBooksStates extends Equatable {
  const FeaturedBooksStates();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class FeaturedBooksInitialState extends FeaturedBooksStates {}

class FeaturedBooksLoadingState extends FeaturedBooksStates {}

class FeaturedBooksSuccessState extends FeaturedBooksStates {
  final List<BookEntity> books;
  const FeaturedBooksSuccessState(this.books);
}

class FeaturedBooksFailureState extends FeaturedBooksStates {
  final String error;
  const FeaturedBooksFailureState(this.error);
}
