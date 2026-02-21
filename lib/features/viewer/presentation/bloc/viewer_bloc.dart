import 'package:rxdart/rxdart.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/models/hotspot_model.dart';
import '../../domain/models/viewer_state.dart';

class ViewerBloc {
  // BehaviorSubject for state management (holds last value)
  final _stateController = BehaviorSubject<ViewerState>.seeded(
    ViewerState(hotspots: _initializeHotspots()),
  );

  // Public stream
  Stream<ViewerState> get stateStream => _stateController.stream;
  ViewerState get currentState => _stateController.value;

  // Initialize hotspots from constants
  static List<HotspotModel> _initializeHotspots() {
    return AppConstants.hotspots.values.map((config) {
      return HotspotModel(
        id: config.id,
        label: config.label,
        message: config.message,
        visibleFrameStart: config.visibleFrameStart,
        visibleFrameEnd: config.visibleFrameEnd,
        framePositions: config.framePositions,
      );
    }).toList();
  }

  // Update current frame and hotspot visibility
  void updateFrame(int frame) {
    final updatedHotspots = currentState.hotspots.map((hotspot) {
      return hotspot.copyWith(isVisible: hotspot.shouldBeVisible(frame));
    }).toList();

    _stateController.add(
      currentState.copyWith(currentFrame: frame, hotspots: updatedHotspots),
    );
  }

  // Set loading state
  void setLoading(bool isLoading) {
    _stateController.add(currentState.copyWith(isLoading: isLoading));
  }

  // Toggle dark mode
  void toggleDarkMode() {
    _stateController.add(
      currentState.copyWith(isDarkMode: !currentState.isDarkMode),
    );
  }

  // Dispose to prevent memory leaks
  void dispose() {
    _stateController.close();
  }
}
