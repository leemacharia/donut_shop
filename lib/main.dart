import 'package:donut_shop/components/donut_buttom_bar_selection_service.dart';
import 'package:donut_shop/components/donut_service.dart';
import 'package:donut_shop/components/donut_shopping_cart_service.dart';
import 'package:donut_shop/pages/details/detailspage.dart';
import 'package:donut_shop/pages/home/home.dart';
import 'package:donut_shop/pages/spash/splash.dart';
import 'package:donut_shop/utilities/constants.dart' as constants;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => DonutBottomBarSelectionService(),
        ),
        ChangeNotifierProvider(
          create: (_) => DonutService(),
        ),
        ChangeNotifierProvider(
          create: (_) => DonutShoppingCartService(),
        ),
        
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        navigatorKey: constants.Utilities.mainAppNav,
        routes: {
          '/': (context) => SplashPage(),
          '/main': (context) => MyHomePage(title: 'Donut Shop'),
          '/details': (context) => DonutShopDetails(),
         
        }
      )
    )
  ); 
}
