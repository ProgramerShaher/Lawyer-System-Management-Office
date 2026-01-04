import 'package:flutter/material.dart';
import 'package:justice_hub/screens/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة Firebase
  await Firebase.initializeApp();

  // الحصول على إعدادات المظهر من SharedPreferences
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool? isDark = prefs.getBool('isDark') ?? false;

  runApp(JusticeHubApp(isDarkMode: isDark));
}

class JusticeHubApp extends StatefulWidget {
  final bool isDarkMode;
  JusticeHubApp({required this.isDarkMode});

  @override
  State<JusticeHubApp> createState() => _JusticeHubAppState();
}

class _JusticeHubAppState extends State<JusticeHubApp> {
  late bool isDarkMode;

  @override
  void initState() {
    super.initState();
    isDarkMode = widget.isDarkMode;
  }

  void toggleTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      isDarkMode = !isDarkMode;
    });
    prefs.setBool('isDark', isDarkMode);
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AuthService>(
          create: (_) => AuthService(),
        ),
      ],
      child: MaterialApp(
        title: 'Justice Hub',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.light,
          primarySwatch: Colors.blue,
          fontFamily: 'Tajawal',
        ),
        darkTheme: ThemeData(
          brightness: Brightness.dark,
          primarySwatch: Colors.blue,
          fontFamily: 'Tajawal',
          scaffoldBackgroundColor: Color(0xFF1B1B1B),
        ),
        themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
        home: SplashScreen(
          toggleTheme: toggleTheme,
        ),
      ),
    );
  }
}
