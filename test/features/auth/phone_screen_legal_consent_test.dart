import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:teybatdriver/core/config/app_config.dart';
import 'package:teybatdriver/core/config/public_app_config.dart';
import 'package:teybatdriver/core/constants/route_constants.dart';
import 'package:teybatdriver/core/l10n/app_localizations.dart';
import 'package:teybatdriver/core/providers/auth_provider.dart';
import 'package:teybatdriver/core/providers/locale_provider.dart';
import 'package:teybatdriver/core/providers/public_config_provider.dart';
import 'package:teybatdriver/core/services/auth_service.dart';
import 'package:teybatdriver/core/services/public_config_service.dart';
import 'package:teybatdriver/features/auth/screens/phone_screen.dart';
import 'package:teybatdriver/features/legal/screens/legal_screen.dart';

void main() {
  setUpAll(() {
    if (!AppConfig.isInitialized) {
      AppConfig.init(env: Environment.dev);
    }
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> pumpPhoneScreen(
    WidgetTester tester, {
    required _RecordingAuthService authService,
    required PublicAppConfig config,
  }) async {
    final authProvider = AuthProvider(authService: authService);
    final publicConfigProvider = PublicConfigProvider(
      service: _StaticPublicConfigService(config),
    );
    await publicConfigProvider.refresh();
    final localeProvider = LocaleProvider();

    final router = GoRouter(
      initialLocation: RouteConstants.phone,
      routes: [
        GoRoute(
          path: RouteConstants.phone,
          builder: (context, state) => const PhoneScreen(),
        ),
        GoRoute(
          path: RouteConstants.legal,
          builder: (context, state) => const LegalScreen(),
        ),
        GoRoute(
          path: RouteConstants.otp,
          builder: (context, state) => const Scaffold(body: Text('OTP Screen')),
        ),
      ],
    );

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<AuthProvider>.value(value: authProvider),
          ChangeNotifierProvider<PublicConfigProvider>.value(
            value: publicConfigProvider,
          ),
          ChangeNotifierProvider<LocaleProvider>.value(value: localeProvider),
        ],
        child: MaterialApp.router(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'password login requires checking the legal consent checkbox before submitting',
    (tester) async {
      final authService = _RecordingAuthService();
      await pumpPhoneScreen(
        tester,
        authService: authService,
        config: _passwordConfig,
      );

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), '6601234567');
      await tester.enterText(fields.at(1), 'secret-password');

      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();

      expect(authService.passwordLoginCalls, 0);
      expect(
        find.text(
          'Please accept the Terms of Service and Privacy Policy to continue.',
        ),
        findsOneWidget,
      );

      await tester.tap(find.byType(Checkbox));
      await tester.pumpAndSettle();

      expect(
        find.text(
          'Please accept the Terms of Service and Privacy Policy to continue.',
        ),
        findsNothing,
      );

      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();

      expect(authService.passwordLoginCalls, 1);
    },
  );

  testWidgets(
    'OTP login requires checking the legal consent checkbox before requesting OTP',
    (tester) async {
      final authService = _RecordingAuthService();
      await pumpPhoneScreen(
        tester,
        authService: authService,
        config: _otpConfig,
      );

      await tester.enterText(find.byType(TextFormField).first, '6601234567');

      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();

      expect(authService.otpRequestCalls, 0);
      expect(
        find.text(
          'Please accept the Terms of Service and Privacy Policy to continue.',
        ),
        findsOneWidget,
      );

      await tester.tap(find.byType(Checkbox));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();

      expect(authService.otpRequestCalls, 1);
      expect(find.text('OTP Screen'), findsOneWidget);
    },
  );

  testWidgets('tapping Privacy Policy link opens the in-app LegalScreen', (
    tester,
  ) async {
    final authService = _RecordingAuthService();
    await pumpPhoneScreen(
      tester,
      authService: authService,
      config: _passwordConfig,
    );

    await tester.tap(find.text('Privacy Policy'));
    await tester.pumpAndSettle();

    expect(find.byType(LegalScreen), findsOneWidget);
  });
}

const _passwordConfig = PublicAppConfig(
  otpEnabledRoles: [],
  passwordOnlyRoles: [AuthProvider.driverTargetRole],
  latestVersion: '1.0.19',
  minSupportedVersion: '1.0.0',
  forceUpdate: false,
  updateUrl: null,
  privacyUrl: '/privacy-policy/',
  termsUrl: '/terms-and-conditions/',
  supportUrl: '/support/',
);

const _otpConfig = PublicAppConfig(
  otpEnabledRoles: [AuthProvider.driverTargetRole],
  passwordOnlyRoles: [],
  latestVersion: '1.0.19',
  minSupportedVersion: '1.0.0',
  forceUpdate: false,
  updateUrl: null,
  privacyUrl: '/privacy-policy/',
  termsUrl: '/terms-and-conditions/',
  supportUrl: '/support/',
);

class _StaticPublicConfigService extends PublicConfigService {
  _StaticPublicConfigService(this.config);

  final PublicAppConfig config;

  @override
  Future<PublicAppConfig> fetch({required String currentVersion}) async {
    return config;
  }
}

class _RecordingAuthService extends AuthService {
  int passwordLoginCalls = 0;
  int otpRequestCalls = 0;

  @override
  Future<OtpVerifyResponse> loginWithPassword({
    required String phoneNumber,
    required String password,
  }) async {
    passwordLoginCalls++;
    return OtpVerifyResponse(
      accessToken: 'test-access-token',
      refreshToken: 'test-refresh-token',
      isNewUser: false,
      userId: '1',
    );
  }

  @override
  Future<OtpRequestResponse> requestOtp({
    required String phoneNumber,
    required String targetRole,
  }) async {
    otpRequestCalls++;
    return OtpRequestResponse(message: 'OTP sent');
  }
}
