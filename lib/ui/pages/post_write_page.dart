import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/model/post_model.dart';
import '../../bloc/post_detail_bloc.dart';

class PostWritePage extends StatefulWidget {
  final Post? post;
  final PostType? initialType;

  const PostWritePage({Key? key, this.post, this.initialType}) : super(key: key);

  @override
  State<PostWritePage> createState() => _PostWritePageState();
}

class _PostWritePageState extends State<PostWritePage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  PostCategory? _selectedCategory;


  late PostType _fixedPostType;

  @override
  void initState() {
    super.initState();

    _fixedPostType = widget.initialType ?? widget.post?.type ?? PostType.post;


    if (widget.post != null) {
      _titleController.text = widget.post!.title;
      _contentController.text = widget.post!.content;
      _selectedCategory = widget.post!.category;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _showCategorySheet() {
    PostCategory tempSelected = _selectedCategory ?? PostCategory.job;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(top: 12, left: 24, right: 24, bottom: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 24),

                    const Text(
                      "카테고리 선택",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 24),

                    ...PostCategory.values.map((category) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _buildCategoryItem(
                          category.label,
                          category,
                          tempSelected,
                              (value) {
                            setSheetState(() => tempSelected = value);
                          },
                        ),
                      );
                    }).toList(),

                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _selectedCategory = tempSelected;
                          });
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          "저장",
                          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildCategoryItem(
      String title,
      PostCategory type,
      PostCategory currentGroupValue,
      Function(PostCategory) onChanged,
      ) {
    return GestureDetector(
      onTap: () => onChanged(type),
      child: Container(
        color: Colors.transparent,
        child: Row(
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: Radio<PostCategory>(
                value: type,
                groupValue: currentGroupValue,
                activeColor: Colors.black,
                onChanged: (value) {
                  if (value != null) onChanged(value);
                },
              ),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PostDetailBloc, PostDetailState>(
      listener: (context, state) {
        if (state is PostDetailSuccess) {
          Navigator.pop(context, true);
        } else if (state is PostDetailError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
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

          title: const Text(
            "글쓰기",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            TextButton(
              onPressed: () {
                if (_titleController.text.isEmpty ||
                    _contentController.text.isEmpty ||
                    _selectedCategory == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("제목, 내용, 카테고리를 모두 입력해주세요.")),
                  );
                  return;
                }

                context.read<PostDetailBloc>().add(
                  SavePost(
                    id: widget.post?.id,
                    title: _titleController.text,
                    content: _contentController.text,
                    type: _fixedPostType,
                    category: _selectedCategory!,
                  ),
                );
              },
              child: const Text(
                "등록",
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              GestureDetector(
                onTap: _showCategorySheet,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F6F8),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _selectedCategory == null
                            ? "카테고리를 선택하세요"
                            : _selectedCategory!.label,
                        style: TextStyle(
                          color: _selectedCategory == null ? Colors.grey : Colors.black,
                          fontSize: 15,
                        ),
                      ),
                      const Icon(Icons.arrow_drop_down, color: Colors.grey),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  hintText: "제목을 입력해주세요",
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Divider(color: Color(0xFFEEEEEE)),
              Expanded(
                child: TextField(
                  controller: _contentController,
                  maxLines: null,
                  decoration: const InputDecoration(
                    hintText: "내용을 입력해주세요.",
                    border: InputBorder.none,
                    hintStyle: TextStyle(color: Colors.grey),
                  ),
                  style: const TextStyle(height: 1.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}