import 'dart:io';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image/image.dart' as img;

abstract class CardCustomizationLocalDataSource {
  Future<File?> pickImageFromGallery();
  Future<List<String>> getPredefinedImages();
  Future<String> getRandomPredefinedImage();
  Future<File> compressImage(File imageFile);
}

class CardCustomizationLocalDataSourceImpl implements CardCustomizationLocalDataSource {
  final ImagePicker imagePicker;

  CardCustomizationLocalDataSourceImpl({required this.imagePicker});

  @override
  Future<File?> pickImageFromGallery() async {
    try {
      final XFile? pickedFile = await imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );
      
      if (pickedFile != null) {
        return File(pickedFile.path);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to pick image: $e');
    }
  }

  @override
  Future<List<String>> getPredefinedImages() async {
    try {
      // Return gradient identifiers instead of image paths
      return [
        'gradient_purple_deep',
        'gradient_blue_indigo',
        'gradient_teal_green',
        'gradient_orange_red',
        'gradient_pink_purple',
      ];
    } catch (e) {
      throw Exception('Failed to load predefined images: $e');
    }
  }

  @override
  Future<String> getRandomPredefinedImage() async {
    try {
      final images = await getPredefinedImages();
      final random = Random();
      return images[random.nextInt(images.length)];
    } catch (e) {
      throw Exception('Failed to get random predefined image: $e');
    }
  }

  @override
  Future<File> compressImage(File imageFile) async {
    try {
      // Read the image
      final bytes = await imageFile.readAsBytes();
      final image = img.decodeImage(bytes);
      
      if (image == null) {
        throw Exception('Failed to decode image');
      }

      // Resize if too large
      final resized = image.width > 1920 || image.height > 1080
          ? img.copyResize(image, width: 1920, height: 1080)
          : image;

      // Compress as JPEG with quality 80
      final compressed = img.encodeJpg(resized, quality: 80);
      
      // Write to a new temporary file
      final compressedFile = File('${imageFile.path}_compressed.jpg');
      await compressedFile.writeAsBytes(compressed);
      
      return compressedFile;
    } catch (e) {
      throw Exception('Failed to compress image: $e');
    }
  }
} 