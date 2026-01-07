class WebtoonModel {
  final String title, thumb, id;

  WebtoonModel.fromJson(Map<String, dynamic> json)
    : title = json['title'], // WebtoonModel의 title을 JSON의 title로 초기화
      thumb = json['thumb'],
      id = json['id'];
}
