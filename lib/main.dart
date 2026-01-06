import 'package:flutter/material.dart';
import 'package:flutter_application_1/bloc/calculator_bloc.dart';
import 'package:flutter_application_1/pages/calculator_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// Pastikan import file-file yang kita buat sebelumnya
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        // Di sinilah Bloc "dihidupkan" agar bisa dipakai di CalculatorPage
        create: (context) => CalculatorBloc(),
        child: CalculatorPage(),
      ),
    );
  }
}