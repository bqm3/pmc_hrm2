import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:salesoft_hrm/main.dart';
import 'package:salesoft_hrm/pages/login/login_page.dart';
import 'package:salesoft_hrm/API/repository/login_repository.dart';
import 'package:salesoft_hrm/resources/app_resource.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  static const MethodChannel _channel = MethodChannel('location_service');

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();
    _startTimer();
    _initializeAsync();
    // init();
  }

  Future<void> _initializeAsync() async {
    try {
      final result = await _channel
          .invokeMethod<Map<dynamic, dynamic>>('getCurrentLocation');
      if (result != null) {
        double latitude = result['latitude'] as double;
        double longitude = result['longitude'] as double;
        print("Vị trí hiện tại: Lat=$latitude, Lng=$longitude");
      }
    } on PlatformException catch (e) {
      print("Lỗi lấy vị trí: ${e.message}");
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startTimer() async {
    await Future.delayed(const Duration(seconds: 3));
    _checkLoginStatus();
  }

  void _checkLoginStatus() async {
    final authService = Get.find<AuthService>();
    final isLoggedIn = await authService.isLoggedIn();
    Get.offAll(() => LoginPage());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppResource.icBackground),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                FadeTransition(
                  opacity: _animation,
                  child: Image.asset(
                    AppResource.icPMC,
                    width: 200.w,
                    height: 200.w,
                    fit: BoxFit.contain,
                  ),
                ),
                ScaleTransition(
                  scale: _animation,
                  child: Text(
                    'HRM',
                    style: TextStyle(
                      fontFamily: 'Arimo',
                      color: Colors.white,
                      fontSize: 36.sp,
                      fontWeight: FontWeight.normal,
                      letterSpacing: 2.0,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
