import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class ColorGradientPicker extends StatefulWidget {
  final Color? initialColor;
  final Gradient? initialGradient;
  final Function(Color)? onColorChanged;
  final Function(Gradient)? onGradientChanged;

  const ColorGradientPicker({
    super.key,
    this.initialColor,
    this.initialGradient,
    this.onColorChanged,
    this.onGradientChanged,
  });

  @override
  State<ColorGradientPicker> createState() => _ColorGradientPickerState();
}

class _ColorGradientPickerState extends State<ColorGradientPicker> {
  bool _isGradientMode = false;
  Color _currentColor = Colors.blue;
  Color _gradientStartColor = Colors.blue;
  Color _gradientEndColor = Colors.purple;

  @override
  void initState() {
    super.initState();
    
    if (widget.initialColor != null) {
      _currentColor = widget.initialColor!;
      _isGradientMode = false;
    } else if (widget.initialGradient != null && widget.initialGradient is LinearGradient) {
      final gradient = widget.initialGradient as LinearGradient;
      if (gradient.colors.length >= 2) {
        _gradientStartColor = gradient.colors[0];
        _gradientEndColor = gradient.colors[1];
      }
      _isGradientMode = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Mode toggle
        Row(
          children: [
            const Text('Color Mode:', style: TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(width: 16),
            ChoiceChip(
              label: const Text('Solid'),
              selected: !_isGradientMode,
              onSelected: (selected) {
                if (selected) {
                  setState(() => _isGradientMode = false);
                  widget.onColorChanged?.call(_currentColor);
                }
              },
            ),
            const SizedBox(width: 8),
            ChoiceChip(
              label: const Text('Gradient'),
              selected: _isGradientMode,
              onSelected: (selected) {
                if (selected) {
                  setState(() => _isGradientMode = true);
                  _updateGradient();
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        // Color picker based on mode
        if (!_isGradientMode) ...[
          _buildSolidColorPicker(),
        ] else ...[
          _buildGradientColorPicker(),
        ],
      ],
    );
  }

  Widget _buildSolidColorPicker() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          // Color preview
          Container(
            width: double.infinity,
            height: 50,
            decoration: BoxDecoration(
              color: _currentColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
          ),
          const SizedBox(height: 16),
          
          // Color picker
          BlockPicker(
            pickerColor: _currentColor,
            onColorChanged: (color) {
              setState(() => _currentColor = color);
              widget.onColorChanged?.call(color);
            },
            availableColors: const [
              Colors.red,
              Colors.pink,
              Colors.purple,
              Colors.deepPurple,
              Colors.indigo,
              Colors.blue,
              Colors.lightBlue,
              Colors.cyan,
              Colors.teal,
              Colors.green,
              Colors.lightGreen,
              Colors.lime,
              Colors.yellow,
              Colors.amber,
              Colors.orange,
              Colors.deepOrange,
              Colors.brown,
              Colors.grey,
              Colors.blueGrey,
              Colors.black,
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGradientColorPicker() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          // Gradient preview
          Container(
            width: double.infinity,
            height: 50,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [_gradientStartColor, _gradientEndColor],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
          ),
          const SizedBox(height: 16),
          
          // Start color picker
          const Text('Start Color:', style: TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          BlockPicker(
            pickerColor: _gradientStartColor,
            onColorChanged: (color) {
              setState(() => _gradientStartColor = color);
              _updateGradient();
            },
            availableColors: const [
              Colors.red,
              Colors.pink,
              Colors.purple,
              Colors.deepPurple,
              Colors.indigo,
              Colors.blue,
              Colors.lightBlue,
              Colors.cyan,
              Colors.teal,
               Colors.green,
            ],
          ),
          const SizedBox(height: 16),
          
          // End color picker
          const Text('End Color:', style: TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          BlockPicker(
            pickerColor: _gradientEndColor,
            onColorChanged: (color) {
              setState(() => _gradientEndColor = color);
              _updateGradient();
            },
            availableColors: const [
              Colors.lightGreen,
              Colors.lime,
              Colors.yellow,
              Colors.amber,
              Colors.orange,
              Colors.deepOrange,
              Colors.brown,
              Colors.grey,
              Colors.blueGrey,
              Colors.black,
            ],
          ),
        ],
      ),
    );
  }

  void _updateGradient() {
    final gradient = LinearGradient(
      colors: [_gradientStartColor, _gradientEndColor],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );
    widget.onGradientChanged?.call(gradient);
  }
} 