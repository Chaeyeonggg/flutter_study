class WebtoonEpisodeModel {
  final String id, title, rating, date;

  // fromJson constructor 정의
  WebtoonEpisodeModel.fromJson(Map<String, dynamic> json)
    : title = json['title'],
      id = json['id'],
      date = json['date'],
      rating = json['rating'];
}
