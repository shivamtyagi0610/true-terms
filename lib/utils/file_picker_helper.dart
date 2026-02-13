import 'package:file_picker/file_picker.dart';
import 'dart:io';
import 'package:flutter/material.dart';

class FilePickerHelper {
  static Future<File?> pickSinglePdf(BuildContext context) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf','png', 'jpg', 'jpeg'],
        allowMultiple: false,
      );

      if (result != null) {
        String? filePath = result.files.single.path;
        String fileName = result.files.single.name;

        if (filePath != null) {

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("$fileName has been selected"),
              duration: const Duration(seconds: 3),
            ),
          );

          print("Selected PDF: $fileName → $filePath");
          return File(filePath);
        }
      } else {
        // User ne cancel kiya
        print("No file selected");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("No file chosen. Tap again to select.")),
        );
      }
    } catch (e) {
      print("File picker error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    return null;
  }

  /// Agar future mein multiple PDF pick karna ho to yeh function use kar sakte ho
  static Future<List<File>?> pickMultiplePdfs(BuildContext context) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
        allowMultiple: true,
      );

      if (result != null && result.paths.isNotEmpty) {
        List<File> files = result.paths
            .whereType<String>()
            .map((path) => File(path))
            .toList();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("${files.length} PDF file   ${files.length == 1 ? '' : 's'} selected successfully!")),
        );

        return files;
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
    return null;
  }
}