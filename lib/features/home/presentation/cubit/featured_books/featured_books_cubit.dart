import 'package:bloc/bloc.dart';
import 'package:clean_architecture/features/home/domain/usecase/fetch_featured_books_use_case.dart';
import 'package:clean_architecture/features/home/presentation/cubit/featured_books/featured_books_state.dart';

class FeaturedBooksCubit extends Cubit<FeaturedBooksStates> {
  FeaturedBooksCubit({required this.fetchFeaturedBooksUseCase})
    : super(FeaturedBooksInitialState());

  final FetchFeaturedBooksUseCase fetchFeaturedBooksUseCase;

  Future<void> fetchFeaturedBooks() async {
    emit(FeaturedBooksLoadingState());
    final result = await fetchFeaturedBooksUseCase.call();
    result.fold(
      (failure) => emit(FeaturedBooksFailureState(failure.message)),
      (books) => emit(FeaturedBooksSuccessState(books)),
    );
  }
}
