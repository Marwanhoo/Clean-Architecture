import 'package:clean_architecture/features/home/presentation/ui/newest_books/newest_books_list_view_item.dart';
import 'package:flutter/material.dart';

class NewestBooksListView extends StatelessWidget {
  const NewestBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList(

      delegate: SliverChildBuilderDelegate((context, index) {
        return const Padding(
          padding: EdgeInsets.only(bottom: 10),
          child: NewestBooksListViewItem(),
        );
      }, childCount: 50),
    );
    return ListView.builder(
      //shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return NewestBooksListViewItem();
      },
      // separatorBuilder: (context, index) {
      //   return SizedBox(height: 10);
      // },
      itemCount: 10,
    );
  }
}