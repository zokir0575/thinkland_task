import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import '../models/card_customization_model.dart';

abstract class CardCustomizationRemoteDataSource {
  Future<bool> uploadCardCustomization(CardCustomizationModel model, File? imageFile);
}

class CardCustomizationRemoteDataSourceImpl implements CardCustomizationRemoteDataSource {
  final Dio dio;

  CardCustomizationRemoteDataSourceImpl({required this.dio});

  @override
  Future<bool> uploadCardCustomization(CardCustomizationModel model, File? imageFile) async {
    try {
      // Mock API endpoint
      const String endpoint = 'https://api.example.com/card-customization';
      
      FormData formData = FormData();
      
      // Add the customization data as JSON
      formData.fields.add(MapEntry('customization', jsonEncode(model.toJson())));
      
      // Add image file if present
      if (imageFile != null) {
        formData.files.add(MapEntry(
          'image',
          await MultipartFile.fromFile(
            imageFile.path,
            filename: 'card_background.jpg',
          ),
        ));
      }

      // Mock successful response
      // In real implementation, uncomment the line below:
      // final response = await dio.post(endpoint, data: formData);
      
      // Mock delay to simulate network request
      await Future.delayed(const Duration(seconds: 2));
      
      // Mock successful response
      return true;
      
      // In real implementation:
      // return response.statusCode == 200;
    } catch (e) {
      throw Exception('Failed to upload card customization: $e');
    }
  }
} 