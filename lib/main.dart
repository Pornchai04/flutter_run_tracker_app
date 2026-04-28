import 'package:flutter/material.dart';
import 'package:flutter_run_tracker_app/views/splash_screen_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
void main() async {
  //คั้งค่าการเชื่อมต่อกับ Supabase ก่อนที่จะรันแอป
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://vwpyljkmcilwwsodfllz.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZ3cHlsamttY2lsd3dzb2RmbGx6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzcwMzAxMzcsImV4cCI6MjA5MjYwNjEzN30._yY45ig3MYwXjvikaBg_mVgTQwegSRw9Hwdv5IxN0nQ',
  );

  runApp(FlutterRunTrackApp());
}

class FlutterRunTrackApp extends StatefulWidget {
  const FlutterRunTrackApp({super.key});

  @override
  State<FlutterRunTrackApp> createState() => _FlutterRunTrackAppState();
}

class _FlutterRunTrackAppState extends State<FlutterRunTrackApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreenUi(),
      theme: ThemeData(
          textTheme: GoogleFonts.promptTextTheme(Theme.of(context).textTheme)),
    );
  }
}