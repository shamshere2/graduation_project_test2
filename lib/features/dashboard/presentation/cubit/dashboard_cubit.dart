import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taheal_platform/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:taheal_platform/features/dashboard/presentation/cubit/dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  final DashboardRepository dashboardRepository;

  DashboardCubit({required this.dashboardRepository})
    : super(const DashboardLoading());

  Future<void> loadDashboard() async {
    emit(const DashboardLoading());
    try {
      final overview = await dashboardRepository.fetchDashboardOverview();
      if (overview.childrenPreview.isEmpty && overview.latestReports.isEmpty) {
        emit(const DashboardEmpty());
      } else {
        emit(DashboardLoaded(overview));
      }
    } catch (error) {
      emit(DashboardError('فشل تحميل بيانات لوحة التحكم'));
    }
  }
}
