import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_joystick/flutter_joystick.dart';
import 'package:http/http.dart' as http;
import 'package:go_router/go_router.dart';
import 'package:joy_commander/features/landing/presentation/pages/home.page.dart';
import 'package:joy_commander/features/landing/presentation/providers/constants.dart';
import 'package:joy_commander/features/landing/presentation/widgets/icon_button.widget.dart';
import 'package:joy_commander/helpers/utils.dart';
import 'package:lottie/lottie.dart';

class ControlPage extends StatefulWidget {
  static const String route = '/control';
  final String wifiName;
  final String wifiIp;
  final Stream<String> ipStream;

  const ControlPage({
    super.key,
    required this.wifiName,
    required this.wifiIp,
    required this.ipStream,
  });

  @override
  State<ControlPage> createState() => _ControlPageState();
}

class _ControlPageState extends State<ControlPage> {
  double _rowWidth = 0;
  int _lastVertical = 0;
  int _lastHorizontal = 0;

  Future<void> _sendCommand(String endpoint) async {
    final url = Uri.parse("http://${LOCAL_IP}/$endpoint");
    try {
      await http.get(url);
    } catch (e) {
      print("Erreur lors de l'envoi de la commande: $e");
    }
  }

  void _activerKlaxon() {
    print("Commande klaxon activée");
    _sendCommand("klaxon");
  }

  void _allumerPhareAvant() {
    print("Commande phare avant activée");
    _sendCommand("phare_avant");
  }

  void _allumerPhareArriere() {
    print("Commande phare arrière activée");
    _sendCommand("phare_arriere");
  }

  void _onVerticalJoystickChanged(StickDragDetails details) {
    setState(() {
      _lastVertical = (details.y * 100).toInt();
      print(_lastVertical);
      _updateCombinedControl();
    });
  }

  void _onHorizontalJoystickChanged(StickDragDetails details) {
    setState(() {
      _lastHorizontal = (details.x * 100).toInt();
      print(_lastHorizontal);
      _updateCombinedControl();
    });
  }

  void _updateCombinedControl() {
    final String endpoint =
        "rouler?valJoystickTranslation=${_lastVertical}&valJoystickRotation=${_lastHorizontal}";
    _sendCommand(endpoint);
  }

  @override
  void didChangeDependencies() {
    _rowWidth = MediaQuery.of(context).size.width / 2;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<String>(
        stream: widget.ipStream,
        builder: (context, snapshot) {
          // if (!snapshot.hasData || snapshot.data != LOCAL_IP) {
          //   Future.microtask(() => GoRouter.of(Utils.mainNav.currentContext!).go(HomePage.route));
          //   return const SizedBox.shrink();
          // }
          return Scaffold(
            body: SafeArea(
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: EdgeInsets.all(16.0.w),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "Connecté au réseau : ${widget.wifiName}",
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium!
                                .copyWith(
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                  fontSize: 24.sp,
                                ),
                          ),
                          Text(
                            "Adresse IP : ${widget.wifiIp}",
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium!
                                .copyWith(
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                  fontSize: 24.sp,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 130.0.w),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            width: _rowWidth.w,
                            height: double.infinity,
                            alignment: Alignment.bottomCenter,
                            child: Transform.scale(
                              scale: 1.5.w,
                              child: Joystick(
                                includeInitialAnimation: false,
                                mode: JoystickMode.vertical,
                                base: JoystickBase(
                                  size: 240.w,
                                  mode: JoystickMode.vertical,
                                  decoration: JoystickBaseDecoration(
                                    color: Theme.of(context).colorScheme.primary,
                                    middleCircleColor:
                                        Theme.of(context).colorScheme.secondary,
                                    drawOuterCircle: false,
                                  ),
                                  arrowsDecoration: JoystickArrowsDecoration(
                                    color:
                                        Theme.of(context).colorScheme.background,
                                    enableAnimation: true,
                                  ),
                                ),
                                stick: JoystickStick(
                                  size: 75.w,
                                  decoration: JoystickStickDecoration(
                                    color:
                                        Theme.of(context).colorScheme.secondary,
                                  ),
                                ),
                                listener: _onVerticalJoystickChanged,
                              ),
                            ),
                          ),
                          Container(
                            width: _rowWidth.w,
                            height: double.infinity,
                            alignment: Alignment.bottomCenter,
                            child: Transform.scale(
                              scale: 1.5.w,
                              child: Joystick(
                                includeInitialAnimation: false,
                                mode: JoystickMode.horizontal,
                                base: JoystickBase(
                                  size: 240.w,
                                  mode: JoystickMode.horizontal,
                                  decoration: JoystickBaseDecoration(
                                    color: Theme.of(context).colorScheme.primary,
                                    middleCircleColor:
                                        Theme.of(context).colorScheme.secondary,
                                    drawOuterCircle: false,
                                  ),
                                  arrowsDecoration: JoystickArrowsDecoration(
                                    color:
                                        Theme.of(context).colorScheme.background,
                                    enableAnimation: true,
                                  ),
                                ),
                                stick: JoystickStick(
                                  size: 75.w,
                                  decoration: JoystickStickDecoration(
                                    color:
                                        Theme.of(context).colorScheme.secondary,
                                  ),
                                ),
                                listener: _onHorizontalJoystickChanged,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: EdgeInsets.all(30.0.w),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CircleIconButton(
                            icon: Icons.wb_twighlight,
                            onPressed: _allumerPhareArriere,
                          ),
                          SizedBox(width: 42.w),
                          CircleIconButton(
                            icon: Icons.volume_up,
                            onPressed: _activerKlaxon,
                          ),
                          SizedBox(width: 42.w),
                          CircleIconButton(
                            icon: Icons.lightbulb,
                            onPressed: _allumerPhareAvant,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: Lottie.asset(
                      'assets/anims/wait_joystick.json',
                      fit: BoxFit.contain,
                      height: 450.w,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
