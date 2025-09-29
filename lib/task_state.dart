import 'package:equatable/equatable.dart';

abstract class TaskState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TaskInitial extends TaskState {}

class TaskLoaded extends TaskState {
  final List<String> tasks;
  TaskLoaded(this.tasks);

  @override
  List<Object?> get props => [tasks];
}
