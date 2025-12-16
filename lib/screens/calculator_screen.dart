import 'dart:async'; 
import 'package:flutter/material.dart';
import '../cubit/calculator_cubit.dart';
import '../cubit/calculator_state.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({Key? key}) : super(key: key);

  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  late CalculatorCubit _cubit;
  late StreamSubscription<CalculatorState> _subscription;
  
  @override
  void initState() {
    super.initState();
    _cubit = CalculatorCubit();
    _subscription = _cubit.stream.listen((_) {
      setState(() {}); 
    });
  }
  
  @override
  void dispose() {
    _subscription.cancel();
    _cubit.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    final state = _cubit.state;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Лабораторная работа 4 - Ваше ФИО'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _cubit.returnToInput,
            tooltip: 'Сбросить',
          ),
        ],
      ),
      body: _buildBody(state),
    );
  }
  
  Widget _buildBody(CalculatorState state) {
    if (state is CalculatorInitial || state is CalculatorLoadingState) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }
    
    if (state is CalculatorInputState) {
      return _buildInputForm(state);
    }
    
    if (state is CalculatorResultState) {
      return _buildResultView(state);
    }
    
    return const Center(
      child: Text('Неизвестное состояние'),
    );
  }
  
  Widget _buildInputForm(CalculatorInputState state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Калькулятор кубов суммы',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          
          const Text(
            'Введите два числа для расчета (a + b)³:',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 30),
          
          
          TextField(
            decoration: InputDecoration(
              labelText: 'Число A',
              border: const OutlineInputBorder(),
              errorText: state.errorMessage,
            ),
            keyboardType: TextInputType.number,
            onChanged: _cubit.updateNumberA,
          ),
          const SizedBox(height: 20),
          
          
          TextField(
            decoration: InputDecoration(
              labelText: 'Число B',
              border: const OutlineInputBorder(),
              errorText: state.errorMessage,
            ),
            keyboardType: TextInputType.number,
            onChanged: _cubit.updateNumberB,
          ),
          const SizedBox(height: 20),
          
          
          Card(
            child: CheckboxListTile(
              title: const Text('Согласен на обработку персональных данных'),
              subtitle: const Text('Обязательное условие для расчета'),
              value: state.agreementChecked,
              onChanged: (value) {
                _cubit.updateAgreement(value ?? false);
              },
              controlAffinity: ListTileControlAffinity.leading,
            ),
          ),
          
          const SizedBox(height: 30),
          
          
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.blue.shade100),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Формула расчета:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  '(a + b)³ = a³ + 3a²b + 3ab² + b³',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 40),
          
          // Кнопка расчета
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _cubit.calculate,
              child: const Text(
                'РАССЧИТАТЬ',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildResultView(CalculatorResultState state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Результат расчета',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          
          // Исходные данные
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _dataCard('A = ${state.numberA}', Colors.blue),
              _dataCard('B = ${state.numberB}', Colors.green),
            ],
          ),
          const SizedBox(height: 30),
          
          // Подробный расчет
          const Text(
            'Подробный расчет:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 15),
          
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              children: [
                _calculationRow('a³', state.calculations['a³']!.toStringAsFixed(2)),
                _calculationRow('b³', state.calculations['b³']!.toStringAsFixed(2)),
                _calculationRow('3a²b', state.calculations['3a²b']!.toStringAsFixed(2)),
                _calculationRow('3ab²', state.calculations['3ab²']!.toStringAsFixed(2)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          
          // Итоговый результат
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const Text(
                  'ИТОГОВЫЙ РЕЗУЛЬТАТ',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '(${state.numberA} + ${state.numberB})³ =',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  state.result.toStringAsFixed(2),
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          
          // Формула с подстановкой
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.amber.shade50,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.amber),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Использованная формула:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '${state.numberA}³ + 3×${state.numberA}²×${state.numberB} + '
                  '3×${state.numberA}×${state.numberB}² + ${state.numberB}³',
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          
          // Кнопка возврата
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _cubit.returnToInput,
              child: const Text('ВЕРНУТЬСЯ К ВВОДУ'),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _dataCard(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
  
  Widget _calculationRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.purple,
            ),
          ),
        ],
      ),
    );
  }
}