import 'package:flutter/material.dart';
import 'package:toonflix/screens/home_screen.dart';
import 'dart:io';

// HTTP 통신 시 User-Agent 헤더를 설정하여 서버 측의 차단을 우회하기 위함
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..userAgent =
          'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/110.0.0.0 Safari/537.36';
  }
}

void main() {
  // 전역 HTTP 오버라이드 설정 적용
  HttpOverrides.global = MyHttpOverrides();
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});
  // 이 위젯의 key를 stateless widget(슈퍼클래스)로 보냄
  // 위젯은 key라는 걸 가지고 있고 ID처럼 쓰인다
  // 플러터는 위젯을 식별하기 위해 ID를 쓴다.

  @override
  Widget build(BuildContext context) {
    //  MaterialApp에 기본적인 디자인 및 라우팅 기능을 제공
    return MaterialApp(
      //  MaterialApp의 기본 테마 색상 설정 (선택 사항)
      theme: ThemeData(
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.indigo, // 기본 색상을 인디고 계열로 설정
        ).copyWith(secondary: Colors.amber),
        textTheme: const TextTheme(
          displayLarge: TextStyle(color: Color(0xFF232B55)),
        ),
      ),
      home: HomeScreen(),
    );
  }
}
