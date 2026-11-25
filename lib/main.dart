import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:apostol_mobprog/screens/home_screen.dart';
import 'package:apostol_mobprog/screens/newsfeed_screen.dart';
import 'package:apostol_mobprog/constants.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "epbi",
          theme: ThemeData(
            colorScheme: const ColorScheme.light(
              primary: fbPrimary,
              onPrimary: fbLightPrimary,
              secondary: fbPeach,
              onSecondary: fbSecondary,
              surface: fbLightPrimary,
              onSurface: fbSecondary,
              error: fbBrown,
              onError: fbLightPrimary,
            ),
            scaffoldBackgroundColor: fbLightPrimary,
            canvasColor: fbLightPrimary,
            cardColor: fbLightPrimary,
            dividerColor: fbPeach,
            appBarTheme: const AppBarTheme(
              backgroundColor: fbPrimary,
              foregroundColor: fbLightPrimary,
              surfaceTintColor: fbPrimary,
              shadowColor: fbPeach,
            ),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: fbPrimary,
              selectedItemColor: fbPeach,
              unselectedItemColor: fbLightPrimary,
            ),
          ),
          initialRoute: "/home",
          routes: {
            "/newsfeed": (context) => const NewsfeedScreen(),
            "/home": (context) => const HomeScreen(),
          },
        ); // MaterialApp
      },
    ); // ScreenUtilInit
  }
}
