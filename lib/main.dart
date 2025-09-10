import 'package:flutter/material.dart';
import 'package:latihan_flutter_fundamental/model/tourism.dart';
import 'package:latihan_flutter_fundamental/screen/detail/detail_screen.dart';
import 'package:latihan_flutter_fundamental/screen/home/home_screen.dart';
import 'package:latihan_flutter_fundamental/screen/main/main_screen.dart';
import 'package:latihan_flutter_fundamental/static/navigation_route.dart';
import 'package:latihan_flutter_fundamental/style/theme/tourism_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tourism App',
      // todo-08: replace this and change with a new theme
      // don't forget to add theme mode
      theme: TourismTheme.lightTheme,
      darkTheme: TourismTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: NavigationRoute.mainRoute.name,
      routes: {
        NavigationRoute.mainRoute.name: (context) => const MainScreen(),
        NavigationRoute.homeRoute.name: (context) => const HomeScreen(),
        NavigationRoute.detailRoute.name: (context) => DetailScreen(
          tourism: ModalRoute.of(context)?.settings.arguments as Tourism,
        ),
      },
    );
  }
}
