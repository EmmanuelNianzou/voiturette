import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:joy_commander/features/landing/presentation/pages/home.page.dart';
import 'package:joy_commander/helpers/utils.dart';
import 'package:lottie/lottie.dart';

class SplashPage extends StatefulWidget {
  static const String route = '/splash';
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer splashTimer = Timer(Duration.zero, () {});
  Timer durationTimer = Timer(Duration.zero, () {});

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // Démarrer le timer pour naviguer après 4 secondes
    durationTimer = Timer(const Duration(seconds: 4), () {
      GoRouter.of(Utils.mainNav.currentContext!).go(HomePage.route);
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    if (splashTimer.isActive) {
      splashTimer.cancel();
    }

    if (durationTimer.isActive) {
      durationTimer.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          height: 200,
          width: 200,
          child: Lottie.asset(
            'assets/anims/joystick_light.json',
            fit: BoxFit.contain,
            onLoaded: (composition) {},
          ),
        ),
      ),
    );
  }
}
