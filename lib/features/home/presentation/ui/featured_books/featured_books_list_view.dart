import 'package:clean_architecture/features/home/domain/entity/book_entity.dart';
import 'package:clean_architecture/features/home/presentation/cubit/featured_books/featured_books_cubit.dart';
import 'package:clean_architecture/features/home/presentation/cubit/featured_books/featured_books_state.dart';
import 'package:clean_architecture/features/home/presentation/ui/featured_books/featured_books_list_view_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FeaturedBooksListView extends StatefulWidget {
  const FeaturedBooksListView({super.key});

  @override
  State<FeaturedBooksListView> createState() =>
      _FeaturedBooksListViewState();
}

class _FeaturedBooksListViewState extends State<FeaturedBooksListView> {
  @override
  void initState() {
    BlocProvider.of<FeaturedBooksCubit>(context).fetchFeaturedBooks();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FeaturedBooksCubit, FeaturedBooksStates>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        if (state is FeaturedBooksLoadingState) {
          return CircularProgressIndicator();
        } else if (state is FeaturedBooksFailureState) {
          return Text(state.error);
        } else if (state is FeaturedBooksSuccessState) {
          List<BookEntity> books = state.books;
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.3,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                BookEntity book = books[index];
                return InkWell(
                  onTap: () {
                    // Navigator.of(context).push(
                    //   MaterialPageRoute(
                    //     builder: (_) => BookDetailsScreen(id: book.id),
                    //   ),
                    // );
                  },
                  child: FeaturedBooksListViewItem(bookEntity: book),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(width: 10);
              },
              itemCount: books.length,
            ),
          );
        } else {
          return Container();
        }
      },
    );
  }
}