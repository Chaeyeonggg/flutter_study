import 'package:flutter/material.dart';
import 'package:toonflix/screens/detail_screen.dart';

// 개별 영화 포스터 및 제목을 표시하는 위젯
class MovieWidget extends StatelessWidget {
  final String title, posterPath;
  final int id;
  final double width, height;
  // ✅ 새로운 속성: 제목 표시 여부를 외부에서 결정
  final bool showTitle;

  const MovieWidget({
    super.key,
    required this.title,
    required this.posterPath,
    required this.id,
    required this.width,
    required this.height,
    this.showTitle = true, // ✅ 기본값은 true로 설정 (선택 사항)
  });

  // 썸네일 이미지를 불러올 때 사용할 베이스 URL 상수 정의 (TMDB 표준)
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // 영화 포스터 클릭 시 상세 화면으로 이동
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              title: title,
              thumb: posterPath,
              id: id.toString(),
            ),
            fullscreenDialog: true,
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Hero 및 포스터 이미지 컨테이너
          Hero(
            tag: id.toString(),
            child: Container(
              width: width,
              height: height,
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Image.network(
                '$imageBaseUrl$posterPath',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(child: Icon(Icons.error));
                },
              ),
            ),
          ),

          // 2. ✅ 조건부 제목 렌더링
          if (showTitle) ...[
            const SizedBox(height: 10),
            SizedBox(
              width: width, // 이미지 너비와 맞춤
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis, // 길면 ... 으로 표시
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:toonflix/screens/detail_screen.dart';

// class Webtoon extends StatelessWidget {
//   final String title, thumb, id;

//   const Webtoon({
//     super.key,
//     required this.title,
//     required this.thumb,
//     required this.id,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       // onTap(== onTapDown + onTapUp) : 버튼을 탭했을 때 발생하는 이벤트
//       // onTapDown은 손가락이 내려왔다는 걸 의미, onTapUp은 손가락을 들었다는 걸 의미
//       // 이 이벤트들이 일어났다는 건 유저가 버튼을 클릭했다는 것.
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) =>
//                 DetailScreen(title: title, thumb: thumb, id: id),
//             fullscreenDialog: true,
//           ),
//         );
//       },
//       child: Column(
//         children: [
//           Hero(
//             tag: id,
//             child: Container(
//               width: 250,
//               clipBehavior: Clip.hardEdge,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(15),
//                 boxShadow: [
//                   BoxShadow(
//                     blurRadius: 15, // 그림자가 얼마나 멀리까지 드리울지 지정
//                     offset: const Offset(10, 10), // 그림자의 위치 지정
//                     color: Colors.black.withAlpha(30),
//                   ),
//                 ],
//               ),
//               child: Image.network(thumb),
//             ),
//           ),
//           const SizedBox(height: 10),
//           Text(title, style: const TextStyle(fontSize: 22)),
//         ],
//       ),
//     );
//   }
// }
