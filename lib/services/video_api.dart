import 'package:http/http.dart' as http;
import 'package:flutterapp/pages/models/video.dart';

import 'package:flutterapp/utils/helper.dart';

Future<List<Video>> getVideosFromApi({VideoSort filter = VideoSort.id}) async {
  final url =
      'https://orangevalleycaa.org/api/videos/order/${filter.filterName()}';

  var response = await http.get(
    Uri.parse(url),
    headers: {"Accept": "application/json", "Content-Type": "application/json"},
  );
  if (response.statusCode == 200) {
    var jsonData = response.body;
    return videoFromJson(jsonData);
  } else {
    return [];
  }
}
