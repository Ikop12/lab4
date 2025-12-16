import 'dart:async'; 
import 'calculator_state.dart';


class CalculatorCubit {
  final StreamController<CalculatorState> _controller = StreamController<CalculatorState>();
  CalculatorState _state = CalculatorInitial();
  
  Stream<CalculatorState> get stream => _controller.stream;
  CalculatorState get state => _state;
  
  CalculatorCubit() {
   
    _updateState(CalculatorInputState());
  }
  
  void _updateState(CalculatorState newState) {
    _state = newState;
    _controller.add(newState);
  }
  
  void updateNumberA(String value) {
    if (_state is CalculatorInputState) {
      final currentState = _state as CalculatorInputState;
      _updateState(currentState.copyWith(
        numberA: value,
        errorMessage: null,
      ));
    }
  }
  
  void updateNumberB(String value) {
    if (_state is CalculatorInputState) {
      final currentState = _state as CalculatorInputState;
      _updateState(currentState.copyWith(
        numberB: value,
        errorMessage: null,
      ));
    }
  }
  
  void updateAgreement(bool value) {
    if (_state is CalculatorInputState) {
      final currentState = _state as CalculatorInputState;
      _updateState(currentState.copyWith(
        agreementChecked: value,
        errorMessage: null,
      ));
    }
  }
  
  void calculate() {
    if (_state is! CalculatorInputState) return;
    
    final inputState = _state as CalculatorInputState;
    
    
    if (inputState.numberA.isEmpty || inputState.numberB.isEmpty) {
      _updateState(inputState.copyWith(
        errorMessage: 'Пожалуйста, заполните оба поля',
      ));
      return;
    }
    
    final a = double.tryParse(inputState.numberA);
    final b = double.tryParse(inputState.numberB);
    
    if (a == null || b == null) {
      _updateState(inputState.copyWith(
        errorMessage: 'Пожалуйста, введите корректные числа',
      ));
      return;
    }
    
    if (!inputState.agreementChecked) {
      _updateState(inputState.copyWith(
        errorMessage: 'Необходимо согласие на обработку данных',
      ));
      return;
    }
    
    
    _updateState(CalculatorLoadingState());
    
    
    Timer(const Duration(milliseconds: 500), () {
      
      final a3 = a * a * a;
      final b3 = b * b * b;
      final a2b = 3 * a * a * b;
      final ab2 = 3 * a * b * b;
      final total = a3 + a2b + ab2 + b3;
      
      _updateState(CalculatorResultState(
        numberA: a,
        numberB: b,
        result: total,
        calculations: {
          'a³': a3,
          'b³': b3,
          '3a²b': a2b,
          '3ab²': ab2,
        },
      ));
    });
  }
  
  void returnToInput() {
    if (_state is CalculatorResultState) {
      final resultState = _state as CalculatorResultState;
      _updateState(CalculatorInputState(
        numberA: resultState.numberA.toString(),
        numberB: resultState.numberB.toString(),
        agreementChecked: true,
      ));
    } else {
      _updateState(CalculatorInputState());
    }
  }
  
  void dispose() {
    _controller.close();
  }
}