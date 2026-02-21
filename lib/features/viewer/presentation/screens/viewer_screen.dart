import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:imageview360/imageview360.dart';
import '../../../../core/constants/app_constants.dart';
import '../bloc/viewer_bloc.dart';
import '../widgets/hotspot_widget.dart';
import '../widgets/loading_shimmer.dart';

class ViewerScreen extends StatefulWidget {
  const ViewerScreen({super.key});

  @override
  State<ViewerScreen> createState() => _ViewerScreenState();
}

class _ViewerScreenState extends State<ViewerScreen> {
  late ViewerBloc _bloc;
  List<ImageProvider> _imageList = [];
  bool _imagesLoaded = false;
  bool _isInitialized = false;
  final TransformationController _transformationController =
      TransformationController();

  @override
  void initState() {
    super.initState();
    _bloc = ViewerBloc();
    _lockOrientation();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      _isInitialized = true;
      _loadImages();
    }
  }

  Future<void> _lockOrientation() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  Future<void> _loadImages() async {
    final List<ImageProvider> images = [];

    // Generate image paths (frames are named 0.png, 1.png, etc.)
    for (int i = 0; i < AppConstants.totalFrames; i++) {
      final imagePath = '${AppConstants.carFramesPath}$i.png';
      final imageProvider = AssetImage(imagePath);

      // Precache images for better performance
      await precacheImage(imageProvider, context);
      images.add(imageProvider);
    }

    if (mounted) {
      setState(() {
        _imageList = images;
        _imagesLoaded = true;
      });
      _bloc.setLoading(false);
    }
  }

  void _onFrameChange(int? frame) {
    if (frame != null) {
      _bloc.updateFrame(frame);
    }
  }

  void _showHotspotInfo(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  void dispose() {
    _resetOrientation();
    _bloc.dispose();
    _transformationController.dispose();
    super.dispose();
  }

  Future<void> _resetOrientation() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 1200.w),
          child: StreamBuilder(
            stream: _bloc.stateStream,
            builder: (context, snapshot) {
              final state = snapshot.data ?? _bloc.currentState;

              return SingleChildScrollView(
                child: GestureDetector(
                  onTapDown: AppConstants.debugMode
                      ? (details) {
                          final x =
                              details.localPosition.dx /
                              MediaQuery.of(context).size.width;
                          final y =
                              details.localPosition.dy /
                              MediaQuery.of(context).size.height;
                          print(
                            '🎯 Frame ${state.currentFrame}: HotspotPosition(x: ${x.toStringAsFixed(2)}, y: ${y.toStringAsFixed(2)}),',
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Frame ${state.currentFrame}: x: ${x.toStringAsFixed(2)}, y: ${y.toStringAsFixed(2)}',
                              ),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        }
                      : null,
                  child: Stack(
                    children: [
                      // Main 360 Viewer with Zoom
                      if (_imagesLoaded)
                        InteractiveViewer(
                          transformationController: _transformationController,
                          minScale: 1.0,
                          maxScale: 3.0,
                          child: Center(
                            child: ImageView360(
                              key: const Key('360_viewer'),
                              imageList: _imageList,
                              autoRotate: false,
                              rotationCount: 1,
                              rotationDirection: RotationDirection.clockwise,
                              frameChangeDuration: const Duration(
                                milliseconds: 50,
                              ),
                              swipeSensitivity: 2,
                              allowSwipeToRotate: true,
                              onImageIndexChanged: _onFrameChange,
                            ),
                          ),
                        ),

                      // Loading Shimmer
                      if (state.isLoading) const LoadingShimmer(),

                      // Hotspots Overlay
                      if (!state.isLoading)
                        ...state.hotspots.map((hotspot) {
                          return HotspotWidget(
                            hotspot: hotspot,
                            currentFrame: state.currentFrame,
                            onTap: () => _showHotspotInfo(hotspot.message),
                          );
                        }),

                      // Top Controls
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: SafeArea(
                          child: Padding(
                            padding: EdgeInsets.all(16.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Back Button
                                IconButton(
                                  onPressed: () => Navigator.pop(context),
                                  icon: Icon(
                                    Icons.arrow_back,
                                    color: Colors.white,
                                    size: 16.w,
                                  ),
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.black.withValues(
                                      alpha: 0.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Debug Frame Counter
                      if (AppConstants.debugMode)
                        Positioned(
                          bottom: 20,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red.withValues(alpha: 0.8),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'DEBUG - Frame: ${state.currentFrame}\nTap to get coordinates',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
