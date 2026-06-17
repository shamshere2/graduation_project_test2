import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taheal_platform/features/children/models/child_model_extensions.dart';
import 'package:taheal_platform/features/children/presentation/pages/child_sessions_page.dart';
import 'package:taheal_platform/features/home/presentation/pages/home_page.dart';
import 'core/constants/api_constants.dart';
import 'core/constants/app_colors.dart';
import 'core/network/dio_client.dart';
import 'core/network/network_diagnostics.dart';
import 'core/storage/token_storage.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/auth_use_cases.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/otp_verification_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/auth/presentation/pages/reset_password_page.dart';
import 'features/dashboard/presentation/pages/dashboard_page.dart';
import 'features/dashboard/presentation/pages/parent_dashboard_page.dart';
import 'features/children/presentation/pages/child_profile_page.dart';
import 'features/children/presentation/pages/children_page.dart';
import 'features/children/presentation/pages/child_progress_page.dart';
import 'features/children/presentation/pages/child_home_plan_page.dart';
import 'features/reports/presentation/pages/reports_page.dart';

Future<void> main() async {
  // Print diagnostics on startup
  NetworkDiagnostics.printDiagnostics();

  final sharedPreferences = await SharedPreferences.getInstance();
  final tokenStorage = TokenStorage(sharedPreferences);
  final dioClient = DioClient(
    baseUrl: ApiConstants.baseUrl,
    tokenStorage: tokenStorage,
  );
  final authRepository = AuthRepositoryImpl(
    remoteDataSource: AuthRemoteDataSource(dioClient: dioClient),
    tokenStorage: tokenStorage,
  );

  runApp(NeuralKidsApp(authRepository: authRepository));
}

class NeuralKidsApp extends StatelessWidget {
  final AuthRepository authRepository;

  const NeuralKidsApp({super.key, required this.authRepository});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<AuthRepository>(
      create: (context) => authRepository,
      child: BlocProvider(
        create: (context) => AuthCubit(
          loginUseCase: LoginUseCase(authRepository),
          registerUseCase: RegisterUseCase(authRepository),
          forgotPasswordUseCase: ForgotPasswordUseCase(authRepository),
          verifyOtpUseCase: VerifyOtpUseCase(authRepository),
          resetPasswordUseCase: ResetPasswordUseCase(authRepository),
          logoutUseCase: LogoutUseCase(authRepository),
        ),
        child: MaterialApp(
          title: 'Taheal Platform',
          debugShowCheckedModeBanner: false,
          locale: const Locale('ar'),
          builder: (context, child) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: child!,
            );
          },
          theme: ThemeData(
            useMaterial3: true,
            fontFamily: 'Cairo',
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              background: AppColors.background,
            ),
            scaffoldBackgroundColor: AppColors.background,
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
            ),
          ),
          home: const HomeScreen(),
          routes: {
            '/login': (_) => const LoginPage(),
            '/register': (_) => const RegisterPage(),
            '/otp-verification': (_) => const OtpVerificationPage(),
            '/reset-password': (_) => const ResetPasswordPage(),
            '/dashboard': (_) => const DashboardPage(),
            '/parent-dashboard': (_) => const ParentDashboardPage(),
            '/children': (_) => const ChildrenPage(),
            '/child-profile': (context) {
              final args = ModalRoute.of(context)?.settings.arguments;
              return ChildProfilePage(
                child: parseChildRouteArguments(args),
                initialTabIndex: parseChildProfileInitialTab(args),
              );
            },
            '/child-progress': (context) => ChildProgressPage(
              child: parseChildRouteArguments(
                ModalRoute.of(context)?.settings.arguments,
              ),
            ),
            '/child-home-plan': (context) => ChildHomePlanPage(
              child: parseChildRouteArguments(
                ModalRoute.of(context)?.settings.arguments,
              ),
            ),
            '/child-sessions': (context) => ChildSessionsPage(
              child: parseChildRouteArguments(
                ModalRoute.of(context)?.settings.arguments,
              ),
            ),
            '/reports': (_) => const ReportsPage(),
          },
        ),
      ),
    );
  }
}
