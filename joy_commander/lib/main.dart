import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:joy_commander/routes/app.routes.dart';
import 'package:joy_commander/styles/themes.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  SystemChrome.setPreferredOrientations(
          [DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight])
      .then((_) {
    runApp(const ProviderScope(
      child: JoystickCommande(),
    ));
  });
}

class JoystickCommande extends StatelessWidget {
  const JoystickCommande({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: Size(1080, 1920),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp.router(
            title: 'Joystick',
            theme: JoyCommanderTheme.light,
            darkTheme: JoyCommanderTheme.dark,
            themeMode: ThemeMode.system,
            debugShowCheckedModeBanner: false,
            routeInformationProvider: AppRoutes.router.routeInformationProvider,
            routeInformationParser: AppRoutes.router.routeInformationParser,
            routerDelegate: AppRoutes.router.routerDelegate,
          );
        });
  }
}
