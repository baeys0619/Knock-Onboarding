import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // pubspec.yaml에 intl 패키지 필요 (날짜 포맷)
import '../../data/model/post_model.dart';

class PostCard extends StatelessWidget {
  final Post post;
  final VoidCallback onTap;

  const PostCard({
    Key? key,
    required this.post,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12), // 카드 간 간격
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          // 그림자 없이 깔끔한 스타일 (스크린샷 참고)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // 작성자 프로필 이미지 (더미)
                CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.grey[200],
                  child: Icon(Icons.person, size: 16, color: Colors.grey),
                ),
                const SizedBox(width: 8),
                Text(
                  post.author,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const Spacer(),
                const Icon(Icons.more_horiz, color: Colors.grey, size: 20),
              ],
            ),
            const SizedBox(height: 12),
            // 카테고리 뱃지
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                post.type == PostType.question ? "질문" : "게시글",
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 8),
            // 제목
            Text(
              post.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            // 내용 프리뷰
            Text(
              post.content,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                height: 1.4,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            // 날짜 (intl 패키지 없으면 그냥 post.createdAt.toString() 사용)
            Text(
              DateFormat('MM월 dd일').format(post.createdAt), // 예: 02월 17일
              style: TextStyle(fontSize: 12, color: Colors.grey[400]),
            ),
          ],
        ),
      ),
    );
  }
}