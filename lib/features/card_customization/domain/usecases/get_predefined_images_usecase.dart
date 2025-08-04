import '../repositories/card_customization_repository.dart';

class GetPredefinedImagesUsecase {
  final CardCustomizationRepository repository;

  GetPredefinedImagesUsecase(this.repository);

  Future<List<String>> call() async {
    return await repository.getPredefinedImages();
  }
} 