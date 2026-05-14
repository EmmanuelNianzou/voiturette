import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:joy_commander/features/landing/presentation/pages/control.page.dart';
import 'package:joy_commander/features/landing/presentation/providers/constants.dart';
import 'package:joy_commander/helpers/utils.dart';
import 'package:lottie/lottie.dart';
import 'package:wifi_iot/wifi_iot.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:rxdart/rxdart.dart';

class HomePage extends StatefulWidget {
  static const String route = '/home';
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _connected = false;
  final BehaviorSubject<String> _ipCtrl = BehaviorSubject<String>();
  Stream<String> get ipStream => _ipCtrl.stream;
  Timer? _timer;

  void startUpdating() async {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) async {
      String? ip = await _getGwIP();
      bool isConnected = (ip != null && ip == LOCAL_IP);
      
      if (_connected != isConnected) {
        setState(() {
          _connected = isConnected;
        });
      }
      
      _ipCtrl.add(ip ?? '');
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ipCtrl.close();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    startUpdating();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _connected
          ? buildConnectedContent(context)
          : buildDisconnectedContent(context),
    );
  }

  Widget buildConnectionStatus(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: EdgeInsets.all(16.0.w),
        child: StreamBuilder<String>(
          stream: ipStream,
          builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
            String connectionStatus = 'Non connecté';
            IconData statusIcon = Icons.wifi_off;
            if (snapshot.hasData && snapshot.data == LOCAL_IP) {
              connectionStatus = 'Connecté';
              statusIcon = Icons.wifi;
            }
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(statusIcon,
                    color: Theme.of(context).colorScheme.secondary),
                SizedBox(width: 16.w),
                Text(
                  connectionStatus,
                  style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                        fontSize: 24.sp,
                      ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget buildConnectedContent(BuildContext context) {
    return Container(
      child: Stack(
        children: [
          buildConnectionStatus(context),
          Row(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 20.w),
                      child: Lottie.asset(
                        'assets/anims/success_wifi.json',
                        fit: BoxFit.contain,
                        height: 380.w,
                      ),
                    ),
                    ElevatedButton(
                      child: Text('Continuer', style: TextStyle(fontSize: 24.sp)),
                      onPressed: () async {
                        final wifiName = await _getWifiSSID() ?? 'Unknown';
                        final wifiIp = await _getWifiIPAddress() ?? '0.0.0.0';
                        GoRouter.of(Utils.mainNav.currentContext!).go(
                          ControlPage.route,
                          extra: {
                            'wifiName': wifiName,
                            'wifiIp': wifiIp,
                            'ipStream': ipStream,
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildDisconnectedContent(BuildContext context) {
    return Container(
      child: Stack(
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Lottie.asset(
                      'assets/anims/1701372156598.json',
                      fit: BoxFit.fill,
                      height: 506.w,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(32.0.w),
                      child: Lottie.asset(
                        'assets/anims/wifi_searching.json',
                        fit: BoxFit.contain,
                        height: 480.h,
                      ),
                    ),
                    Text(
                      "Connectez-vous au réseau ESP32Wifi",
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            color: Theme.of(context).colorScheme.secondary,
                            fontSize: 24.sp, 
                          ),
                    ),
                    SizedBox(height: 60.h), 
                    ElevatedButton(
                      child: Text('Se connecter', style: TextStyle(fontSize: 24.sp)),
                      onPressed: _connectToWifi,
                    ),
                  ],
                ),
              ),
            ],
          ),
          buildConnectionStatus(context),
        ],
      ),
    );
  }

  Future<String?> _getGwIP() async {
    final info = NetworkInfo();
    return info.getWifiGatewayIP();
  }

  Future<void> _connectToWifi({bool passive = false}) async {
    if (!passive) WiFiForIoTPlugin.setEnabled(true, shouldOpenSettings: true);
  }

  Future<String?> _getWifiSSID() async {
    return await WiFiForIoTPlugin.getSSID();
  }

  Future<String?> _getWifiIPAddress() async {
    final info = NetworkInfo();
    return await info.getWifiIP();
  }
}
