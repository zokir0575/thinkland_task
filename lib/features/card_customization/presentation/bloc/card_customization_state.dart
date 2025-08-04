import 'package:equatable/equatable.dart';
import '../../domain/entities/card_customization.dart';

abstract class CardCustomizationState extends Equatable {
  const CardCustomizationState();

  @override
  List<Object?> get props => [];
}

class CardCustomizationInitial extends CardCustomizationState {
  const CardCustomizationInitial();
}

class CardCustomizationLoading extends CardCustomizationState {
  const CardCustomizationLoading();
}

class CardCustomizationLoaded extends CardCustomizationState {
  final CardCustomization customization;
  final List<String> predefinedImages;

  const CardCustomizationLoaded({
    required this.customization,
    required this.predefinedImages,
  });

  @override
  List<Object?> get props => [customization, predefinedImages];

  CardCustomizationLoaded copyWith({
    CardCustomization? customization,
    List<String>? predefinedImages,
  }) {
    return CardCustomizationLoaded(
      customization: customization ?? this.customization,
      predefinedImages: predefinedImages ?? this.predefinedImages,
    );
  }
}

class CardCustomizationSaving extends CardCustomizationState {
  final CardCustomization customization;
  final List<String> predefinedImages;

  const CardCustomizationSaving({
    required this.customization,
    required this.predefinedImages,
  });

  @override
  List<Object?> get props => [customization, predefinedImages];
}

class CardCustomizationSaved extends CardCustomizationState {
  final CardCustomization customization;
  final List<String> predefinedImages;

  const CardCustomizationSaved({
    required this.customization,
    required this.predefinedImages,
  });

  @override
  List<Object?> get props => [customization, predefinedImages];
}

class CardCustomizationError extends CardCustomizationState {
  final String message;
  final CardCustomization? customization;
  final List<String>? predefinedImages;

  const CardCustomizationError({
    required this.message,
    this.customization,
    this.predefinedImages,
  });

  @override
  List<Object?> get props => [message, customization, predefinedImages];
} 