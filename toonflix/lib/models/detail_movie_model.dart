import 'dart:convert';

/// 개별 영화 상세 정보를 나타내는 모델
class DetailMovieModel {
  final String title;
  final String overview;
  final String? backdropPath; // 포스터 대신 배경 이미지 경로를 사용할 수도 있습니다.
  final double voteAverage;
  final String releaseDate;
  final int runtime;
  final List<String> genres; // 장르 목록은 이름(String)으로 받습니다.

  DetailMovieModel({
    required this.title,
    required this.overview,
    this.backdropPath,
    required this.voteAverage,
    required this.releaseDate,
    required this.runtime,
    required this.genres,
  });

  /// JSON Map에서 DetailMovieModel 객체를 생성하는 팩토리 메서드
  factory DetailMovieModel.fromJson(Map<String, dynamic> json) {
    // 장르 배열 처리: 각 장르 객체에서 'name' 필드만 추출하여 List<String>을 만듭니다.
    List<dynamic> genresJson = json['genres'] ?? [];
    List<String> parsedGenres = genresJson
        .map((genre) => (genre['name'] as String?) ?? '')
        .toList();

    return DetailMovieModel(
      title: json['title'] ?? '',
      overview: json['overview'] ?? 'No overview available.',
      backdropPath: json['backdrop_path'],
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      releaseDate: json['release_date'] ?? '',
      runtime: json['runtime'] ?? 0,
      genres: parsedGenres,
    );
  }

  // 선택 사항: JSON String에서 객체를 생성하는 메서드
  factory DetailMovieModel.fromRawJson(String str) =>
      DetailMovieModel.fromJson(json.decode(str));
}

// class WebtoonDetailModel {
//   final String title, about, genre, age;

//   // fromJson constructor 정의
//   WebtoonDetailModel.fromJson(Map<String, dynamic> json)
//     : title = json['title'],
//       about = json['about'],
//       age = json['age'],
//       genre = json['genre'];
// }
