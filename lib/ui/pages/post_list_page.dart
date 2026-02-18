import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../bloc/post_bloc.dart';
import '../../bloc/post_event.dart';
import '../../bloc/post_state.dart';
import '../../data/model/post_model.dart';
import '../components/post_card.dart';
import 'post_write_page.dart';
import 'post_detail_page.dart';

class PostListPage extends StatefulWidget {
  const PostListPage({Key? key}) : super(key: key);

  @override
  State<PostListPage> createState() => _PostListPageState();
}

class _PostListPageState extends State<PostListPage> {

  bool _isFabOpen = false;

  @override
  void initState() {
    super.initState();
    context.read<PostBloc>().add(LoadPosts());
  }


  void _showFilterModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {

        bool showUnadoptedOnly = false;
        bool showMyPostsOnly = false;

        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {

            return BlocBuilder<PostBloc, PostState>(
              builder: (context, state) {
                PostType? currentFilter;
                if (state is PostLoaded) {
                  currentFilter = state.activeFilter;
                }

                return Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 40),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          margin: const EdgeInsets.only(bottom: 20),
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "필터",
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: SvgPicture.asset(
                              "assets/icons/close_icon.svg",
                              width: 24,
                              height: 24,

                              colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),


                      Row(
                        children: [
                          _buildFilterBtn(context, "전체", null, currentFilter),
                          const SizedBox(width: 8),
                          _buildFilterBtn(context, "게시글", PostType.post, currentFilter),
                          const SizedBox(width: 8),
                          _buildFilterBtn(context, "질문", PostType.question, currentFilter),
                        ],
                      ),
                      const SizedBox(height: 32),


                      _buildToggleRow(
                        "채택 전 글만 보기",
                        showUnadoptedOnly,
                            (val) {
                          setModalState(() => showUnadoptedOnly = val);
                        },
                      ),
                      const SizedBox(height: 20),
                      _buildToggleRow(
                        "내 글만 보기",
                        showMyPostsOnly,
                            (val) {
                          setModalState(() => showMyPostsOnly = val);
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }


  Widget _buildFilterBtn(BuildContext context, String text, PostType? type, PostType? currentFilter) {
    final bool isSelected = type == currentFilter;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          context.read<PostBloc>().add(ChangeFilter(type));
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isSelected ? Colors.black : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? Colors.black : Colors.grey[300]!,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildToggleRow(String text, bool value, Function(bool) onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        Transform.scale(
          scale: 0.9,
          child: Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.white,
            activeTrackColor: Colors.black,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: Colors.grey[200],
            trackOutlineColor: MaterialStateProperty.all(Colors.transparent),
          ),
        ),
      ],
    );
  }


  void _navigateToWritePage(PostType? type) {
    setState(() => _isFabOpen = false);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PostWritePage(initialType: type),
      ),
    ).then((_) {
      context.read<PostBloc>().add(LoadPosts());
    });
  }


  Widget _buildMenuButton(String label, PostType type) {
    return GestureDetector(
      onTap: () => _navigateToWritePage(type),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F6F8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.search, color: Colors.black, size: 28),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.chat_bubble_outline, color: Colors.black, size: 24),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: SvgPicture.asset(
                "assets/icons/filter.svg",
                width: 24,
                height: 24,
                colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
              ),
              onPressed: () => _showFilterModal(context),
            ),
          ),
        ],
      ),


      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (_isFabOpen) ...[
            _buildMenuButton("새 게시글 작성", PostType.post),
            const SizedBox(height: 12),
            _buildMenuButton("질문하기", PostType.question),
            const SizedBox(height: 12),
          ],
          FloatingActionButton(
            backgroundColor: _isFabOpen ? Colors.white : Colors.black,
            shape: const CircleBorder(),
            elevation: 4,
            onPressed: () {
              setState(() {
                _isFabOpen = !_isFabOpen;
              });
            },
            child: Icon(
              _isFabOpen ? Icons.close : Icons.add,
              color: _isFabOpen ? Colors.black : Colors.white,
              size: 28,
            ),
          ),
        ],
      ),

      body: BlocBuilder<PostBloc, PostState>(
        builder: (context, state) {
          if (state is PostLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is PostError) {
            return Center(child: Text(state.message));
          } else if (state is PostLoaded) {
            if (state.posts.isEmpty) {
              return const Center(
                child: Text(
                  "게시물이 없습니다.\n+ 버튼을 눌러 글을 작성해보세요!",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
              itemCount: state.posts.length,
              itemBuilder: (context, index) {
                return PostCard(
                  post: state.posts[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PostDetailPage(post: state.posts[index]),
                      ),
                    ).then((_) {
                      context.read<PostBloc>().add(LoadPosts());
                    });
                  },
                );
              },
            );
          };
          return const SizedBox();
        },
      ),
    );
  }
}