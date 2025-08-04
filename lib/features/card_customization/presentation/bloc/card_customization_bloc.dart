import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/card_customization.dart';
import '../../domain/usecases/get_predefined_images_usecase.dart';
import '../../domain/usecases/get_random_predefined_image_usecase.dart';
import '../../domain/usecases/pick_image_usecase.dart';
import '../../domain/usecases/save_card_customization_usecase.dart';
import 'card_customization_event.dart';
import 'card_customization_state.dart';

class CardCustomizationBloc extends Bloc<CardCustomizationEvent, CardCustomizationState> {
  final GetPredefinedImagesUsecase getPredefinedImagesUsecase;
  final GetRandomPredefinedImageUsecase getRandomPredefinedImageUsecase;
  final PickImageUsecase pickImageUsecase;
  final SaveCardCustomizationUsecase saveCardCustomizationUsecase;

  CardCustomizationBloc({
    required this.getPredefinedImagesUsecase,
    required this.getRandomPredefinedImageUsecase,
    required this.pickImageUsecase,
    required this.saveCardCustomizationUsecase,
  }) : super(const CardCustomizationInitial()) {
    on<LoadInitialCardCustomization>(_onLoadInitialCardCustomization);
    on<PickImageFromGallery>(_onPickImageFromGallery);
    on<SelectPredefinedImage>(_onSelectPredefinedImage);
    on<UpdateImageScale>(_onUpdateImageScale);
    on<UpdateImageOffset>(_onUpdateImageOffset);
    on<UpdateBackgroundColor>(_onUpdateBackgroundColor);
    on<UpdateBackgroundGradient>(_onUpdateBackgroundGradient);
    on<UpdateBlurIntensity>(_onUpdateBlurIntensity);
    on<ToggleBackgroundType>(_onToggleBackgroundType);
    on<SaveCardCustomization>(_onSaveCardCustomization);
    on<ContinueEditingAfterSave>(_onContinueEditingAfterSave);
  }

  Future<void> _onLoadInitialCardCustomization(
    LoadInitialCardCustomization event,
    Emitter<CardCustomizationState> emit,
  ) async {
    try {
      emit(const CardCustomizationLoading());

      final predefinedImages = await getPredefinedImagesUsecase();
      final randomImage = await getRandomPredefinedImageUsecase();

      final initialCustomization = CardCustomization(
        predefinedImagePath: randomImage,
        useImage: true,
        imageScale: 1.0,
        imageOffset: Offset.zero,
        blurIntensity: 0.0,
      );

      emit(CardCustomizationLoaded(
        customization: initialCustomization,
        predefinedImages: predefinedImages,
      ));
    } catch (e) {
      emit(CardCustomizationError(message: e.toString()));
    }
  }

  Future<void> _onPickImageFromGallery(
    PickImageFromGallery event,
    Emitter<CardCustomizationState> emit,
  ) async {
    try {
      if (state is CardCustomizationLoaded) {
        final currentState = state as CardCustomizationLoaded;
        
        final File? pickedImage = await pickImageUsecase();
        
        if (pickedImage != null) {
          final updatedCustomization = currentState.customization.copyWith(
            backgroundImagePath: pickedImage.path,
            predefinedImagePath: null,
            useImage: true,
            clearBackgroundColor: true,
            clearBackgroundGradient: true,
          );

          emit(currentState.copyWith(customization: updatedCustomization));
        }
      }
    } catch (e) {
      final currentState = state as CardCustomizationLoaded;
      emit(CardCustomizationError(
        message: e.toString(),
        customization: currentState.customization,
        predefinedImages: currentState.predefinedImages,
      ));
    }
  }

  Future<void> _onSelectPredefinedImage(
    SelectPredefinedImage event,
    Emitter<CardCustomizationState> emit,
  ) async {
    if (state is CardCustomizationLoaded) {
      final currentState = state as CardCustomizationLoaded;
      
      final updatedCustomization = currentState.customization.copyWith(
        predefinedImagePath: event.imagePath,
        backgroundImagePath: null,
        useImage: true,
        clearBackgroundColor: true,
        clearBackgroundGradient: true,
      );

      emit(currentState.copyWith(customization: updatedCustomization));
    }
  }

  Future<void> _onUpdateImageScale(
    UpdateImageScale event,
    Emitter<CardCustomizationState> emit,
  ) async {
    if (state is CardCustomizationLoaded) {
      final currentState = state as CardCustomizationLoaded;
      
      final updatedCustomization = currentState.customization.copyWith(
        imageScale: event.scale,
      );

      emit(currentState.copyWith(customization: updatedCustomization));
    }
  }

  Future<void> _onUpdateImageOffset(
    UpdateImageOffset event,
    Emitter<CardCustomizationState> emit,
  ) async {
    if (state is CardCustomizationLoaded) {
      final currentState = state as CardCustomizationLoaded;
      
      final updatedCustomization = currentState.customization.copyWith(
        imageOffset: event.offset,
      );

      emit(currentState.copyWith(customization: updatedCustomization));
    }
  }

  Future<void> _onUpdateBackgroundColor(
    UpdateBackgroundColor event,
    Emitter<CardCustomizationState> emit,
  ) async {
    if (state is CardCustomizationLoaded) {
      final currentState = state as CardCustomizationLoaded;
      
      final updatedCustomization = currentState.customization.copyWith(
        backgroundColor: event.color,
        useImage: false,
        clearBackgroundGradient: true,
      );

      emit(currentState.copyWith(customization: updatedCustomization));
    }
  }

  Future<void> _onUpdateBackgroundGradient(
    UpdateBackgroundGradient event,
    Emitter<CardCustomizationState> emit,
  ) async {
    if (state is CardCustomizationLoaded) {
      final currentState = state as CardCustomizationLoaded;
      
      final updatedCustomization = currentState.customization.copyWith(
        backgroundGradient: event.gradient,
        useImage: false,
        clearBackgroundColor: true,
      );

      emit(currentState.copyWith(customization: updatedCustomization));
    }
  }

  Future<void> _onUpdateBlurIntensity(
    UpdateBlurIntensity event,
    Emitter<CardCustomizationState> emit,
  ) async {
    if (state is CardCustomizationLoaded) {
      final currentState = state as CardCustomizationLoaded;
      
      final updatedCustomization = currentState.customization.copyWith(
        blurIntensity: event.intensity,
      );

      emit(currentState.copyWith(customization: updatedCustomization));
    }
  }

  Future<void> _onToggleBackgroundType(
    ToggleBackgroundType event,
    Emitter<CardCustomizationState> emit,
  ) async {
    if (state is CardCustomizationLoaded) {
      final currentState = state as CardCustomizationLoaded;
      
      final updatedCustomization = currentState.customization.copyWith(
        useImage: event.useImage,
      );

      emit(currentState.copyWith(customization: updatedCustomization));
    }
  }

  Future<void> _onSaveCardCustomization(
    SaveCardCustomization event,
    Emitter<CardCustomizationState> emit,
  ) async {
    try {
      if (state is CardCustomizationLoaded) {
        final currentState = state as CardCustomizationLoaded;
        
        emit(CardCustomizationSaving(
          customization: currentState.customization,
          predefinedImages: currentState.predefinedImages,
        ));

        final success = await saveCardCustomizationUsecase(currentState.customization);

        if (success) {
          emit(CardCustomizationSaved(
            customization: currentState.customization,
            predefinedImages: currentState.predefinedImages,
          ));
        } else {
          emit(CardCustomizationError(
            message: 'Failed to save card customization',
            customization: currentState.customization,
            predefinedImages: currentState.predefinedImages,
          ));
        }
      }
    } catch (e) {
      final currentState = state as CardCustomizationLoaded;
      emit(CardCustomizationError(
        message: e.toString(),
        customization: currentState.customization,
        predefinedImages: currentState.predefinedImages,
      ));
    }
  }

  Future<void> _onContinueEditingAfterSave(
    ContinueEditingAfterSave event,
    Emitter<CardCustomizationState> emit,
  ) async {
    if (state is CardCustomizationSaved) {
      final currentState = state as CardCustomizationSaved;
      emit(CardCustomizationLoaded(
        customization: currentState.customization,
        predefinedImages: currentState.predefinedImages,
      ));
    }
  }
} 