import 'dart:convert';
import 'package:toonflix/models/popular_movies_model.dart';
import 'package:http/http.dart' as http;
import 'package:toonflix/models/detail_movie_model.dart';

class ApiService {
  static const baseUrl = "https://movies-api.nomadcoders.workers.dev";
  static const popularEndpoint = "popular";
  static const nowPlayingEndpoint = "now-playing";
  static const comingSoonEndpoint = "coming-soon";
  static const movieDetailEndpoint = "movie";

  // 개별 엔드포인트에서 영화 목록을 가져오는 공통 헬퍼 함수
  static Future<List<Movie>> _fetchMovies(String endpoint) async {
    final url = Uri.parse('$baseUrl/$endpoint');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
      final model = PopularMoviesModel.fromJson(jsonResponse);
      return model.results;
    }
    throw Exception(
      'Failed to load movies from $endpoint: ${response.statusCode}',
    );
  }

  // ✅ 모든 영화 목록을 병합하여 가져오는 함수 (HomeScreen에서 사용)
  static Future<List<Movie>> getAllMovies() async {
    // Future.wait에 명시적으로 타입을 지정하여 List<List<Movie>>를 반환하도록 강제
    final results = await Future.wait<List<Movie>>([
      _fetchMovies(popularEndpoint),
      _fetchMovies(nowPlayingEndpoint),
      _fetchMovies(comingSoonEndpoint),
    ]);

    // ✅ 캐스팅을 통해 최종 반환 타입을 List<Movie>로 명확하게 확정합니다.
    return results.expand((list) => list).toList();
  }

  // 특정 ID로 영화 상세 정보를 가져오는 함수
  static Future<DetailMovieModel> getMovieById(int id) async {
    final url = Uri.parse('$baseUrl/$movieDetailEndpoint?id=$id');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
      return DetailMovieModel.fromJson(jsonResponse);
    }
    throw Exception(
      'Failed to load movie details for ID $id: ${response.statusCode}',
    );
  }
}

// import 'dart:convert';
// import 'package:toonflix/models/webtoon_detail_model.dart';
// import 'package:toonflix/models/webtoon_episode_model.dart';
// import 'package:toonflix/models/webtoon_model.dart';

// import 'package:http/http.dart' as http;

// class ApiService {
//   static const String baseUrl =
//       "https://webtoon-crawler.nomadcoders.workers.dev";
//   static const String today = "today";

//   static Future<List<WebtoonModel>> getTodaysToons() async {
//     List<WebtoonModel> webtoonInstances = []; // 여러 WebtoonModel로 구성된 list
//     final url = Uri.parse('$baseUrl/$today'); // 두 개의 변수를 사용해 url 만듦
//     final response = await http.get(url);
//     // baseUrl 변수에 담은 url로 GET 요청을 보내기 위한 함수 get

//     if (response.statusCode == 200) {
//       final List<dynamic> webtoons = jsonDecode(response.body);
//       // String 형태의 response body를 JSON 형태로 디코딩

//       for (var webtoon in webtoons) {
//         final instance = WebtoonModel.fromJson(webtoon);
//         webtoonInstances.add(instance);
//       }
//       return webtoonInstances;
//     }
//     throw Error(); // 200이 아니면 에러 발생
//   }

//   // id로 webtoon 한 개 받아오는 메서드
//   static Future<WebtoonDetailModel> getToonById(String id) async {
//     // WebtoonDetailModel return
//     final url = Uri.parse("$baseUrl/$id"); // url 생성
//     final response = await http.get(url); // 해당 url을 request로 보냄
//     if (response.statusCode == 200) {
//       // request가 성공적이라면
//       final webtoon = jsonDecode(
//         response.body,
//       ); // string 형태의 response body를 받아서
//       WebtoonDetailModel.fromJson(webtoon); // json으로 바꿔준다
//       return WebtoonDetailModel.fromJson(webtoon); // json을 constructor로 전달
//       // WebtoonDetailModel이 이 json을 받아서
//       // title에 json의 title 값 할당 (다른 프로퍼티들도)
//     }
//     throw Error();
//   }

//   // id 값에 따른 최신 에피소드 리스트 받아오는 메서드
//   static Future<List<WebtoonEpisodeModel>> getLatestEpisodesById(
//     String id,
//   ) async {
//     // WebtoonDetailModel return
//     List<WebtoonEpisodeModel> episodesInstances = []; // 최신 에피소드들 받아오는 리스트
//     final url = Uri.parse("$baseUrl/$id/episodes"); // 에피소드 리스트 받아오기
//     final response = await http.get(url); //
//     if (response.statusCode == 200) {
//       //
//       final episodes = jsonDecode(response.body); // 에피소드들을 json으로 decode
//       for (var episode in episodes) {
//         // episodes의 각각의 episode들마다 WebtoonEpisodeModel todtjd
//         episodesInstances.add(
//           WebtoonEpisodeModel.fromJson(episode),
//         ); // model들의 instance들을 instance list에 담기
//       }
//       return episodesInstances;
//     }
//     throw Error();
//   }
// }
