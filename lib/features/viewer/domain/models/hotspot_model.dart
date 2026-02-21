class HotspotModel {
  final String id;
  final String label;
  final String message;
  final int visibleFrameStart;
  final int visibleFrameEnd;
  final Map<int, HotspotPosition> framePositions; // Frame-specific positions
  final bool isVisible;

  HotspotModel({
    required this.id,
    required this.label,
    required this.message,
    required this.visibleFrameStart,
    required this.visibleFrameEnd,
    required this.framePositions,
    this.isVisible = false,
  });

  HotspotModel copyWith({
    String? id,
    String? label,
    String? message,
    int? visibleFrameStart,
    int? visibleFrameEnd,
    Map<int, HotspotPosition>? framePositions,
    bool? isVisible,
  }) {
    return HotspotModel(
      id: id ?? this.id,
      label: label ?? this.label,
      message: message ?? this.message,
      visibleFrameStart: visibleFrameStart ?? this.visibleFrameStart,
      visibleFrameEnd: visibleFrameEnd ?? this.visibleFrameEnd,
      framePositions: framePositions ?? this.framePositions,
      isVisible: isVisible ?? this.isVisible,
    );
  }

  bool shouldBeVisible(int currentFrame) {
    return currentFrame >= visibleFrameStart && currentFrame <= visibleFrameEnd;
  }

  // Get position for current frame with interpolation
  HotspotPosition getPositionForFrame(int currentFrame) {
    // If exact frame position exists, return it
    if (framePositions.containsKey(currentFrame)) {
      return framePositions[currentFrame]!;
    }

    // Find nearest frames with positions
    int? prevFrame;
    int? nextFrame;

    for (var frame in framePositions.keys) {
      if (frame < currentFrame && (prevFrame == null || frame > prevFrame)) {
        prevFrame = frame;
      }
      if (frame > currentFrame && (nextFrame == null || frame < nextFrame)) {
        nextFrame = frame;
      }
    }

    // Interpolate between frames
    if (prevFrame != null && nextFrame != null) {
      final prevPos = framePositions[prevFrame]!;
      final nextPos = framePositions[nextFrame]!;
      final t = (currentFrame - prevFrame) / (nextFrame - prevFrame);

      return HotspotPosition(
        x: prevPos.x + (nextPos.x - prevPos.x) * t,
        y: prevPos.y + (nextPos.y - prevPos.y) * t,
      );
    }

    // Use nearest available position
    if (prevFrame != null) return framePositions[prevFrame]!;
    if (nextFrame != null) return framePositions[nextFrame]!;

    // Fallback to first position
    return framePositions.values.first;
  }
}

class HotspotPosition {
  final double x;
  final double y;

  const HotspotPosition({required this.x, required this.y});
}
