import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class CardCustomization extends Equatable {
  final String? backgroundImagePath;
  final String? predefinedImagePath;
  final Color? backgroundColor;
  final Gradient? backgroundGradient;
  final double imageScale;
  final Offset imageOffset;
  final double blurIntensity;
  final bool useImage; // true for image, false for color/gradient

  const CardCustomization({
    this.backgroundImagePath,
    this.predefinedImagePath,
    this.backgroundColor,
    this.backgroundGradient,
    this.imageScale = 1.0,
    this.imageOffset = Offset.zero,
    this.blurIntensity = 0.0,
    this.useImage = true,
  });

  CardCustomization copyWith({
    String? backgroundImagePath,
    String? predefinedImagePath,
    Color? backgroundColor,
    Gradient? backgroundGradient,
    double? imageScale,
    Offset? imageOffset,
    double? blurIntensity,
    bool? useImage,
    bool clearBackgroundColor = false,
    bool clearBackgroundGradient = false,
  }) {
    return CardCustomization(
      backgroundImagePath: backgroundImagePath ?? this.backgroundImagePath,
      predefinedImagePath: predefinedImagePath ?? this.predefinedImagePath,
      backgroundColor: clearBackgroundColor ? null : (backgroundColor ?? this.backgroundColor),
      backgroundGradient: clearBackgroundGradient ? null : (backgroundGradient ?? this.backgroundGradient),
      imageScale: imageScale ?? this.imageScale,
      imageOffset: imageOffset ?? this.imageOffset,
      blurIntensity: blurIntensity ?? this.blurIntensity,
      useImage: useImage ?? this.useImage,
    );
  }

  @override
  List<Object?> get props => [
        backgroundImagePath,
        predefinedImagePath,
        backgroundColor,
        backgroundGradient,
        imageScale,
        imageOffset,
        blurIntensity,
        useImage,
      ];
} 