import 'package:bloc/bloc.dart';
import 'package:clean_architecture/features/home/domain/usecase/fetch_newest_books_use_case.dart';
import 'package:clean_architecture/features/home/presentation/cubit/newest_books/newest_books_state.dart';

class NewestBooksCubit extends Cubit<NewestBooksStates> {
  NewestBooksCubit(this.fetchNewestBooksUseCase)
    : super(NewestBooksInitialState());
  final FetchNewestBooksUseCase fetchNewestBooksUseCase;

  Future<void> fetchNewestBooks() async {
    emit(NewestBooksLoadingState());
    final result = await fetchNewestBooksUseCase.call();
    result.fold(
      (failure) => emit(NewestBooksFailureState(failure.message)),
      (books) => emit(NewestBooksSuccessState(books)),
    );
  }
}
