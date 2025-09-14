import 'package:flutter/material.dart';
import 'package:flutterapp/services/video_api.dart';
import 'package:flutterapp/utils/helper.dart';
import 'package:flutterapp/widgets/videos_grid.dart';

class HomePageWithFakeVideo extends StatelessWidget {
  const HomePageWithFakeVideo({super.key});

  @override
  Widget build(BuildContext context) {
    getVideosFromApi().then((value) => print(value.length));

    return Scaffold(
      appBar: AppBar(
        title: const Text("Orange Valley CAA"),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Container(
        color: Colors.black,
        child: VideosGrid(videos: getFakeVideos()),
      ),
    );
  }
}
