import 'package:flutter/material.dart';
import 'package:flutterapp/pages/details_page.dart';
import 'package:flutterapp/pages/models/video.dart';

//-----------------------------------------------------
//------------Widget affichant une GridView------------
//-----------------------------------------------------
class VideosGrid extends StatelessWidget {
  final List<Video> videos;

  const VideosGrid({super.key, required this.videos});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      children: [
        for (var video in videos)
          GestureDetector(
            //onTap: () => print('Video tapped: ${video.name}'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailsPage(video: video),
              ),
            ),
            child: _VideoTile(
              imageUrl: video.thumbnail ?? '', // fallback to empty string,
              title: video.name ?? 'No Title', // fallback to 'No Title'
            ),
          ),
      ],
    );
  }
}

//---------------------------------------------------------------------
//------------Widget représentant un élément de la GridView------------
//---------------------------------------------------------------------
class _VideoTile extends StatelessWidget {
  const _VideoTile({required this.imageUrl, required this.title});
  final String imageUrl, title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      // mettre de l'espace autour de chaque élément de la GridView
      padding: const EdgeInsets.all(10.0),
      child: Stack(
        children: [
          //----------Image----------
          Hero(
            tag: imageUrl, // pour l'animation entre 2 pages
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: ClipRRect(
                // Pour avoir des rebords arrondis dans le container
                borderRadius: BorderRadius.circular(8.0),
                child: Image.network(imageUrl, fit: BoxFit.cover),
              ),
            ),
          ),
          //----------Titre----------
          Align(
            // pour positionner, en bas au centre, dans la Stack
            alignment: Alignment.bottomCenter,
            child: Container(
              // on baisse l'opacité pour avoir un effet semi-transparent
              color: Colors.black.withOpacity(0.6),
              height: 35,
              child: Center(
                child: Text(
                  title, // passé en paramètre du constructeur
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
