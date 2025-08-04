import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import '../../domain/entities/card_customization.dart';

class InteractiveCardWidget extends StatefulWidget {
  final CardCustomization customization;
  final Function(double)? onScaleChanged;
  final Function(Offset)? onOffsetChanged;

  const InteractiveCardWidget({
    super.key,
    required this.customization,
    this.onScaleChanged,
    this.onOffsetChanged,
  });

  @override
  State<InteractiveCardWidget> createState() => _InteractiveCardWidgetState();
}

class _InteractiveCardWidgetState extends State<InteractiveCardWidget> {
  late double _scale;
  late Offset _offset;
  double _baseScale = 1.0;
  
  @override
  void initState() {
    super.initState();
    _scale = widget.customization.imageScale;
    _offset = widget.customization.imageOffset;
  }

  @override
  void didUpdateWidget(InteractiveCardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.customization != widget.customization) {
      _scale = widget.customization.imageScale;
      _offset = widget.customization.imageOffset;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Background layer
            Positioned.fill(
              child: _buildBackground(),
            ),
            
            // Blur overlay
            if (widget.customization.blurIntensity > 0)
              Positioned.fill(
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: widget.customization.blurIntensity,
                    sigmaY: widget.customization.blurIntensity,
                  ),
                  child: Container(
                    color: Colors.transparent,
                  ),
                ),
              ),
            
            // Card content overlay
            Positioned.fill(
              child: _buildCardContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackground() {
    if (widget.customization.useImage) {
      return _buildImageBackground();
    } else {
      return _buildColorBackground();
    }
  }

  Widget _buildImageBackground() {
    if (widget.customization.backgroundImagePath != null) {
      // Custom image from gallery
      return _buildCustomImageWithGestures(
        Image.file(
          File(widget.customization.backgroundImagePath!),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
        ),
      );
    } else if (widget.customization.predefinedImagePath != null) {
      // Predefined gradient (not an actual image)
      return _buildCustomImageWithGestures(
        _buildPredefinedGradient(widget.customization.predefinedImagePath!),
      );
    } else {
      return _buildPlaceholder();
    }
  }

  Widget _buildCustomImageWithGestures(Widget child) {
    return GestureDetector(
      onScaleStart: (details) {
        _baseScale = _scale;
      },
      onScaleUpdate: (details) {
        setState(() {
          // Handle scaling
          _scale = (_baseScale * details.scale).clamp(0.5, 3.0);
          
          // Handle panning (translation) using focalPointDelta
          _offset = Offset(
            (_offset.dx + details.focalPointDelta.dx).clamp(-100, 100),
            (_offset.dy + details.focalPointDelta.dy).clamp(-100, 100),
          );
        });
      },
      onScaleEnd: (details) {
        // Notify parent of final values
        widget.onScaleChanged?.call(_scale);
        widget.onOffsetChanged?.call(_offset);
      },
      child: Transform.scale(
        scale: _scale,
        child: Transform.translate(
          offset: _offset,
          child: child,
        ),
      ),
    );
  }

  Widget _buildColorBackground() {
    // Debug logging
    debugPrint('Building color background - Gradient: ${widget.customization.backgroundGradient != null}, Color: ${widget.customization.backgroundColor}');
    
    if (widget.customization.backgroundGradient != null) {
      return Container(
        decoration: BoxDecoration(
          gradient: widget.customization.backgroundGradient,
        ),
      );
    } else if (widget.customization.backgroundColor != null) {
      return Container(
        color: widget.customization.backgroundColor,
      );
    } else {
      return Container(
        color: Colors.grey[300],
      );
    }
  }

  Widget _buildPlaceholder() {
    return Container(
      color: Colors.grey[300],
      child: const Center(
        child: Icon(
          Icons.image,
          size: 50,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _buildPredefinedGradient(String gradientId) {
    final gradientMap = {
      'gradient_purple_deep': const LinearGradient(
        colors: [Colors.purple, Colors.deepPurple],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      'gradient_blue_indigo': const LinearGradient(
        colors: [Colors.blue, Colors.indigo],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      'gradient_teal_green': const LinearGradient(
        colors: [Colors.teal, Colors.green],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      'gradient_orange_red': const LinearGradient(
        colors: [Colors.orange, Colors.red],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      'gradient_pink_purple': const LinearGradient(
        colors: [Colors.pink, Colors.purple],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    };

    return Container(
      decoration: BoxDecoration(
        gradient: gradientMap[gradientId] ?? gradientMap['gradient_purple_deep']!,
      ),
    );
  }

  Widget _buildCardContent() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          // Card number placeholder
          const Text(
            '**** **** **** 1234',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
              letterSpacing: 2,
              shadows: [
                Shadow(
                  color: Colors.black54,
                  offset: Offset(1, 1),
                  blurRadius: 2,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Cardholder name placeholder
          const Text(
            'JOHN DOE',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              shadows: [
                Shadow(
                  color: Colors.black54,
                  offset: Offset(1, 1),
                  blurRadius: 2,
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          // Expiry date placeholder
          const Text(
            '12/28',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              shadows: [
                Shadow(
                  color: Colors.black54,
                  offset: Offset(1, 1),
                  blurRadius: 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
} 