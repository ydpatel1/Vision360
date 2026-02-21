# 360° Product Viewer App

A professional Flutter application featuring a 360° interactive product viewer with dynamic hotspots, built using RxDart BLoC pattern.

## 🎯 Features

- **Two-Screen Architecture**
  - Portal Screen: Landing page with navigation
  - Viewer Screen: 360° interactive viewer with landscape lock

- **360° Image Viewer**
  - Smooth rotation with swipe gestures
  - 36+ frame car sequence support
  - Optimized image precaching

- **Dynamic Hotspots**
  - Frame-based visibility control
  - Smooth animations on appear/disappear
  - Interactive tap with SnackBar feedback
  - Stack-based overlay positioning

- **Advanced Features**
  - Zoom functionality via InteractiveViewer
  - Shimmer loading animation
  - Color/theme toggle
  - Responsive UI with flutter_screenutil
  - Automatic orientation management

## 🏗️ Architecture

### Clean Architecture with Feature-First Structure

```
lib/
├── main.dart                          # App entry point
├── core/                              # Core utilities
│   ├── constants/
│   │   └── app_constants.dart         # App-wide constants & configs
│   └── theme/
│       └── app_theme.dart             # Theme configuration
│
└── features/                          # Feature modules
    ├── portal/                        # Portal feature
    │   └── presentation/
    │       └── screens/
    │           └── portal_screen.dart # Landing screen
    │
    └── viewer/                        # 360 Viewer feature
        ├── domain/                    # Business logic layer
        │   └── models/
        │       ├── hotspot_model.dart # Hotspot entity
        │       └── viewer_state.dart  # State model
        │
        └── presentation/              # UI layer
            ├── bloc/
            │   └── viewer_bloc.dart   # RxDart BLoC
            ├── screens/
            │   └── viewer_screen.dart # Main viewer UI
            └── widgets/
                ├── hotspot_widget.dart    # Hotspot component
                └── loading_shimmer.dart   # Loading UI
```

### Architecture Principles

1. **Separation of Concerns**
   - Domain: Business logic and models
   - Presentation: UI and BLoC

2. **Feature-First Organization**
   - Each feature is self-contained
   - Easy to scale and maintain

3. **Reactive State Management**
   - RxDart BehaviorSubject for state
   - Stream-based UI updates
   - Proper disposal to prevent leaks

## 🔧 State Management: RxDart BLoC Pattern

### Why BehaviorSubject?

```dart
// BehaviorSubject holds the last emitted value
final _stateController = BehaviorSubject<ViewerState>.seeded(
  ViewerState(hotspots: _initializeHotspots()),
);
```

**Advantages over PublishSubject:**
- Provides immediate access to current state
- New listeners receive the last value
- Perfect for UI state management
- Supports synchronous state access

### BLoC Implementation

```dart
class ViewerBloc {
  // State stream
  final _stateController = BehaviorSubject<ViewerState>.seeded(...);
  
  Stream<ViewerState> get stateStream => _stateController.stream;
  ViewerState get currentState => _stateController.value;
  
  // State updates
  void updateFrame(int frame) {
    _stateController.add(currentState.copyWith(...));
  }
  
  // Memory leak prevention
  void dispose() {
    _stateController.close();
  }
}
```

### UI Integration

```dart
StreamBuilder(
  stream: _bloc.stateStream,
  builder: (context, snapshot) {
    final state = snapshot.data ?? _bloc.currentState;
    return Widget(...);
  },
)
```

## 🎨 Key Technical Implementations

### 1. Orientation Management

```dart
// Lock to landscape on init
await SystemChrome.setPreferredOrientations([
  DeviceOrientation.landscapeLeft,
  DeviceOrientation.landscapeRight,
]);

// Reset on dispose
await SystemChrome.setPreferredOrientations([
  DeviceOrientation.portraitUp,
  DeviceOrientation.portraitDown,
  DeviceOrientation.landscapeLeft,
  DeviceOrientation.landscapeRight,
]);
```

### 2. Image Precaching

```dart
for (int i = 0; i < AppConstants.totalFrames; i++) {
  final imageProvider = AssetImage('${AppConstants.carFramesPath}$i.jpg');
  await precacheImage(imageProvider, context);
  images.add(imageProvider);
}
```

### 3. Dynamic Hotspot Visibility

```dart
void updateFrame(int frame) {
  final updatedHotspots = currentState.hotspots.map((hotspot) {
    return hotspot.copyWith(
      isVisible: hotspot.shouldBeVisible(frame),
    );
  }).toList();
  
  _stateController.add(currentState.copyWith(
    currentFrame: frame,
    hotspots: updatedHotspots,
  ));
}
```

### 4. Responsive UI

```dart
// Initialize ScreenUtil
ScreenUtilInit(
  designSize: const Size(375, 812),
  builder: (context, child) => MaterialApp(...),
)

// Use responsive sizes
Text('Title', style: TextStyle(fontSize: 20.sp))
SizedBox(height: 16.h)
Container(width: 100.w)
```

### 5. Zoom Implementation

```dart
InteractiveViewer(
  transformationController: _transformationController,
  minScale: 1.0,
  maxScale: 3.0,
  child: ImageView360(...),
)
```

## 📦 Dependencies

```yaml
dependencies:
  rxdart: ^0.28.0              # Reactive state management
  imageview360: ^2.0.1         # 360° image viewer
  flutter_screenutil: ^5.9.3   # Responsive UI
  shimmer: ^3.0.0              # Loading animation
```

## 🚀 Setup Instructions

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Add Assets

Create the `assets/car_frames/` directory and add 36+ car images:

```
assets/
└── car_frames/
    ├── 0.jpg
    ├── 1.jpg
    ├── 2.jpg
    ...
    └── 35.jpg
```

**Image Requirements:**
- Format: JPG (recommended for size)
- Naming: Sequential numbers (0.jpg to 35.jpg)
- Resolution: 1920x1080 or similar (optimize for mobile)
- Total frames: 36 minimum (configurable in `app_constants.dart`)

**Tip:** Compress images to reduce app size while maintaining quality.

### 3. Run the App

```bash
flutter run
```

## 🎯 Hotspot Configuration

Edit `lib/core/constants/app_constants.dart`:

```dart
static const Map<String, HotspotConfig> hotspots = {
  'engine': HotspotConfig(
    id: 'engine',
    label: 'Engine Details',
    message: 'V8 Turbo Engine - 500HP',
    visibleFrameStart: 0,    // Appears from frame 0
    visibleFrameEnd: 9,      // Disappears after frame 9
    xPosition: 0.3,          // 30% from left
    yPosition: 0.4,          // 40% from top
  ),
  // Add more hotspots...
};
```

## 🔍 Performance Optimizations

1. **Image Precaching**: All frames loaded before display
2. **BehaviorSubject**: Efficient state management
3. **Const Constructors**: Reduced rebuilds
4. **Lazy Loading**: Shimmer during asset load
5. **Proper Disposal**: No memory leaks

## 🧪 Testing Recommendations

```bash
# Run tests
flutter test

# Check for memory leaks
flutter run --profile
# Use DevTools memory profiler
```

## 📱 Supported Platforms

- ✅ iOS
- ✅ Android
- ✅ Web (with limitations on orientation lock)
- ✅ Desktop (macOS, Windows, Linux)

## 🎓 Senior Developer Notes

### Memory Management
- Always dispose BLoC streams
- Use `BehaviorSubject.close()` in dispose
- Precache images to avoid repeated loading
- Use const constructors where possible

### State Management Best Practices
- BehaviorSubject over PublishSubject for UI state
- Immutable state models with copyWith
- Stream-based reactive updates
- Synchronous state access when needed

### Performance Tips
- Compress assets (use tools like TinyPNG)
- Optimize frame count vs quality trade-off
- Use `RepaintBoundary` for complex widgets
- Profile with DevTools regularly

### Code Quality
- Follow clean architecture principles
- Feature-first folder structure
- Proper error handling
- Comprehensive documentation

## 📄 License

MIT License - Feel free to use in your projects

## 🤝 Contributing

Contributions welcome! Please follow the existing architecture patterns.

---

**Built with ❤️ using Flutter & RxDart**
