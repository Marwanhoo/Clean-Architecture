import 'package:clean_architecture/features/home/domain/entity/book_entity.dart';
import 'package:equatable/equatable.dart';

abstract class NewestBooksStates extends Equatable {
  const NewestBooksStates();
  @override
  List<Object?> get props => [];
}

class NewestBooksInitialState extends NewestBooksStates {}

class NewestBooksLoadingState extends NewestBooksStates {}

class NewestBooksSuccessState extends NewestBooksStates {
  final List<BookEntity> books;
  const NewestBooksSuccessState(this.books);
}

class NewestBooksFailureState extends NewestBooksStates {
  final String error;
  const NewestBooksFailureState(this.error);
}
