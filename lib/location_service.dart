import 'package:flutter/services.dart';

class LocationService {
  static const MethodChannel _channel = MethodChannel('location_service');

  static Future<Map<String, double>?> getCurrentLocation() async {
    try {
      final result = await _channel
          .invokeMethod<Map<dynamic, dynamic>>('getCurrentLocation');
      if (result != null) {
        return {
          'latitude': result['latitude'] as double,
          'longitude': result['longitude'] as double,
        };
      }
    } on PlatformException catch (e) {
      print("Lỗi lấy vị trí: ${e.message}");
    }
    return null;
  }
}
