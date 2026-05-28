import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'screens/home_screen.dart';
import 'state/cart_state.dart';
import 'theme/app_theme.dart';
//commit da aula 20/05
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    ChangeNotifierProvider(
      create: (_) => CartState(),
      child: const CentraLojaApp(),
    ), // ChangeNotifierProvider
  );
}

class CentraLojaApp extends StatelessWidget {
  const CentraLojaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CentraLoja',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const HomeScreen(),
    ); // MaterialApp
  }
}
