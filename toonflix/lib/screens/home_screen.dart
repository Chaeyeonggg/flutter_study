import 'package:flutter/material.dart';
import 'package:toonflix/models/popular_movies_model.dart';
import 'package:toonflix/services/api_service.dart';
import 'package:toonflix/widgets/movie_widget.dart';
import 'dart:math';
// import 'package:toonflix/screens/detail_screen.dart';

class HomeScreen extends StatelessWidget {
  // ✅ FutureBuilder에 타입을 명시했으므로, 여기서 List<Movie> 타입으로 선언합니다.
  final Future<List<Movie>> allMoviesFuture = ApiService.getAllMovies();

  HomeScreen({super.key});

  // 섹션 제목을 위한 재사용 위젯
  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }

  // 새로운 헬퍼 함수: 가로 목록을 생성하여 코드 중복을 줄이고 명시적으로 높이를 제공합니다.
  Widget buildHorizontalList(
    BuildContext context,
    List<Movie> movies, // 이미 분리된 영화 목록을 받습니다.
    double itemWidth,
    double itemHeight,
    double listHeight,
    bool showTitle,
  ) {
    if (movies.isEmpty) {
      return SizedBox(
        height: listHeight,
        child: const Center(
          child: Text('영화 정보가 없습니다.', style: TextStyle(color: Colors.black54)),
        ),
      );
    }

    return SizedBox(
      height: listHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: movies.length,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemBuilder: (context, index) {
          var movie = movies[index];

          return MovieWidget(
            title: movie.title,
            posterPath: movie.posterPath ?? '',
            id: movie.id,
            width: itemWidth,
            height: itemHeight,
            showTitle: showTitle,
          );
        },
        separatorBuilder: (context, index) => const SizedBox(width: 15),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
      ),
      // 전체 화면을 세로로 스크롤 가능하게 만듭니다.
      body: FutureBuilder<List<Movie>>(
        future: allMoviesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error loading movies: ${snapshot.error}",
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(child: Text("데이터를 불러오지 못했습니다."));
          }

          // ✅ 데이터 타입을 List<Movie>로 명시적으로 캐스팅하여 사용합니다.
          final allMovies = snapshot.data as List<Movie>;
          final len = allMovies.length;

          // 로컬에서 데이터를 세 섹션으로 분리합니다. (각 7개)
          // min(7, len)을 사용하여 인덱스 오류 방지
          final popular = allMovies.sublist(0, min(7, len));
          final nowPlaying = allMovies.sublist(7, min(14, len));
          final comingSoon = allMovies.sublist(14, min(21, len));

          // SingleChildScrollView로 전체 콘텐츠를 감쌉니다.
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // 1. Popular Movies 섹션
                buildSectionTitle("Popular Movies"),
                const SizedBox(height: 15),
                buildHorizontalList(context, popular, 270, 200, 240, false),

                const SizedBox(height: 0),

                // 2. Now in Cinemas 섹션
                buildSectionTitle("Now in Cinemas"),
                const SizedBox(height: 15),
                buildHorizontalList(context, nowPlaying, 150, 170, 260, true),

                const SizedBox(height: 0),

                // 3. Coming Soon 섹션
                buildSectionTitle("Coming Soon"),
                const SizedBox(height: 15),
                buildHorizontalList(context, comingSoon, 150, 170, 260, true),
                const SizedBox(height: 15),
              ],
            ),
          );
        },
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:toonflix/models/webtoon_model.dart';
// import 'package:toonflix/services/api_service.dart';
// import 'package:toonflix/widgets/webtoon_widget.dart';

// class HomeScreen extends StatelessWidget {
//   HomeScreen({super.key});
//   final Future<List<WebtoonModel>> webtoons = ApiService.getTodaysToons();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white, // body의 배경색
//       appBar: AppBar(
//         centerTitle: true, // 오늘의 웹툰 텍스트 가운데 정렬
//         surfaceTintColor: Colors.white, // appbar
//         shadowColor: Colors.black, // 그림자
//         elevation: 2, // 넣는 법
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.green,
//         title: const Text(
//           "오늘의 웹툰",
//           style: TextStyle(fontSize: 24, fontWeight: FontWeight.w400),
//         ),
//       ),
//       // FutureBuilder에게 webtoons를 기다려달라고 함
//       // 그럼 FutureBuilder가 webtoons 앞에 await를 붙임
//       body: FutureBuilder(
//         future: webtoons,
//         builder: (context, snapshot) {
//           if (snapshot.hasData) {
//             // future가 완료돼서 데이터가 존재하면
//             return Column(
//               children: [
//                 const SizedBox(height: 50),
//                 Expanded(child: makeList(snapshot)),
//                 // 이렇게 ListView를 Expanded 안에 넣으면
//                 // ListView가 남는 공간을 채우게 될 거고
//                 // 크기가 적당한 선으로 조정된다.
//               ],
//             );
//           }
//           return const Center(
//             child: CircularProgressIndicator(), // 원형으로 로딩중 보여줌
//           ); // 데이터가 없으면 로딩을 반환
//         },
//       ),
//     );
//   }

//   ListView makeList(AsyncSnapshot<List<WebtoonModel>> snapshot) {
//     return ListView.separated(
//       scrollDirection: Axis.horizontal, // 스크롤 방향 : 수평
//       itemCount: snapshot.data!.length, // list의 아이템 개수 설정 - listview를 최적화해준다
//       // webtoons의 전체 크기 : snapshot.data.length
//       padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//       itemBuilder: (context, index) {
//         var webtoon = snapshot.data![index]; // 인덱스로 아이템 접근
//         return Webtoon(
//           title: webtoon.title,
//           thumb: webtoon.thumb,
//           id: webtoon.id,
//         );
//       },
//       separatorBuilder: (context, index) => const SizedBox(width: 40),
//     );
//   }
// }
