import 'dart:io';
import '../../domain/entities/card_customization.dart';
import '../../domain/repositories/card_customization_repository.dart';
import '../datasources/card_customization_local_datasource.dart';
import '../datasources/card_customization_remote_datasource.dart';
import '../models/card_customization_model.dart';

class CardCustomizationRepositoryImpl implements CardCustomizationRepository {
  final CardCustomizationLocalDataSource localDataSource;
  final CardCustomizationRemoteDataSource remoteDataSource;

  CardCustomizationRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<File?> pickImageFromGallery() async {
    return await localDataSource.pickImageFromGallery();
  }

  @override
  Future<List<String>> getPredefinedImages() async {
    return await localDataSource.getPredefinedImages();
  }

  @override
  Future<String> getRandomPredefinedImage() async {
    return await localDataSource.getRandomPredefinedImage();
  }

  @override
  Future<File> compressImage(File imageFile) async {
    return await localDataSource.compressImage(imageFile);
  }

  @override
  Future<bool> saveCardCustomization(CardCustomization customization) async {
    try {
      final model = CardCustomizationModel.fromEntity(customization);
      
      File? imageFile;
      
      // If using custom image, compress it first
      if (customization.useImage && customization.backgroundImagePath != null) {
        final originalFile = File(customization.backgroundImagePath!);
        if (await originalFile.exists()) {
          imageFile = await compressImage(originalFile);
        }
      }
      
      return await remoteDataSource.uploadCardCustomization(model, imageFile);
    } catch (e) {
      throw Exception('Failed to save card customization: $e');
    }
  }
} 