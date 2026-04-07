import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'splash_screen.dart';

void main() {
  runApp(const NarsApp());
}

class NarsApp extends StatelessWidget {
  const NarsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NARS App',
      debugShowCheckedModeBanner: false, // Menghilangkan pita "DEBUG" di pojok
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white, // Latar belakang utama putih
        primaryColor: Colors.black,
        // Menerapkan font Montserrat ke seluruh aplikasi
        textTheme: GoogleFonts.montserratTextTheme(
          Theme.of(context).textTheme,
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(), // Memanggil Splash Screen pertama kali
    );
  }
}