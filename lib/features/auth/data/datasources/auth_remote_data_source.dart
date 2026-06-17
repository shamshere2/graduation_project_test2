import 'package:dio/dio.dart';
import '../models/auth_response_model.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/network_diagnostics.dart';

class AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSource({required this.dioClient});

  Future<AuthResponseModel> login({
    required String email,
    required String password,
  }) async {
    // Mock parent login credentials
    const mockParentEmail = 'parent@kinectcare.com';
    const mockParentPassword = 'Parent@123';

    // Check for mock parent credentials
    if (email == mockParentEmail && password == mockParentPassword) {
      // Return mock successful response for parent
      return AuthResponseModel(
        token: 'mock_parent_token_${DateTime.now().millisecondsSinceEpoch}',
        role: 'parent',
      );
    }

    // If email matches but password doesn't, or any other combination, show error
    if (email != mockParentEmail) {
      throw Exception('البريد الإلكتروني أو كلمة المرور غير صحيحة');
    }

    if (password != mockParentPassword) {
      throw Exception('البريد الإلكتروني أو كلمة المرور غير صحيحة');
    }

    // Try API login as fallback (for future API integration)
    try {
      final response = await dioClient.post(
        '/api/auth/login',
        data: {'email': email, 'password': password},
      );

      if (response.data is Map<String, dynamic>) {
        return AuthResponseModel.fromJson(
          response.data as Map<String, dynamic>,
        );
      }

      throw Exception('تنسيق الاستجابة غير متوقع.');
    } on DioException catch (e) {
      final errorMessage = NetworkDiagnostics.getErrorMessage(e);
      NetworkDiagnostics.printErrorDiagnostics(e);
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('خطأ في تسجيل الدخول: $e');
    }
  }

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      await dioClient.post(
        '/api/admin/parents',
        data: {
          'fullName': fullName,
          'email': email,
          'password': password,
          'phoneNumber': '',
          'relationship': 'parent',
          'canViewReports': true,
          'canDownloadReports': true,
          'canViewPlans': true,
          'receiveNotifications': true,
        },
      );
    } on DioException catch (e) {
      final errorMessage = NetworkDiagnostics.getErrorMessage(e);
      NetworkDiagnostics.printErrorDiagnostics(e);
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('خطأ في إنشاء الحساب: $e');
    }
  }

  Future<void> forgotPassword({required String emailOrPhone}) async {
    try {
      await dioClient.post(
        '/api/auth/forgot-password',
        data: {'emailOrPhone': emailOrPhone},
      );
    } on DioException catch (e) {
      final errorMessage = NetworkDiagnostics.getErrorMessage(e);
      NetworkDiagnostics.printErrorDiagnostics(e);
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('خطأ في إرسال رمز التحقق: $e');
    }
  }

  Future<void> verifyOtp({
    required String emailOrPhone,
    required String otpCode,
  }) async {
    try {
      await dioClient.post(
        '/api/auth/verify-otp',
        data: {'emailOrPhone': emailOrPhone, 'otpCode': otpCode},
      );
    } on DioException catch (e) {
      final errorMessage = NetworkDiagnostics.getErrorMessage(e);
      NetworkDiagnostics.printErrorDiagnostics(e);
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('خطأ في التحقق من الرمز: $e');
    }
  }

  Future<void> resetPassword({
    required String emailOrPhone,
    required String otpCode,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      await dioClient.post(
        '/api/auth/reset-password',
        data: {
          'emailOrPhone': emailOrPhone,
          'otpCode': otpCode,
          'newPassword': newPassword,
          'confirmPassword': confirmPassword,
        },
      );
    } on DioException catch (e) {
      final errorMessage = NetworkDiagnostics.getErrorMessage(e);
      NetworkDiagnostics.printErrorDiagnostics(e);
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception('خطأ في تحديث كلمة المرور: $e');
    }
  }
}
