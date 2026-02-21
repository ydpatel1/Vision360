import 'package:test_task/features/viewer/domain/models/hotspot_model.dart';

class AppConstants {
  // Asset paths
  static const String carFramesPath = 'assets/car_frames/';
  static const int totalFrames = 50;

  // Debug mode - set to true to enable position tracking
  static const bool debugMode = false;

  // Hotspot configurations with frame-specific positions
  // Use debug mode to tap on features and get accurate coordinates
  static final Map<String, HotspotConfig> hotspots = {
    'frontHeadlight': HotspotConfig(
      id: 'frontHeadlight',
      label: 'Front Headlight',
      message: 'Premium LED Matrix Headlights with Auto-Leveling',
      visibleFrameStart: 0,
      visibleFrameEnd: 7,
      framePositions: {
        0: HotspotPosition(x: 0.30, y: 0.68),
        1: HotspotPosition(x: 0.26, y: 0.66),
        2: HotspotPosition(x: 0.18, y: 0.66),
        3: HotspotPosition(x: 0.15, y: 0.66),
        4: HotspotPosition(x: 0.12, y: 0.63),
        5: HotspotPosition(x: 0.10, y: 0.63),
        6: HotspotPosition(x: 0.09, y: 0.59),
        7: HotspotPosition(x: 0.09, y: 0.58),
      },
    ),
    'frontHeadlight2': HotspotConfig(
      id: 'frontHeadlight',
      label: 'Front Headlight',
      message: 'Premium LED Matrix Headlights with Auto-Leveling',
      visibleFrameStart: 43,
      visibleFrameEnd: 49,
      framePositions: {
        43: HotspotPosition(x: 0.70, y: 0.65),
        44: HotspotPosition(x: 0.65, y: 0.69),
        45: HotspotPosition(x: 0.60, y: 0.70),
        46: HotspotPosition(x: 0.50, y: 0.70),
        47: HotspotPosition(x: 0.45, y: 0.70),
        48: HotspotPosition(x: 0.40, y: 0.70),
        49: HotspotPosition(x: 0.35, y: 0.70),
      },
    ),
    'rearLight': HotspotConfig(
      id: 'rearLight',
      label: 'Rear Light',
      message: 'LED Tail Lights with Dynamic Turn Signals',
      visibleFrameStart: 11,
      visibleFrameEnd: 26,
      framePositions: {
        11: HotspotPosition(x: 0.85, y: 0.60),
        12: HotspotPosition(x: 0.80, y: 0.61),
        13: HotspotPosition(x: 0.75, y: 0.62),
        14: HotspotPosition(x: 0.70, y: 0.63),
        15: HotspotPosition(x: 0.65, y: 0.64),
        16: HotspotPosition(x: 0.60, y: 0.64),
        17: HotspotPosition(x: 0.50, y: 0.64),
        18: HotspotPosition(x: 0.45, y: 0.64),
        19: HotspotPosition(x: 0.40, y: 0.63),
        20: HotspotPosition(x: 0.33, y: 0.63),
        21: HotspotPosition(x: 0.28, y: 0.62),
        22: HotspotPosition(x: 0.22, y: 0.61),
        23: HotspotPosition(x: 0.18, y: 0.59),
        24: HotspotPosition(x: 0.14, y: 0.57),
        25: HotspotPosition(x: 0.12, y: 0.55),
        26: HotspotPosition(x: 0.10, y: 0.54),
      },
    ),
  };
}

class HotspotConfig {
  final String id;
  final String label;
  final String message;
  final int visibleFrameStart;
  final int visibleFrameEnd;
  final Map<int, HotspotPosition> framePositions;

  const HotspotConfig({
    required this.id,
    required this.label,
    required this.message,
    required this.visibleFrameStart,
    required this.visibleFrameEnd,
    required this.framePositions,
  });
}
