abstract class CounterState {
  int teamApoints;
  int teamBpoints;
  CounterState({required this.teamApoints, required this.teamBpoints});
}

class InitialState extends CounterState {
  InitialState() : super(teamApoints: 0, teamBpoints: 0);
}

class UpdatedState extends CounterState {
  UpdatedState({required super.teamApoints, required super.teamBpoints});
}
