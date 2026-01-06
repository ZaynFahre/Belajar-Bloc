import 'package:flutter/material.dart';
import 'package:flutter_application_1/bloc/calculator_bloc.dart';
import 'package:flutter_application_1/event/calculator_event.dart';
import 'package:flutter_application_1/state/calculator_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CalculatorPage extends StatelessWidget {
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Calculator Bloc"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // BARIS INPUT (ANGKA 1 & ANGKA 2)
            Row(
              children: [
                Expanded(child: TextField(controller: num1Controller, decoration: InputDecoration(hintText: "ANGKA 1", border: OutlineInputBorder()))),
                SizedBox(width: 10),
                Expanded(child: TextField(controller: num2Controller, decoration: InputDecoration(hintText: "ANGKA 2", border: OutlineInputBorder()))),
              ],
            ),
            SizedBox(height: 20),

            // BARIS TOMBOL OPERASI
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ['+', '-', 'x', '/'].map((op) {
                return ElevatedButton(
                  onPressed: () {
                    double a = double.tryParse(num1Controller.text) ?? 0;
                    double b = double.tryParse(num2Controller.text) ?? 0;
                    context.read<CalculatorBloc>().add(CalculateEvent(a, b, op));
                  },
                  child: Text(op),
                );
              }).toList(),
            ),
            SizedBox(height: 30),

            // DISPLAY HASIL (Update UI via BlocBuilder)
            BlocBuilder<CalculatorBloc, CalculatorState>(
              builder: (context, state) {
                return Text("HASIL: ${state.result}", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold));
              },
            ),
            
            Spacer(),

            // TOMBOL RESET
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  num1Controller.clear();
                  num2Controller.clear();
                  context.read<CalculatorBloc>().add(ResetEvent());
                },
                child: Text("reset"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}