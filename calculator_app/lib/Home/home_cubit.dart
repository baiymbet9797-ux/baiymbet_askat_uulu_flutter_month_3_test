import 'home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit()
    : super(HomeState(result: 'Введите числа', selectedOperation: ''));

  void calculate(String firstText, String secondText, String operation) {
    firstText = firstText.trim();
    secondText = secondText.trim();

    if (firstText.isEmpty || secondText.isEmpty) {
      emit(HomeState(result: 'Заполните оба поля ', selectedOperation: ''));
      return;
    }

    firstText = firstText.replaceAll(',', '.');
    secondText = secondText.replaceAll(',', '.');
    double? firstNum = double.tryParse(firstText);
    double? secondNum = double.tryParse(secondText);
    if (firstNum == null || secondNum == null) {
      emit(
        HomeState(result: 'Введите корректные числа', selectedOperation: ''),
      );
      return;
    }
    double result = 0;
    switch (operation) {
      case '+':
        result = firstNum + secondNum;
        break;
      case '-':
        result = firstNum - secondNum;
        break;
      case '*':
        result = firstNum * secondNum;
        break;
      case '/':
        if (secondNum == 0) {
          emit(
            HomeState(result: 'На ноль делить нельзя', selectedOperation: ''),
          );
          return;
        }
        result = firstNum / secondNum;
        break;
    }

    if (result % 1 == 0) {
      emit(
        HomeState(
          result: result.toInt().toString(),
          selectedOperation: operation,
        ),
      );
    } else {
      emit(HomeState(result: result.toString(), selectedOperation: operation));
    }
  }
}
