import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/card_customization_bloc.dart';
import '../bloc/card_customization_event.dart';
import '../bloc/card_customization_state.dart';
import '../widgets/interactive_card_widget.dart';
import '../widgets/color_gradient_picker.dart';
import '../widgets/predefined_images_grid.dart';

class CardCustomizationPage extends StatelessWidget {
  const CardCustomizationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customize Card'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        actions: [
          BlocBuilder<CardCustomizationBloc, CardCustomizationState>(
            builder: (context, state) {
              if (state is CardCustomizationSaved) {
                return const Padding(
                  padding: EdgeInsets.only(right: 16.0),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green, size: 20),
                      SizedBox(width: 4),
                      Text(
                        'Saved',
                        style: TextStyle(color: Colors.green, fontSize: 12),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocConsumer<CardCustomizationBloc, CardCustomizationState>(
        listener: (context, state) {
          if (state is CardCustomizationSaved) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Card customization saved successfully! You can continue editing.'),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 3),
              ),
            );
            // Automatically transition back to editing mode after showing success message
            Future.delayed(const Duration(milliseconds: 500), () {
              context.read<CardCustomizationBloc>().add(const ContinueEditingAfterSave());
            });
          } else if (state is CardCustomizationError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: ${state.message}'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is CardCustomizationInitial) {
            context.read<CardCustomizationBloc>().add(const LoadInitialCardCustomization());
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CardCustomizationLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CardCustomizationError && state.customization == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    'Error: ${state.message}',
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<CardCustomizationBloc>().add(const LoadInitialCardCustomization());
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final customization = state is CardCustomizationLoaded
              ? state.customization
              : state is CardCustomizationSaving
                  ? state.customization
                  : state is CardCustomizationSaved
                      ? state.customization
                      : (state as CardCustomizationError).customization!;

          final predefinedImages = state is CardCustomizationLoaded
              ? state.predefinedImages
              : state is CardCustomizationSaving
                  ? state.predefinedImages
                  : state is CardCustomizationSaved
                      ? state.predefinedImages
                      : (state as CardCustomizationError).predefinedImages!;

          final isLoading = state is CardCustomizationSaving;
          final wasRecentlySaved = state is CardCustomizationSaved;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Card preview
                Center(
                  child: InteractiveCardWidget(
                    customization: customization,
                    onScaleChanged: (scale) {
                      context.read<CardCustomizationBloc>().add(UpdateImageScale(scale));
                    },
                    onOffsetChanged: (offset) {
                      context.read<CardCustomizationBloc>().add(UpdateImageOffset(offset));
                    },
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // Background type toggle
                Row(
                  children: [
                    const Text('Background Type:', style: TextStyle(fontWeight: FontWeight.w500)),
                    const SizedBox(width: 16),
                    ChoiceChip(
                      label: const Text('Image'),
                      selected: customization.useImage,
                      onSelected: (selected) {
                        if (selected) {
                          context.read<CardCustomizationBloc>().add(const ToggleBackgroundType(true));
                        }
                      },
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: const Text('Color'),
                      selected: !customization.useImage,
                      onSelected: (selected) {
                        if (selected) {
                          context.read<CardCustomizationBloc>().add(const ToggleBackgroundType(false));
                        }
                      },
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // Image section
                if (customization.useImage) ...[
                  _buildImageSection(context, customization, predefinedImages),
                  const SizedBox(height: 24),
                ],
                
                // Color section
                if (!customization.useImage) ...[
                  _buildColorSection(context, customization),
                  const SizedBox(height: 24),
                ],
                
                // Blur intensity slider
                _buildBlurSection(context, customization),
                
                const SizedBox(height: 32),
                
                // Save button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : () {
                      context.read<CardCustomizationBloc>().add(const SaveCardCustomization());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (wasRecentlySaved) ...[
                                const Icon(Icons.check, size: 20),
                                const SizedBox(width: 8),
                              ],
                              Text(
                                wasRecentlySaved ? 'Saved! Save Again?' : 'Save Card',
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildImageSection(BuildContext context, customization, List<String> predefinedImages) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image selection buttons
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  context.read<CardCustomizationBloc>().add(const PickImageFromGallery());
                },
                icon: const Icon(Icons.photo_library),
                label: const Text('Gallery'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[100],
                  foregroundColor: Colors.black87,
                ),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 16),
        
        // Predefined images grid
        PredefinedImagesGrid(
          predefinedImages: predefinedImages,
          selectedImagePath: customization.predefinedImagePath,
          onImageSelected: (imagePath) {
            context.read<CardCustomizationBloc>().add(SelectPredefinedImage(imagePath));
          },
        ),
      ],
    );
  }

  Widget _buildColorSection(BuildContext context, customization) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Background Color',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        
        ColorGradientPicker(
          initialColor: customization.backgroundColor,
          initialGradient: customization.backgroundGradient,
          onColorChanged: (color) {
            context.read<CardCustomizationBloc>().add(UpdateBackgroundColor(color));
          },
          onGradientChanged: (gradient) {
            context.read<CardCustomizationBloc>().add(UpdateBackgroundGradient(gradient));
          },
        ),
      ],
    );
  }

  Widget _buildBlurSection(BuildContext context, customization) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Blur Intensity',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '${customization.blurIntensity.toStringAsFixed(1)}',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        
        Slider(
          value: customization.blurIntensity,
          min: 0.0,
          max: 10.0,
          divisions: 20,
          onChanged: (value) {
            context.read<CardCustomizationBloc>().add(UpdateBlurIntensity(value));
          },
          activeColor: Colors.blue,
        ),
      ],
    );
  }
} 