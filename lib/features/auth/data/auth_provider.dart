import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth_service.dart';

// Provides single-point access to AuthService from across the app
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});