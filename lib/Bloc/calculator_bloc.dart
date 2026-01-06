import 'package:flutter_application_1/event/calculator_event.dart';
import 'package:flutter_application_1/state/calculator_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CalculatorBloc extends Bloc<CalculatorEvent, CalculatorState> {
  CalculatorBloc() : super(CalculatorState(0)) {
    on<CalculateEvent>((event, emit) {
      double res = 0;
      switch (event.operation) {
        case '+': res = event.a + event.b; break;
        case '-': res = event.a - event.b; break;
        case 'x': res = event.a * event.b; break;
        case '/': res = event.b != 0 ? event.a / event.b : 0; break;
      }
      emit(CalculatorState(res));
    });

    on<ResetEvent>((event, emit) => emit(CalculatorState(0)));
  }
}