import 'hotspot_model.dart';

class ViewerState {
  final int currentFrame;
  final List<HotspotModel> hotspots;
  final bool isLoading;
  final bool isDarkMode;

  ViewerState({
    this.currentFrame = 0,
    this.hotspots = const [],
    this.isLoading = true,
    this.isDarkMode = false,
  });

  ViewerState copyWith({
    int? currentFrame,
    List<HotspotModel>? hotspots,
    bool? isLoading,
    bool? isDarkMode,
  }) {
    return ViewerState(
      currentFrame: currentFrame ?? this.currentFrame,
      hotspots: hotspots ?? this.hotspots,
      isLoading: isLoading ?? this.isLoading,
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }
}
