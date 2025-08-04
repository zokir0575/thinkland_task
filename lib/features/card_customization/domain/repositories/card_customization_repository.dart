import 'dart:io';
import '../entities/card_customization.dart';

abstract class CardCustomizationRepository {
  /// Pick an image from device gallery
  Future<File?> pickImageFromGallery();
  
  /// Get list of predefined background images
  Future<List<String>> getPredefinedImages();
  
  /// Get a random predefined image path
  Future<String> getRandomPredefinedImage();
  
  /// Save card customization to remote server
  Future<bool> saveCardCustomization(CardCustomization customization);
  
  /// Compress image file
  Future<File> compressImage(File imageFile);
} 