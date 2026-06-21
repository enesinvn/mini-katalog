/// Gun 1 + Gun 3: MaterialApp + tema + Named Routes.
///
/// `MiniKatalogApp` widget agacinin tepesinde bir `CartScope`
/// (InheritedNotifier) bulundurur. Bu sayede tum ekranlar sepet
/// state'ine erisebilir ve degisikliklerde otomatik rebuild edilir.
library;

import 'package:flutter/material.dart';

import 'screens/about_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';
import 'state/cart_state.dart';
import 'theme/app_theme.dart';

class MiniKatalogApp extends StatefulWidget {
  const MiniKatalogApp({super.key});

  @override
  State<MiniKatalogApp> createState() => _MiniKatalogAppState();
}

class _MiniKatalogAppState extends State<MiniKatalogApp> {
  final CartState _cart = CartState();

  @override
  void dispose() {
    _cart.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CartScope(
      cart: _cart,
      child: MaterialApp(
        title: 'Mini Katalog',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        initialRoute: HomeScreen.routeName,
        routes: <String, WidgetBuilder>{
          HomeScreen.routeName: (_) => const HomeScreen(),
          ProductDetailScreen.routeName: (_) => const ProductDetailScreen(),
          CartScreen.routeName: (_) => const CartScreen(),
          AboutScreen.routeName: (_) => const AboutScreen(),
        },
      ),
    );
  }
}
