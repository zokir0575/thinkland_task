# Card Customization App

A Flutter application that allows users to customize payment card backgrounds with interactive features including image selection, color/gradient picker, zoom/drag functionality, blur effects, and cloud save capabilities.

## Features

### ✨ Card Customization
- **Interactive Card Preview**: Real-time preview of customizations with credit card layout
- **Background Options**: Choose between image or color/gradient backgrounds
- **Image Sources**: 
  - Select from predefined background images
  - Upload custom images from device gallery
- **Image Manipulation**: 
  - Pinch-to-zoom functionality (0.5x to 3x scale)
  - Drag to reposition images
  - Real-time preview of transformations

### 🎨 Visual Effects
- **Color Picker**: Solid color selection with pre-defined color palette
- **Gradient Support**: Linear gradient with start/end color selection
- **Blur Overlay**: Adjustable blur intensity (0-10 levels)
- **Exclusive Modes**: Switch between image and color backgrounds

### 💾 Data Management
- **Cloud Save**: Upload customizations to remote server (mocked)
- **Image Compression**: Automatic image optimization before upload
- **Multipart Upload**: Efficient file transfer with JSON metadata
- **Random Defaults**: Automatically selects random predefined image on app start

## Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── features/card_customization/
│   ├── domain/           # Business logic layer
│   │   ├── entities/     # Domain models
│   │   ├── repositories/ # Abstract contracts
│   │   └── usecases/     # Business use cases
│   ├── data/            # Data access layer
│   │   ├── datasources/ # Local & remote data sources
│   │   ├── models/      # Data models
│   │   └── repositories/ # Repository implementations
│   └── presentation/    # UI layer
│       ├── bloc/        # State management (BLoC pattern)
│       ├── pages/       # Screen widgets
│       └── widgets/     # Reusable UI components
├── core/               # Shared utilities
└── injection_container.dart # Dependency injection
```

### Design Patterns Used
- **BLoC Pattern**: For state management and business logic separation
- **Repository Pattern**: For data access abstraction
- **Dependency Injection**: For loose coupling and testability
- **Clean Architecture**: For maintainable and scalable code structure

## Dependencies

### Core Dependencies
- `flutter_bloc: ^8.1.3` - State management
- `equatable: ^2.0.5` - Value equality
- `image_picker: ^1.0.4` - Gallery/camera access
- `image: ^4.1.3` - Image processing and compression
- `flutter_colorpicker: ^1.0.3` - Color selection UI
- `http: ^1.1.0` - Basic HTTP client
- `dio: ^5.3.2` - Advanced HTTP client with multipart support

### Development Dependencies
- `flutter_test` - Unit testing framework
- `flutter_lints: ^5.0.0` - Code analysis and linting

## Getting Started

### Prerequisites
- Flutter SDK (>=3.7.2)
- Dart SDK
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd thinkland_task
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

### Permissions

#### Android (`android/app/src/main/AndroidManifest.xml`)
```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.CAMERA" />
```

#### iOS (`ios/Runner/Info.plist`)
```xml
<key>NSCameraUsageDescription</key>
<string>This app needs access to camera to take photos for card backgrounds</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>This app needs access to photo library to select card backgrounds</string>
```

## Usage

### Basic Workflow

1. **Launch App**: Opens with a randomly selected predefined background
2. **Choose Background Type**: Toggle between "Image" or "Color" mode
3. **Customize Background**:
   - **Image Mode**: Select predefined images or upload from gallery
   - **Color Mode**: Pick solid colors or create gradients
4. **Interactive Adjustments**:
   - Pinch to zoom images (0.5x - 3x)
   - Drag to reposition images
   - Adjust blur intensity (0-10)
5. **Save**: Upload customization to server with compressed images

### UI Components

#### Interactive Card Widget
- Real-time preview with credit card layout
- Gesture-based zoom and pan controls
- Blur overlay with backdrop filter
- Card details overlay (number, name, expiry)

#### Color/Gradient Picker
- Toggle between solid color and gradient modes
- Pre-defined color palettes
- Separate start/end color selection for gradients
- Live preview of selections

#### Predefined Images Grid
- 3-column grid layout
- Visual selection indicators
- Gradient placeholders (since actual images aren't included)
- Responsive design with proper aspect ratios

## API Integration

### Mock Endpoint
The app simulates API calls to `https://api.example.com/card-customization`

### Request Format
```typescript
// Multipart form data
{
  customization: string, // JSON string of CardCustomizationModel
  image?: File          // Compressed image file (if using custom image)
}
```

### JSON Structure
```json
{
  "backgroundImagePath": "string?",
  "predefinedImagePath": "string?", 
  "backgroundColor": "int?",
  "backgroundGradient": {
    "type": "linear",
    "colors": ["int[]"],
    "stops": "double[]?",
    "begin": {"x": "double", "y": "double"},
    "end": {"x": "double", "y": "double"}
  },
  "imageScale": "double",
  "imageOffsetX": "double",
  "imageOffsetY": "double", 
  "blurIntensity": "double",
  "useImage": "boolean"
}
```

## Testing

### Run Tests
```bash
flutter test
```

### Test Coverage
The clean architecture enables comprehensive testing:
- **Unit Tests**: Use cases, repositories, models
- **Widget Tests**: Individual UI components
- **Integration Tests**: Complete user workflows
- **BLoC Tests**: State management logic

## Performance Optimizations

### Image Handling
- **Compression**: Automatic JPEG compression (quality: 80)
- **Resizing**: Max dimensions 1920x1080
- **Memory Management**: Efficient file handling and disposal

### UI Performance
- **Lazy Loading**: Grid images loaded on demand
- **State Optimization**: Minimal rebuilds with BLoC
- **Gesture Debouncing**: Smooth zoom/pan interactions

## Customization

### Adding New Predefined Images
1. Add image files to `assets/images/predefined/`
2. Update `pubspec.yaml` assets section
3. Modify `CardCustomizationLocalDataSourceImpl.getPredefinedImages()`

### Extending Color Palettes
Modify the `availableColors` arrays in `ColorGradientPicker` widget.

### API Configuration
Update the endpoint URL in `CardCustomizationRemoteDataSourceImpl`.

## Known Limitations

1. **Predefined Images**: Currently using gradient placeholders instead of actual images
2. **API Mock**: Server integration is simulated (ready for real implementation)
3. **Platform Support**: Optimized for mobile platforms (iOS/Android)

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

For support and questions, please open an issue in the repository.

---

**Built with ❤️ using Flutter and Clean Architecture principles**
