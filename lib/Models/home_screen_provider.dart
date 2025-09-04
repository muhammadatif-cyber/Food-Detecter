import 'dart:math';

import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

class HomeScreenProvider with ChangeNotifier {
  String? _dayselected;
  String? get dayselected => _dayselected;

  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isCameraInitialized = false;

  bool get isCameraInitialized => _isCameraInitialized;
  CameraController? get cameraController => _cameraController;

  /// Select the weekday
  void dayselecting(String weekday) {
    _dayselected = weekday;
    notifyListeners();
  }

  /// Initialize the camera
  Future<void> initializeCamera() async {
    try {
      _cameras = await availableCameras();
      _cameraController = CameraController(_cameras![0], ResolutionPreset.high);
      await _cameraController!.initialize();
      _isCameraInitialized = true;
      notifyListeners();
    } catch (e) {
      debugPrint("Camera initialization error: $e");
    }
  }

  /// Capture the image but don't save it
  Future<void> captureImage(BuildContext context) async {
    try {
      if (_cameraController != null && _cameraController!.value.isInitialized) {
        await _cameraController!.takePicture();

        //// generate the random number

        final random = Random();
        final result = <String, int>{
          "protein": random.nextInt(100),
          "carbons": random.nextInt(100),
          "fats": random.nextInt(100),
          
        };
        Navigator.pop(context, result); // Return to HomeScreen
      }
    } catch (e) {
      debugPrint("Error capturing image: $e");
    }
  }

  /// Dispose camera resources
  Future<void> disposeCamera() async {
    _cameraController?.dispose();
    _cameraController = null;
    _isCameraInitialized = false;
    notifyListeners();
  }
}
