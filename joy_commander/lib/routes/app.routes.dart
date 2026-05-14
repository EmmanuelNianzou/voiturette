import 'package:go_router/go_router.dart';
import 'package:joy_commander/features/intro/presentation/pages/splash.page.dart';
import 'package:joy_commander/features/landing/presentation/pages/control.page.dart';
import 'package:joy_commander/features/landing/presentation/pages/home.page.dart';
import 'package:joy_commander/helpers/utils.dart';

class AppRoutes {
  static final router = GoRouter(
      routerNeglect: true,
      initialLocation: SplashPage.route,
      navigatorKey: Utils.mainNav,
      routes: [
        GoRoute(
          parentNavigatorKey: Utils.mainNav,
          path: SplashPage.route,
          builder: (context, state) {
            return const SplashPage();
          },
        ),
        GoRoute(
          parentNavigatorKey: Utils.mainNav,
          path: HomePage.route,
          builder: (context, state) {
            return const HomePage();
          },
        ),
        GoRoute(
          parentNavigatorKey: Utils.mainNav,
          path: ControlPage.route,
          builder: (context, state) {
            final args = state.extra as Map<String,
                dynamic>?;
            return ControlPage(
              wifiName: args?['wifiName'] ?? 'DefaultWifi',
              wifiIp: args?['wifiIp'] ?? 'DefaultIp',
              ipStream: args?['ipStream'] ??
                  Stream<String>.empty(),
            );
          },
        ),
      ]);
}
