part of 'rehabilitation_cubit.dart';

abstract class RehabilitationState {}

class RehabilitationInitial extends RehabilitationState {}

class RehabilitationLoading extends RehabilitationState {}

class RehabilitationLoaded extends RehabilitationState {
  final List<Map<String, dynamic>> plans;

  RehabilitationLoaded(this.plans);
}

class RehabilitationError extends RehabilitationState {
  final String message;

  RehabilitationError(this.message);
}
