import 'package:flutter/material.dart';
import 'package:flutterapp/pages/models/video.dart';
import 'package:flutterapp/utils/cionstants.dart';

//---------------------------------------------------------------------
//---------------Widget représentant la page de détails----------------
//---------------------------------------------------------------------
class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key, required this.video});
  final Video video;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(video.name ?? 'No Title'),
      ),
      body: Container(
        color: backgroundColor,
        height: double.infinity,
        child: _VideoDetail(video),
      ),
    );
  }
}

//---------------------------------------------------------------------
//---------------Widget affichant la liste des informations------------
//---------------------------------------------------------------------
class _VideoDetail extends StatelessWidget {
  const _VideoDetail(this.video);
  final Video video;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        //--- image du haut
        _DetailsPoster(posterUrl: video.thumbnail),
        //--- separation
        const SizedBox(height: 20),
        //--- description
        Padding(padding: const EdgeInsets.all(8.0), child: _getDescription()),
        //--- separation
        const SizedBox(height: 50),
        //--- affichage des mots
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: _DetailsKeywords(keywords: video.keywords),
        ),
      ],
    );
  }

  // Méthode retournant la description d'une vidéo
  Widget _getDescription() => Text(
    video.description ?? '',
    style: const TextStyle(
      fontSize: 22,
      color: Colors.white,
      fontFamily: 'CastoroCustom',
      fontStyle: FontStyle.italic,
    ),
  );
}

//---------------------------------------------------------------------
//------------Widget affichant l'image en grand d'une vidéo------------
//---------------------------------------------------------------------
class _DetailsPoster extends StatelessWidget {
  final posterUrl;
  const _DetailsPoster({this.posterUrl});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: posterUrl ?? '',
      child: SizedBox(
        width: double.infinity,
        height: 200,
        child: Image.network(posterUrl, fit: BoxFit.fitWidth),
      ),
    );
  }
}

//---------------------------------------------------------------------
//--------------Widget traitant les mots-clés de la vidéo--------------
//---------------------------------------------------------------------
class _DetailsKeywords extends StatelessWidget {
  final keywords;
  const _DetailsKeywords({this.keywords});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        children: [
          // Exemple de keywork renvoyé par l'api:
          // "air,France,French,outdoors,painting,plein,watercolor"
          for (var genre in keywords.split(','))
            Padding(
              padding: const EdgeInsets.all(3.0),
              child: Chip(label: Text(genre)),
            ),
        ],
      ),
    );
  }
}
