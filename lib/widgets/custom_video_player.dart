import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../constraints/icons.dart';

class CustomVideoPlayer extends StatefulWidget {
  const CustomVideoPlayer({super.key});
  @override
  State<CustomVideoPlayer> createState() => _CustomVideoPlayerState();
}

class _CustomVideoPlayerState extends State<CustomVideoPlayer> {
  late VideoPlayerController _controller;
  late YoutubePlayerController _youtubePlayerController;
  Widget? controls;
  @override
  void initState(){
    super.initState();
    
    _youtubePlayerController = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId(
        "https://www.youtube.com/watch?v=eCxbVKCRnE4",
      )!,
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: true,
      )
    );

    _controller = VideoPlayerController.networkUrl(
      Uri.parse(
        "https://raw.githubusercontent.com/indjec/Education-App/master/preview/preview.mov",
      ),
    )
      ..initialize().then((_){
      setState((){
        _controller;
      });
    })
      ..addListener((){
      if (_controller.value.isPlaying){
        controls = GestureDetector(
          onTap: (){
            setState(() {
              _controller.pause();
            });
          },
          child: Image.asset(icPause,height: 50,),
        );
      }
      else if(_controller.value.position.inMilliseconds - _controller.value.duration.inMilliseconds < 1){
        controls = GestureDetector(
          onTap: (){
            setState(() {
              _controller.play();
            });
          },
          child: Image.asset(icPlay,height: 50,),
        );
      }
      else{
        controls = Image.asset(icLearning,height: 50,);
      }
    });
  }
  @override
  void dispose() {
    _controller.dispose();
    _youtubePlayerController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    if (!_controller.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }
    return Column(
      children: [
        Stack(
          children: [
            AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: VideoPlayer(_controller),
            ),
            Positioned.fill(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  controls ?? Container(),
                ],
              ),
            ),
          ],
        ),
        YoutubePlayer(controller: _youtubePlayerController,showVideoProgressIndicator: true,)
      ],
    );
  }
}
