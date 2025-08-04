import '../entities/card_customization.dart';
import '../repositories/card_customization_repository.dart';

class SaveCardCustomizationUsecase {
  final CardCustomizationRepository repository;

  SaveCardCustomizationUsecase(this.repository);

  Future<bool> call(CardCustomization customization) async {
    return await repository.saveCardCustomization(customization);
  }
} 