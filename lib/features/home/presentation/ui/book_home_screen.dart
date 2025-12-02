import 'package:clean_architecture/features/home/presentation/ui/featured_books/featured_books_list_view.dart';
import 'package:clean_architecture/features/home/presentation/ui/newest_books/newest_books_list_view.dart';
import 'package:flutter/material.dart';


class BookHomeScreen extends StatelessWidget {
  const BookHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsetsDirectional.only(end: 10.0),
        title: Text("Google Books"),
        actions: [
          IconButton(
            onPressed: () {
              // Navigator.of(
              //   context,
              // ).push(MaterialPageRoute(builder: (_) => SearchScreen()));
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              sliver: SliverToBoxAdapter(
                child: Text("Programming Books",style: Theme.of(context).textTheme.bodyLarge,),
              ),
            ),
            SliverToBoxAdapter(
              child: Column(
                children: [
                  FeaturedBooksListView(),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Newest Seller",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),
            ),
            NewestBooksListView(),
          ],
        ),
      ),
    );
  }
}