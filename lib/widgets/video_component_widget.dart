// lib/widgets/video_component_widget.dart
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../models/page_schema.dart';

class VideoComponentWidget extends StatefulWidget {
  final VideoComponentModel model;

  const VideoComponentWidget({super.key, required this.model});

  @override
  State<VideoComponentWidget> createState() => _VideoComponentWidgetState();
}

class _VideoComponentWidgetState extends State<VideoComponentWidget> {
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;

  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  Future<void> _initPlayer() async {
    final videoController = VideoPlayerController.network(widget.model.url);
    await videoController.initialize();
    final chewie = ChewieController(
      videoPlayerController: videoController,
      autoPlay: widget.model.autoPlay,
      looping: widget.model.loop,
      aspectRatio: videoController.value.aspectRatio == 0
          ? 16 / 9
          : videoController.value.aspectRatio,
    );
    setState(() {
      _videoController = videoController;
      _chewieController = chewie;
    });
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(widget.model.padding),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: widget.model.height,
          color: Colors.black,
          child: _chewieController == null
              ? const Center(
            child: CircularProgressIndicator(strokeWidth: 2),
          )
              : Chewie(controller: _chewieController!),
        ),
      ),
    );
  }
}
