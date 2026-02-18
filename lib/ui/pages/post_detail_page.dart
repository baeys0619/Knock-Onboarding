import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../data/model/post_model.dart';
import '../../bloc/post_detail_bloc.dart';
import '../components/custom_dialog.dart';
import 'post_write_page.dart';

class PostDetailPage extends StatelessWidget {
  final Post post;

  const PostDetailPage({Key? key, required this.post}) : super(key: key);

  String _timeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    if (difference.inMinutes < 1) return "방금 전";
    if (difference.inHours < 1) return "${difference.inMinutes}분 전";
    if (difference.inHours < 24) return "${difference.inHours}시간 전";
    if (difference.inDays < 30) return "${difference.inDays}일 전";
    return DateFormat('yy.MM.dd').format(date);
  }

  @override
  Widget build(BuildContext context) {

    const String currentUserId = "나";
    final bool isMyPost = post.author == currentUserId;

    return BlocListener<PostDetailBloc, PostDetailState>(
      listener: (context, state) {
        if (state is PostDetailSuccess) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [

            if (isMyPost)
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_horiz, color: Colors.black),
                onSelected: (value) {
                  if (value == 'edit') {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => PostWritePage(post: post)));
                  } else if (value == 'delete') {
                    showDeleteConfirmDialog(context, () {
                      context.read<PostDetailBloc>().add(DeletePost(post.id));
                    });
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(value: 'edit', child: Text('수정하기')),
                  const PopupMenuItem(value: 'delete', child: Text('삭제하기', style: TextStyle(color: Colors.red))),
                ],
              )
            else

              PopupMenuButton<String>(
                icon: const Icon(Icons.more_horiz, color: Colors.black),
                itemBuilder: (context) => [
                  const PopupMenuItem(value: 'report', child: Text('신고하기')),
                ],
              ),
          ],
        ),
        body: Column(
          children: [

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 제목
                    Text(
                      post.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text(
                      post.content,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.6,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 30),

                    Row(
                      children: [
                        const Icon(Icons.favorite_border, size: 20, color: Colors.black),
                        const SizedBox(width: 4),
                        const Text("1", style: TextStyle(fontSize: 14)),
                        const SizedBox(width: 16),
                        const Icon(Icons.chat_bubble_outline, size: 20, color: Colors.black),
                        const SizedBox(width: 4),
                        const Text("1", style: TextStyle(fontSize: 14)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Divider(thickness: 1, color: Color(0xFFEEEEEE)), // 구분선

                    _buildUserRow(
                      name: post.author,
                      dateOrInfo: _timeAgo(post.createdAt),
                      isAuthor: true,
                    ),

                    const Divider(thickness: 1, color: Color(0xFFEEEEEE)),
                    _buildUserRow(
                      name: "Mark",
                      dateOrInfo: "네트워킹/보안 전문가",
                      isAuthor: false,
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            _buildBottomInputBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildUserRow({required String name, required String dateOrInfo, required bool isAuthor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [

          CircleAvatar(
            radius: 20,
            backgroundColor: isAuthor ? const Color(0xFFFFE0E0) : Colors.grey[200],
            child: Icon(Icons.person, color: isAuthor ? Colors.black : Colors.grey),
          ),
          const SizedBox(width: 12),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              const SizedBox(height: 2),
              Text(
                dateOrInfo,
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ],
          ),

          const Spacer(),

          ElevatedButton(
            onPressed: () {
              print("$name 님에게 노크하기");
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              minimumSize: const Size(0, 36),
            ),
            child: const Text("노크하기", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          ),


          if (!isAuthor) ...[
            const SizedBox(width: 4),
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: const Icon(Icons.more_vert, size: 20, color: Colors.grey),
              onPressed: () {},
            ),
          ]
        ],
      ),
    );
  }

  Widget _buildBottomInputBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
      ),
      child: SafeArea(
        child: Row(
          children: [

            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey[200],
              child: const Icon(Icons.person, size: 18, color: Colors.grey),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F6F8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Align(
                  alignment: Alignment.centerLeft,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "댓글 남기기",
                      hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),

            TextButton(
              onPressed: () {},
              child: const Text(
                "게시",
                style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
    );
  }
}