import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager/core/constatnt.dart';
import 'package:task_manager/core/theme/app_theme.dart';
import 'package:task_manager/features/auth/pages/login.dart';
import 'package:task_manager/features/task_list/pages/task_list.dart';
import 'package:task_manager/shared/extention.dart';

late SharedPreferences prefs;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  prefs = await SharedPreferences.getInstance();
  userToken = prefs.getString('userToken') ?? '';
  uid = prefs.getString('uid') ?? '';

  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightThemeMode,
        home: userToken.isNotEmpty ? TaskList() : LoginPage(),
      ),
    );
  }
}
