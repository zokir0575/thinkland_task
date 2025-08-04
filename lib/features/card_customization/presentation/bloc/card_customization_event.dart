import 'dart:io';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

abstract class CardCustomizationEvent extends Equatable {
  const CardCustomizationEvent();

  @override
  List<Object?> get props => [];
}

class LoadInitialCardCustomization extends CardCustomizationEvent {
  const LoadInitialCardCustomization();
}

class PickImageFromGallery extends CardCustomizationEvent {
  const PickImageFromGallery();
}

class SelectPredefinedImage extends CardCustomizationEvent {
  final String imagePath;

  const SelectPredefinedImage(this.imagePath);

  @override
  List<Object?> get props => [imagePath];
}

class UpdateImageScale extends CardCustomizationEvent {
  final double scale;

  const UpdateImageScale(this.scale);

  @override
  List<Object?> get props => [scale];
}

class UpdateImageOffset extends CardCustomizationEvent {
  final Offset offset;

  const UpdateImageOffset(this.offset);

  @override
  List<Object?> get props => [offset];
}

class UpdateBackgroundColor extends CardCustomizationEvent {
  final Color color;

  const UpdateBackgroundColor(this.color);

  @override
  List<Object?> get props => [color];
}

class UpdateBackgroundGradient extends CardCustomizationEvent {
  final Gradient gradient;

  const UpdateBackgroundGradient(this.gradient);

  @override
  List<Object?> get props => [gradient];
}

class UpdateBlurIntensity extends CardCustomizationEvent {
  final double intensity;

  const UpdateBlurIntensity(this.intensity);

  @override
  List<Object?> get props => [intensity];
}

class ToggleBackgroundType extends CardCustomizationEvent {
  final bool useImage;

  const ToggleBackgroundType(this.useImage);

  @override
  List<Object?> get props => [useImage];
}

class SaveCardCustomization extends CardCustomizationEvent {
  const SaveCardCustomization();
}

class ContinueEditingAfterSave extends CardCustomizationEvent {
  const ContinueEditingAfterSave();
} 