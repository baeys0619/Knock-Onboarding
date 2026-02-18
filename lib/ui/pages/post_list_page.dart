import 'package:flutter/material.dart';
import '../../data/model/post_model.dart';
import '../components/filter_bar.dart';
import '../components/post_card.dart';
import 'post_write_page.dart';
import 'post_detail_page.dart';

class PostListPage extends StatefulWidget {
  const PostListPage({Key? key}) : super(key: key);

  @override
  State<PostListPage> createState() => _PostListPageState();
}

class _PostListPageState extends State<PostListPage> {
  // UI 테스트를 위한 로컬 상태 (추후 BLoC으로 대체됨)
  FilterType _currentFilter = FilterType.all;

  // 더미 데이터 생성
  final List<Post> _dummyPosts = List.generate(10, (index) => Post.mock(index));

  @override
  Widget build(BuildContext context) {
    // 필터링 로직 (UI 테스트용)
    List<Post> filteredPosts = _dummyPosts;
    if (_currentFilter == FilterType.post) {
      filteredPosts = _dummyPosts.where((p) => p.type == PostType.post).toList();
    } else if (_currentFilter == FilterType.question) {
      filteredPosts = _dummyPosts.where((p) => p.type == PostType.question).toList();
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8), // 밝은 회색 배경
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "커뮤니티",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // 상단 필터 바
          FilterBar(
            currentFilter: _currentFilter,
            onFilterChanged: (filter) {
              setState(() {
                _currentFilter = filter;
              });
            },
          ),
          // 게시글 리스트
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: filteredPosts.length,
              itemBuilder: (context, index) {
                return PostCard(
                  post: filteredPosts[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PostDetailPage(post: filteredPosts[index]),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PostWritePage()),
          );
        },
      ),
    );
  }
}