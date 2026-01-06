abstract class CalculatorEvent {}

class CalculateEvent extends CalculatorEvent {
  final double a, b;
  final String operation;
  CalculateEvent(this.a, this.b, this.operation);
}

class ResetEvent extends CalculatorEvent {}