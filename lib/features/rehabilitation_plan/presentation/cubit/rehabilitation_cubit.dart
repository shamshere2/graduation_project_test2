import 'package:flutter_bloc/flutter_bloc.dart';

part 'rehabilitation_state.dart';

class RehabilitationCubit extends Cubit<RehabilitationState> {
  RehabilitationCubit() : super(RehabilitationInitial());

  Future<void> loadPlans() async {
    try {
      emit(RehabilitationLoading());
      // Mock data loading
      await Future.delayed(const Duration(milliseconds: 500));
      emit(RehabilitationLoaded([]));
    } catch (e) {
      emit(RehabilitationError(e.toString()));
    }
  }
}
