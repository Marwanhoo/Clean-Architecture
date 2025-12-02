import 'package:clean_architecture/core/app_strings.dart';
import 'package:clean_architecture/core/utils/my_bloc_observer.dart';
import 'package:clean_architecture/core/utils/service_locator.dart';
import 'package:clean_architecture/features/home/domain/entity/book_entity.dart';
import 'package:clean_architecture/features/home/presentation/cubit/featured_books/featured_books_cubit.dart';
import 'package:clean_architecture/features/home/presentation/ui/book_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setup();
  Bloc.observer = MyBlocObserver();
  await Hive.initFlutter();
  Hive.registerAdapter(BookEntityAdapter());
  await Future.wait([
    Hive.openBox<BookEntity>(AppStrings.fetchFeaturedBooks),
    Hive.openBox<BookEntity>(AppStrings.fetchNewestBooks),
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<FeaturedBooksCubit>()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const BookHomeScreen(),
      ),
    );
  }
}
