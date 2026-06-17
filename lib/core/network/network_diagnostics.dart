import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class NetworkDiagnostics {
  static String getErrorMessage(Object error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return 'خطأ في الاتصال: انتظار الخادم استغرق وقتاً طويلاً (timeout). تأكد من أن الخادم يعمل.';
        case DioExceptionType.receiveTimeout:
          return 'خطأ في تلقي البيانات: انتظار الاستجابة استغرق وقتاً طويلاً. حاول مرة أخرى.';
        case DioExceptionType.badResponse:
          return 'خطأ في الاستجابة: ${error.response?.statusCode ?? 'غير معروف'} - ${error.response?.statusMessage ?? 'حدث خطأ'}';
        case DioExceptionType.sendTimeout:
          return 'خطأ في إرسال البيانات: انتظار الخادم استغرق وقتاً طويلاً.';
        case DioExceptionType.cancel:
          return 'تم إلغاء الطلب.';
        case DioExceptionType.connectionError:
          return 'خطأ في الاتصال: تأكد من اتصالك بالإنترنت وأن عنوان الخادم صحيح ';
        case DioExceptionType.badCertificate:
          return 'خطأ في شهادة SSL: تحقق من صحة الشهادة على الخادم.';
        case DioExceptionType.unknown:
          return 'خطأ غير معروف: ${error.message}';
      }
    }
    return 'حدث خطأ غير متوقع: $error';
  }

  static void printDiagnostics() {
    if (kDebugMode) {
      print('========== 🔍 Network Diagnostics ==========');
      print('Platform: ${kIsWeb ? "Flutter Web" : "Flutter Mobile"}');
      print('Debug Mode: $kDebugMode');
      print('==========================================');
    }
  }

  static void printRequestDiagnostics(RequestOptions options) {
    if (kDebugMode) {
      print('');
      print('📤 REQUEST DIAGNOSTICS:');
      print('  Method: ${options.method}');
      print('  URL: ${options.uri}');
      print('  Full Path: ${options.baseUrl}${options.path}');
      print('  Headers: ${options.headers}');
      print('  Query Params: ${options.queryParameters}');
      print('  Body: ${options.data}');
      print('');
    }
  }

  static void printResponseDiagnostics(Response response) {
    if (kDebugMode) {
      print('');
      print('📥 RESPONSE DIAGNOSTICS:');
      print('  Status: ${response.statusCode}');
      print('  URL: ${response.requestOptions.uri}');
      print('  Headers: ${response.headers}');
      print('  Body: ${response.data}');
      print('');
    }
  }

  static void printErrorDiagnostics(DioException error) {
    if (kDebugMode) {
      print('');
      print('❌ ERROR DIAGNOSTICS:');
      print('  Type: ${error.type}');
      print('  Message: ${error.message}');
      print('  URL: ${error.requestOptions.uri}');
      print('  Status Code: ${error.response?.statusCode}');
      print('  Response Body: ${error.response?.data}');
      print('  Error: ${error.error}');
      if (error.stackTrace case var stackTrace when stackTrace != null) {
        print('  Stack Trace: $stackTrace');
      }
      print('');
    }
  }
}
