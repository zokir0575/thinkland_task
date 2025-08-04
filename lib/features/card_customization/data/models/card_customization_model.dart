import 'dart:convert';
import 'package:flutter/material.dart';
import '../../domain/entities/card_customization.dart';

class CardCustomizationModel extends CardCustomization {
  const CardCustomizationModel({
    super.backgroundImagePath,
    super.predefinedImagePath,
    super.backgroundColor,
    super.backgroundGradient,
    super.imageScale,
    super.imageOffset,
    super.blurIntensity,
    super.useImage,
  });

  factory CardCustomizationModel.fromEntity(CardCustomization entity) {
    return CardCustomizationModel(
      backgroundImagePath: entity.backgroundImagePath,
      predefinedImagePath: entity.predefinedImagePath,
      backgroundColor: entity.backgroundColor,
      backgroundGradient: entity.backgroundGradient,
      imageScale: entity.imageScale,
      imageOffset: entity.imageOffset,
      blurIntensity: entity.blurIntensity,
      useImage: entity.useImage,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'backgroundImagePath': backgroundImagePath,
      'predefinedImagePath': predefinedImagePath,
      'backgroundColor': backgroundColor?.value,
      'backgroundGradient': _gradientToJson(backgroundGradient),
      'imageScale': imageScale,
      'imageOffsetX': imageOffset.dx,
      'imageOffsetY': imageOffset.dy,
      'blurIntensity': blurIntensity,
      'useImage': useImage,
    };
  }

  factory CardCustomizationModel.fromJson(Map<String, dynamic> json) {
    return CardCustomizationModel(
      backgroundImagePath: json['backgroundImagePath'],
      predefinedImagePath: json['predefinedImagePath'],
      backgroundColor: json['backgroundColor'] != null 
          ? Color(json['backgroundColor']) 
          : null,
      backgroundGradient: _gradientFromJson(json['backgroundGradient']),
      imageScale: json['imageScale']?.toDouble() ?? 1.0,
      imageOffset: Offset(
        json['imageOffsetX']?.toDouble() ?? 0.0,
        json['imageOffsetY']?.toDouble() ?? 0.0,
      ),
      blurIntensity: json['blurIntensity']?.toDouble() ?? 0.0,
      useImage: json['useImage'] ?? true,
    );
  }

  static Map<String, dynamic>? _gradientToJson(Gradient? gradient) {
    if (gradient == null) return null;
    
    if (gradient is LinearGradient) {
      // Convert AlignmentGeometry to Alignment for serialization
      final begin = gradient.begin as Alignment;
      final end = gradient.end as Alignment;
      
      return {
        'type': 'linear',
        'colors': gradient.colors.map((c) => c.value).toList(),
        'stops': gradient.stops,
        'begin': {
          'x': begin.x,
          'y': begin.y,
        },
        'end': {
          'x': end.x,
          'y': end.y,
        },
      };
    }
    
    return null;
  }

  static Gradient? _gradientFromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    
    if (json['type'] == 'linear') {
      final colors = (json['colors'] as List<dynamic>)
          .map((c) => Color(c as int))
          .toList();
      final stops = json['stops'] != null 
          ? (json['stops'] as List<dynamic>).map((s) => s as double).toList()
          : null;
      
      return LinearGradient(
        colors: colors,
        stops: stops,
        begin: Alignment(
          (json['begin']['x'] as num).toDouble(),
          (json['begin']['y'] as num).toDouble(),
        ),
        end: Alignment(
          (json['end']['x'] as num).toDouble(),
          (json['end']['y'] as num).toDouble(),
        ),
      );
    }
    
    return null;
  }
} 