
import 'dart:async';

abstract class CalculatorState {}

class CalculatorInitial extends CalculatorState {}

class CalculatorInputState extends CalculatorState {
  final String numberA;
  final String numberB;
  final bool agreementChecked;
  final String? errorMessage;

  CalculatorInputState({
    this.numberA = '',
    this.numberB = '',
    this.agreementChecked = false,
    this.errorMessage,
  });

  CalculatorInputState copyWith({
    String? numberA,
    String? numberB,
    bool? agreementChecked,
    String? errorMessage,
  }) {
    return CalculatorInputState(
      numberA: numberA ?? this.numberA,
      numberB: numberB ?? this.numberB,
      agreementChecked: agreementChecked ?? this.agreementChecked,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class CalculatorLoadingState extends CalculatorState {}

class CalculatorResultState extends CalculatorState {
  final double numberA;
  final double numberB;
  final double result;
  final Map<String, double> calculations;

  CalculatorResultState({
    required this.numberA,
    required this.numberB,
    required this.result,
    required this.calculations,
  });
}