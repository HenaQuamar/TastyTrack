import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tastytrack/providers/authProvider.dart';
import 'package:tastytrack/providers/cart_provider.dart';
import 'package:tastytrack/splassScreen/splass_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => Authprovider(),
        ),
        // ChangeNotifierProvider(create: (context) => CartProvider(),
        // )
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
