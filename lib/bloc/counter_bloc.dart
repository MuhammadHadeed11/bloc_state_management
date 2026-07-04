import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';

abstract class CounterEvent {}

class IncrementPressed extends CounterEvent {}

class DecrementPressed extends CounterEvent {}

class UpperLoaderPressed extends CounterEvent {}

class ResetPress extends CounterEvent {}

abstract class CounterState {}

class CounterValue extends CounterState {
  final int value;
  final bool isUpperLoading;
  final bool isDownLoading;
  CounterValue(this.value, this.isUpperLoading, this.isDownLoading);
  CounterValue copyWith({
    int? value,
    bool isUpperLoading = false,
    bool isDownLoading = false,
  }) {
    return CounterValue(
      value ?? this.value,
      isUpperLoading ?? this.isUpperLoading,
      isDownLoading ?? this.isDownLoading,
    );
  }
}

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterValue(0, false, false)) {
    on<IncrementPressed>((event, emit) {
      final currentState = state as CounterValue;
      emit(
        currentState.copyWith(
          value: currentState.value + 1,
          isDownLoading: currentState.isDownLoading,
          isUpperLoading: currentState.isUpperLoading,
        ),
      );
    });
    on<DecrementPressed>((event, emit) {
      final currentState = state as CounterValue;
      emit(
        currentState.copyWith(
          value: currentState.value - 1,
          isDownLoading: currentState.isDownLoading,
          isUpperLoading: currentState.isUpperLoading,
        ),
      );
    });
    on<UpperLoaderPressed>((event, emit) {
      final currentState = state as CounterValue;
      emit(
        currentState.copyWith(
          isUpperLoading: !currentState.isUpperLoading,
          isDownLoading: currentState.isDownLoading,
        ),
      );
    });
    on<ResetPress>((event, emit) {
      final currentState = state as CounterValue;
      emit(
        currentState.copyWith(
          value:0,
          isUpperLoading: false,
        ),
      );
    });
  }
}
