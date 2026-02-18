// lib/data/model/post_model.dart

enum PostType {
  post,     // 게시글
  question, // 질문
  // 스크린샷에 있는 기타 카테고리 확장을 위해 예비
}

class Post {
  final String id;
  final String title;
  final String content;
  final PostType type;
  final String author;
  final DateTime createdAt;

  Post({
    required this.id,
    required this.title,
    required this.content,
    required this.type,
    required this.author,
    required this.createdAt,
  });

  // UI 테스트용 더미 데이터 생성 팩토리
  factory Post.mock(int index) {
    return Post(
      id: "$index",
      title: "금융권 쪽으로 취준하고 있으며 포트폴리오 첨삭 요청드립니다! $index",
      content: "안녕하세요. 데이터사이언스 전공으로 학부 졸업하고... (내용 생략) ... $index",
      type: index % 2 == 0 ? PostType.post : PostType.question,
      author: index == 0 ? "나" : "User$index", // 첫 번째 글은 '나'로 설정하여 수정/삭제 테스트
      createdAt: DateTime.now().subtract(Duration(days: index)),
    );
  }
}