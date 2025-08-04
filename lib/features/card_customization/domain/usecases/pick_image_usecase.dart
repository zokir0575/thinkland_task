import 'dart:io';
import '../repositories/card_customization_repository.dart';

class PickImageUsecase {
  final CardCustomizationRepository repository;

  PickImageUsecase(this.repository);

  Future<File?> call() async {
    return await repository.pickImageFromGallery();
  }
} 