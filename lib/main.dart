import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'screens/main_navigation.dart';
import 'bloc/shop/shop_bloc.dart';
import 'bloc/shop/shop_event.dart';
import 'bloc/favorites/favorites_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ShopBloc()..add(LoadProducts())),
        BlocProvider(create: (context) => FavoritesBloc()),
      ],
      child: MaterialApp(
        title: 'Products App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const MainNavigation(),
      ),
    );
  }
}