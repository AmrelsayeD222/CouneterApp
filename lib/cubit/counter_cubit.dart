import 'package:bloc/bloc.dart';
import 'package:couneter_mvvm/cubit/counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(InitialState());

  void addPoint(int point, String team) {
    if (team == 'A') {
      emit(
        UpdatedState(
          teamApoints: state.teamApoints + point,
          teamBpoints: state.teamBpoints,
        ),
      );
    } else {
      emit(
        UpdatedState(
          teamApoints: state.teamApoints,
          teamBpoints: state.teamBpoints + point,
        ),
      );
    }
  }

  void reset() {
    emit(InitialState());
  }
}
