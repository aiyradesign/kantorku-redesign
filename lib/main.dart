import 'package:flutter/material.dart';
import 'package:kantorku/pages/register_page.dart';
import 'package:kantorku/pages/login_page.dart';
import 'package:kantorku/pages/ubah_password.dart';
import 'pages/main_wrapper.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart'; 
import 'package:kantorku/pages/kebijakan_privasi.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();


  await initializeDateFormatting('id_ID', null).then((_) =>
    runApp(const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
    );
  }
}
