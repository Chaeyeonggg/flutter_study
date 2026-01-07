import 'package:flutter/material.dart';
import 'package:toonflix/models/detail_movie_model.dart';
import 'package:toonflix/services/api_service.dart';

// ✅ StatelessWidget에서 StatefulWidget으로 변경하여 데이터 로딩을 관리합니다.
class DetailScreen extends StatefulWidget {
  final String title, thumb, id;

  const DetailScreen({
    super.key,
    required this.title,
    required this.thumb,
    required this.id,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // 썸네일 이미지를 불러올 때 사용할 베이스 URL (TMDB 표준)
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';

  // 상세 정보 데이터를 저장할 Future 변수
  late final Future<DetailMovieModel> movieDetails;

  @override
  void initState() {
    super.initState();
    // String ID를 int로 변환하여 API 호출
    movieDetails = ApiService.getMovieById(int.parse(widget.id));
  }

  // 장르 목록을 문자열로 포맷하는 헬퍼 함수
  String formatGenres(List<String> genres) {
    return genres.join(' • ');
  }

  // 분 단위 런타임을 시:분 형식으로 변환하는 헬퍼 함수
  String formatRuntime(int minutes) {
    if (minutes <= 0) return 'N/A';
    final int hours = minutes ~/ 60;
    final int remainingMinutes = minutes % 60;
    return '${hours}h ${remainingMinutes}m';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        title: Text(
          widget.title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. 포스터 이미지 섹션 (Hero 애니메이션)
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Hero(
                    tag: widget.id,
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.7,
                      height: 350,
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 15,
                            offset: const Offset(10, 10),
                            color: Colors.black.withAlpha(50),
                          ),
                        ],
                      ),
                      child: Image.network(
                        // 홈 화면에서 받은 thumb(posterPath)를 사용
                        widget.thumb.startsWith('http')
                            ? widget.thumb
                            : '$imageBaseUrl${widget.thumb}',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(child: Icon(Icons.error));
                        },
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // 2. ✅ 상세 정보 섹션 (FutureBuilder를 사용하여 API 데이터 표시)
              FutureBuilder(
                future: movieDetails,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    final detail = snapshot.data!;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 장르, 평점, 런타임 정보
                        Text(
                          '${formatGenres(detail.genres)} • ⭐️ ${detail.voteAverage.toStringAsFixed(1)} • ${formatRuntime(detail.runtime)}',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // 줄거리 제목
                        const Text(
                          "Storyline",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 10),

                        // 줄거리 내용
                        Text(
                          detail.overview,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.5,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    );
                  }

                  // 데이터 로딩 중
                  return const Center(child: CircularProgressIndicator());
                },
              ),

              const SizedBox(height: 30), // ✅ 버튼 위 여백
              // 3. ✅ Buy Ticket 버튼 (노란색, 전체 너비)
              ElevatedButton(
                onPressed: () {
                  // TODO: 버튼의 실제 작동 효과는 구현하지 않음
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber.shade700, // 눈에 띄는 노란색
                  minimumSize: const Size(
                    double.infinity,
                    55,
                  ), // 버튼 너비를 최대로, 높이 설정
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  elevation: 5,
                ),
                child: const Text(
                  'Buy Ticket',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black, // 노란색 배경에 대비되는 검은색 텍스트
                  ),
                ),
              ),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:toonflix/models/webtoon_detail_model.dart';
// import 'package:toonflix/services/api_service.dart';
// import 'package:toonflix/models/webtoon_episode_model.dart';
// import 'package:toonflix/widgets/episode_widget.dart';

// // 사용자가 웹툰 썸네일 이미지를 클릭하면 보내려는 곳
// class DetailScreen extends StatefulWidget {
//   final String title, thumb, id;

//   const DetailScreen({
//     super.key,
//     required this.title,
//     required this.thumb,
//     required this.id,
//   });

//   @override
//   State<DetailScreen> createState() => _DetailScreenState();
// }

// class _DetailScreenState extends State<DetailScreen> {
//   late Future<WebtoonDetailModel> webtoon;
//   late Future<List<WebtoonEpisodeModel>> episodes;
//   late SharedPreferences prefs;
//   bool isLiked = false;

//   Future initPrefs() async {
//     prefs = await SharedPreferences.getInstance();
//     // instance 만들어짐
//     // 사용자의 저장소에 connection 생김

//     // 사용자의 저장소 내부를 검색해서 문자열 리스트가 있는지 확인
//     final likedToons = prefs.getStringList("likedToons");

//     if (likedToons != null) {
//       // == 이미 리스트가 있다면
//       // 사용자가 지금 보고 있는 webtoon의 id가 likedToons 안에 있는지 확인
//       if (likedToons.contains(widget.id) == true) {
//         // 사용자가 이 웹툰에 좋아요를 누른 적이 있다면
//         setState(() {
//           isLiked = true;
//         });
//       }
//     } else {
//       // == 리스트가 없다면
//       await prefs.setStringList("likedToons", []); // 빈 배열의 likedToons 생성
//     }
//   }

//   // 초기화하고 싶은 프로퍼티가 있지만 constructor에서 불가능한 경우
//   // 이 함수에서 초기화함
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     webtoon = ApiService.getToonById(widget.id); // Future인 webtoon 초기화
//     // widget.something으로 작성하는 이유는 별개의 class에서 작업하고 있기 때문

//     episodes = ApiService.getLatestEpisodesById(widget.id);
//     initPrefs();
//   }

//   // 좋아요를 누르거나 취소하기
//   onHeartTap() async {
//     final likedToons = prefs.getStringList("likedToons");
//     if (likedToons != null) {
//       if (isLiked) {
//         // 버튼 눌려있다면
//         likedToons.remove(widget.id); // 리스트에서 제거
//       } else {
//         // 버튼 안 눌려있다면
//         likedToons.add(widget.id); // 리스트에서 추가
//       }
//       // 변경된 리스트를 핸드폰에 다시 저장
//       await prefs.setStringList("likedToons", likedToons);
//       setState(() {
//         isLiked = !isLiked;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // HomeScreen을 떠날 거라서 scaffold를 렌더
//     // 오늘의 웹툰 쪽 상단 바가 HomeScreen에 속해 있음
//     return Scaffold(
//       backgroundColor: Colors.white, // body의 배경색
//       appBar: AppBar(
//         centerTitle: true, // 오늘의 웹툰 텍스트 가운데 정렬
//         surfaceTintColor: Colors.white, // appbar
//         shadowColor: Colors.black, // 그림자
//         elevation: 2, // 넣는 법
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.green,
//         actions: [
//           IconButton(
//             onPressed: onHeartTap,
//             icon: Icon(isLiked ? Icons.favorite : Icons.favorite_outline),
//           ),
//         ],
//         title: Text(
//           widget.title, // 여기서 widget은 DetailScreen을 뜻함
//           style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w400),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(50),
//           child: Column(
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Hero(
//                     tag: widget.id,
//                     child: Container(
//                       width: 250,
//                       clipBehavior: Clip.hardEdge,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(15),
//                         boxShadow: [
//                           BoxShadow(
//                             blurRadius: 15, // 그림자가 얼마나 멀리까지 드리울지 지정
//                             offset: const Offset(10, 10), // 그림자의 위치 지정
//                             color: Colors.black.withAlpha(30),
//                           ),
//                         ],
//                       ),
//                       child: Image.network(widget.thumb),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//               Text(widget.title, style: const TextStyle(fontSize: 22)),
//               const SizedBox(height: 25),
//               FutureBuilder(
//                 future: webtoon,
//                 builder: (context, snapshot) {
//                   if (snapshot.hasData) {
//                     return Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           snapshot.data!.about,
//                           style: const TextStyle(fontSize: 16),
//                         ),
//                         const SizedBox(height: 15),
//                         Text(
//                           '${snapshot.data!.genre} / ${snapshot.data!.age}',
//                           style: const TextStyle(fontSize: 16),
//                         ),
//                       ],
//                     );
//                   }
//                   return const Text("...");
//                 },
//               ),
//               const SizedBox(height: 25),
//               FutureBuilder(
//                 future: episodes,
//                 builder: (context, snapshot) {
//                   if (snapshot.hasData) {
//                     // == 에피소드 리스트를 가지고 있다면
//                     // Column 렌더링
//                     // ListView를 렌더링하지 않는 이유 :
//                     // 여러 요소를 다루는 데 최적화되어 있지만 동시에 구현하기 까다로운 부분이 있음
//                     // 여러 부분들로 이루어져 있고 context와 index도 신경 써야 함
//                     // getLatestEpisodesById라는 Future가 에피소드 10개 밖에 리턴하지 않는 Future임
//                     // ListView와 ListViewBuilder는 리스트의 길이를 모르거나
//                     // 리스트가 엄청 길고 최적화가 엄청 중요할 때 사용
//                     return Column(
//                       children: [
//                         // 최근 10개의 에피소드만 띄우기
//                         for (var episode
//                             in snapshot.data!.length > 10
//                                 ? snapshot.data!.sublist(0, 10)
//                                 : snapshot.data!)
//                           Episode(episode: episode, webtoonId: widget.id),
//                       ],
//                     );
//                   }
//                   return Container();
//                 },
//               ),
//               // snapshot에 data가 있으면 뭔가를 return하고
//               // 그렇지 않으면 빈 컨테이너 리턴
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
