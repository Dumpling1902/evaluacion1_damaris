import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

abstract class TaskEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddTask extends TaskEvent {
  final String task;
  AddTask(this.task);

  @override
  List<Object?> get props => [task];
}

class DeleteTask extends TaskEvent {
  final int index;
  DeleteTask(this.index);

  @override
  List<Object?> get props => [index];
}

abstract class TaskState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TaskLoaded extends TaskState {
  final List<String> tasks;
  TaskLoaded(this.tasks);

  @override
  List<Object?> get props => [tasks];
}

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(TaskLoaded([])) {
    on<AddTask>((event, emit) {
      final currentTasks = List<String>.from(state is TaskLoaded ? (state as TaskLoaded).tasks : []);
      emit(TaskLoaded([...currentTasks, event.task]));
    });
    on<DeleteTask>((event, emit) {
      if (state is TaskLoaded) {
        final currentTasks = List<String>.from((state as TaskLoaded).tasks);
        if (event.index >= 0 && event.index < currentTasks.length) {
          currentTasks.removeAt(event.index);
          emit(TaskLoaded(currentTasks));
        }
      }
    });
  }
}
