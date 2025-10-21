package com.example.vnpt_hrm
import android.os.Bundle
import android.annotation.SuppressLint
import android.content.pm.PackageManager
import android.location.Location
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import com.google.android.gms.location.*
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val CHANNEL = "location_service"
    private lateinit var fusedLocationClient: FusedLocationProviderClient
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "getCurrentLocation" -> getCurrentLocation(result)
                else -> result.notImplemented()
            }
        }
    }
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        fusedLocationClient = LocationServices.getFusedLocationProviderClient(this)
    }
    @SuppressLint("MissingPermission")
    private fun getCurrentLocation(result: MethodChannel.Result) {
    if (ContextCompat.checkSelfPermission(this, android.Manifest.permission.ACCESS_FINE_LOCATION) != PackageManager.PERMISSION_GRANTED) {
        ActivityCompat.requestPermissions(this, arrayOf(android.Manifest.permission.ACCESS_FINE_LOCATION), 1)
        result.error("PERMISSION_DENIED", "Vui lòng cấp quyền truy cập vị trí", null)
        return
    }
    fusedLocationClient.lastLocation   
        .addOnSuccessListener { location: Location? ->
            if (location != null) {
                val locationMap = mapOf("latitude" to location.latitude, "longitude" to location.longitude)
                result.success(locationMap)
            } else {
                getFreshLocation(result)
            }
        }
        .addOnFailureListener { e ->
            result.error("LAST_LOCATION_ERROR", "Không lấy được vị trí gần nhất: ${e.message}", null)
        }
}
@SuppressLint("MissingPermission")
private fun getFreshLocation(result: MethodChannel.Result) {
    fusedLocationClient.getCurrentLocation(Priority.PRIORITY_HIGH_ACCURACY, null)
        .addOnSuccessListener { location: Location? ->
            if (location != null) {
                val locationMap = mapOf("latitude" to location.latitude, "longitude" to location.longitude)
                result.success(locationMap)
            } else {
                result.error("LOCATION_NULL", "Không lấy được vị trí mới", null)
            }
        }
        .addOnFailureListener { e ->
            result.error("LOCATION_ERROR", "Lỗi lấy vị trí: ${e.message}", null)
        }
}
}
