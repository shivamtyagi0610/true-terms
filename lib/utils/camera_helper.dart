import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class CameraHelper {
  /// Phone ka native camera kholta hai aur ek photo leti hai
  static Future<File?> takePhoto(BuildContext context) async {
    try {
      final ImagePicker picker = ImagePicker();

      // Camera se photo capture karo
      final XFile? photo = await picker.pickImage(
        source: ImageSource.camera,      // ← yeh line camera kholti hai
        preferredCameraDevice: CameraDevice.rear,  // back camera default
        imageQuality: 85,                 // quality adjust kar sakte ho (0-100)
      );

      if (photo != null) {
        final File imageFile = File(photo.path);
        String fileName = photo.name;

        // Success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("$fileName captured successfully!"),
            duration: const Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.green,
          ),
        );

        print("Photo taken: $fileName → ${photo.path}");
        return imageFile;
      } else {
        // User ne cancel kiya
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Photo capture cancelled")),
        );
        return null;
      }
    } catch (e) {
      print("Camera error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error taking photo: $e")),
      );
      return null;
    }
  }
}