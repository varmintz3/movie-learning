import 'package:a_movie/a_presentation/core/tab_page.dart';
import 'package:a_movie/a_presentation/genres_page/genres_page.dart';
import 'package:a_movie/a_presentation/home_page/home_page.dart';
import 'package:a_movie/c_domain/movie/hive_movie_model.dart';
import 'package:a_movie/c_domain/user/hive_model.dart';
import 'package:a_movie/shared/app_colors.dart';
import 'package:a_movie/shared/txt_style.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async {
  // await dotenv.load(fileName: ".env");

  await Hive.initFlutter();
  Hive.registerAdapter(HiveMovieModelAdapter());
  Hive.registerAdapter(HiveUserModelAdapter());
  await Hive.openBox<HiveMovieModel>('movie_watching_list');
  await Hive.openBox<HiveMovieModel>('movie_favorite_list');
  await Hive.openBox<HiveUserModel>('username');
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // static const String route = '/';

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'aMovie App',
      debugShowCheckedModeBanner: false,
      initialRoute: TabPage.route,
      routes: {
        TabPage.route: (context) => const TabPage(),
        HomePage.route: (context) => const HomePage(),
        GenresPage.route: ((context) => const GenresPage())
      },
    );
  }
}
