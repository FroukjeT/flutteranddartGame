import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/StartScreen.dart';
import 'services/levelservice.dart';
import 'package:hive_flutter/hive_flutter.dart'; //for hive


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter(); //initialize hive
  await Hive.openBox("storage"); // open storage box
  Get.put(LevelService(), permanent: true); //register the level service
  runApp(GameApp());
  }

class GameApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeData(
        // Global background color for all Scaffolds (match LevelScreen)
        scaffoldBackgroundColor: Colors.blueGrey[900],
        // Text uses Orbitron everywhere
        textTheme: GoogleFonts.orbitronTextTheme(),
        // Dark color scheme using a teal accent to match LevelScreen icons
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.tealAccent,
          brightness: Brightness.dark,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blueGrey[800],
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        useMaterial3: true,
      ), 
      home: StartScreen(),
    );
  }
}