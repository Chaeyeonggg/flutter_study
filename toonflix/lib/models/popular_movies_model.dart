import 'dart:convert';

/// 영화 전체 응답 구조를 나타내는 모델
class PopularMoviesModel {
  final int page;
  final List<Movie> results;
  // vote_average, vote_count 외 다른 필드는 현재 JSON에 없으므로 생략

  PopularMoviesModel({required this.page, required this.results});

  /// JSON Map에서 PopularMoviesModel 객체를 생성하는 팩토리 메서드
  factory PopularMoviesModel.fromJson(Map<String, dynamic> json) {
    // 'results' 배열을 Movie 객체 리스트로 변환
    final List<dynamic> resultsList = json['results'] ?? [];

    return PopularMoviesModel(
      page: json['page'] ?? 0,
      results: resultsList.map((i) => Movie.fromJson(i)).toList(),
    );
  }

  // 선택 사항: JSON String에서 객체를 생성하는 메서드
  factory PopularMoviesModel.fromRawJson(String str) =>
      PopularMoviesModel.fromJson(json.decode(str));

  // 선택 사항: 객체를 JSON Map으로 변환
  Map<String, dynamic> toJson() {
    return {'page': page, 'results': results.map((e) => e.toJson()).toList()};
  }
}

/// 개별 영화 정보를 나타내는 모델
class Movie {
  final bool adult;
  final String? backdropPath;
  final List<int> genreIds;
  final int id;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String? posterPath; // 포스터 경로는 null일 수 있음
  final String releaseDate;
  final String title;
  final bool video;
  final double voteAverage;
  final int voteCount;

  Movie({
    required this.adult,
    this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    this.posterPath,
    required this.releaseDate,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });

  /// JSON Map에서 Movie 객체를 생성하는 팩토리 메서드
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      adult: json['adult'] ?? false,
      // backdrop_path와 poster_path는 null일 수 있으므로 ?를 사용
      backdropPath: json['backdrop_path'],
      genreIds: List<int>.from(json['genre_ids'] ?? []),
      id: json['id'] ?? 0,
      originalLanguage: json['original_language'] ?? '',
      originalTitle: json['original_title'] ?? '',
      overview: json['overview'] ?? '',
      // double 타입이므로 int로 오는 경우를 대비하여 .toDouble() 처리
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
      posterPath: json['poster_path'],
      releaseDate: json['release_date'] ?? '',
      title: json['title'] ?? '',
      video: json['video'] ?? false,
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      voteCount: json['vote_count'] ?? 0,
    );
  }

  // 선택 사항: 객체를 JSON Map으로 변환
  Map<String, dynamic> toJson() {
    return {
      'adult': adult,
      'backdrop_path': backdropPath,
      'genre_ids': genreIds,
      'id': id,
      'original_language': originalLanguage,
      'original_title': originalTitle,
      'overview': overview,
      'popularity': popularity,
      'poster_path': posterPath,
      'release_date': releaseDate,
      'title': title,
      'video': video,
      'vote_average': voteAverage,
      'vote_count': voteCount,
    };
  }
}
