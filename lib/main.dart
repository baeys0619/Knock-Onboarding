import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart'; // 날짜 포맷 초기화용 (선택)
import 'ui/pages/post_list_page.dart'; // 우리가 만든 게시판 목록 페이지 import

void main() async {
  // 날짜 포맷팅을 위한 초기화 (intl 패키지 사용 시 권장)
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // 오른쪽 위 'Debug' 리본 제거
      title: '게시판 미션',
      theme: ThemeData(
        // 앱의 기본 테마 설정 (스크린샷처럼 흰색 배경/검은 텍스트 위주)
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black, // 앱바 텍스트/아이콘 색상
          elevation: 0, // 앱바 그림자 제거
        ),
        useMaterial3: true,
      ),
      // [중요] 앱이 켜지면 가장 먼저 보여줄 페이지를 'PostListPage'로 설정
      home: const PostListPage(),
    );
  }
}