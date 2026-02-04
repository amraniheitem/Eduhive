import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Video player widget with native controls and playback features
class VideoPlayerWidget extends StatefulWidget {
  final String videoUrl;
  final VoidCallback onComplete;

  const VideoPlayerWidget({
    super.key,
    required this.videoUrl,
    required this.onComplete,
  });

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  bool _isPlaying = false;
  bool _showControls = true;
  double _currentPosition = 0.0;
  final double _totalDuration = 100.0;
  double _playbackSpeed = 1.0;

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });
  }

  void _changePlaybackSpeed() {
    setState(() {
      if (_playbackSpeed == 1.0) {
        _playbackSpeed = 1.5;
      } else if (_playbackSpeed == 1.5) {
        _playbackSpeed = 2.0;
      } else {
        _playbackSpeed = 1.0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: _toggleControls,
      child: Container(
        width: double.infinity,
        height: 30.h,
        color: Colors.black,
        child: Stack(
          children: [
            // Video preview placeholder
            Center(
              child: CustomImageWidget(
                imageUrl:
                    "https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800",
                width: double.infinity,
                height: 30.h,
                fit: BoxFit.cover,
                semanticLabel:
                    "Educational video lesson preview showing a classroom setting with students learning",
              ),
            ),

            // Play/Pause overlay
            if (_showControls)
              Center(
                child: GestureDetector(
                  onTap: _togglePlayPause,
                  child: Container(
                    width: 15.w,
                    height: 15.w,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.6),
                      shape: BoxShape.circle,
                    ),
                    child: CustomIconWidget(
                      iconName: _isPlaying ? 'pause' : 'play_arrow',
                      color: Colors.white,
                      size: 8.w,
                    ),
                  ),
                ),
              ),

            // Bottom controls
            if (_showControls)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.8),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Progress bar
                      Row(
                        children: [
                          Text(
                            '${(_currentPosition / 60).floor()}:${(_currentPosition % 60).floor().toString().padLeft(2, '0')}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 2.w),
                          Expanded(
                            child: SliderTheme(
                              data: SliderThemeData(
                                trackHeight: 0.5.h,
                                thumbShape: RoundSliderThumbShape(
                                  enabledThumbRadius: 1.5.w,
                                ),
                                overlayShape: RoundSliderOverlayShape(
                                  overlayRadius: 3.w,
                                ),
                              ),
                              child: Slider(
                                value: _currentPosition,
                                max: _totalDuration,
                                onChanged: (value) {
                                  setState(() {
                                    _currentPosition = value;
                                  });
                                },
                                activeColor: theme.colorScheme.primary,
                                inactiveColor: Colors.white.withValues(
                                  alpha: 0.3,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            '${(_totalDuration / 60).floor()}:${(_totalDuration % 60).floor().toString().padLeft(2, '0')}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),

                      // Control buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                onPressed: _togglePlayPause,
                                icon: CustomIconWidget(
                                  iconName: _isPlaying ? 'pause' : 'play_arrow',
                                  color: Colors.white,
                                  size: 6.w,
                                ),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: CustomIconWidget(
                                  iconName: 'skip_next',
                                  color: Colors.white,
                                  size: 6.w,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: _changePlaybackSpeed,
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 2.w,
                                    vertical: 0.5.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    '${_playbackSpeed}x',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 2.w),
                              IconButton(
                                onPressed: () {},
                                icon: CustomIconWidget(
                                  iconName: 'fullscreen',
                                  color: Colors.white,
                                  size: 6.w,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
