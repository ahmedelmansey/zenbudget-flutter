import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/dashboard_service.dart';

final dashboardProvider = FutureProvider.autoDispose<DashboardSummary>((ref) async {
  final service = DashboardService();
  return await service.getSummary();
});