import 'package:flutter/material.dart';
import 'modules/profil/screens/welcome_screen.dart';
import 'modules/profil/profil_module.dart' as profilModule;

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nafass',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/welcome',
      routes: {
        '/welcome': (context) => const WelcomeScreen(),
        ...profilModule.profilRoutes,
      },
    );
  }
}
