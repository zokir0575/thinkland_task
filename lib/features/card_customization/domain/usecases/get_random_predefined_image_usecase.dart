import '../repositories/card_customization_repository.dart';

class GetRandomPredefinedImageUsecase {
  final CardCustomizationRepository repository;

  GetRandomPredefinedImageUsecase(this.repository);

  Future<String> call() async {
    return await repository.getRandomPredefinedImage();
  }
} 