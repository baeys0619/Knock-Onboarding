import 'package:flutter/material.dart';
import '../../data/model/post_model.dart';

class PostWritePage extends StatefulWidget {
  final Post? post; // 수정 모드일 경우 데이터 전달

  const PostWritePage({Key? key, this.post}) : super(key: key);

  @override
  State<PostWritePage> createState() => _PostWritePageState();
}

class _PostWritePageState extends State<PostWritePage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  // 선택된 카테고리 (기본값 없음)
  PostType? _selectedType;

  @override
  void initState() {
    super.initState();
    // 수정 모드라면 기존 데이터 채워넣기
    if (widget.post != null) {
      _titleController.text = widget.post!.title;
      _contentController.text = widget.post!.content;
      _selectedType = widget.post!.type;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  // 카테고리 선택 바텀 시트
  void _showCategorySheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.only(top: 20, bottom: 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "카테고리 선택",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _buildCategoryItem("게시글", PostType.post),
              _buildCategoryItem("질문", PostType.question),
              // 스크린샷에 있던 다른 카테고리들 추가 가능 (취업/자소서 등)
            ],
          ),
        );
      },
    );
  }

  Widget _buildCategoryItem(String title, PostType type) {
    return ListTile(
      leading: Radio<PostType>(
        value: type,
        groupValue: _selectedType,
        activeColor: Colors.black,
        onChanged: (value) {
          setState(() {
            _selectedType = value;
          });
          Navigator.pop(context); // 시트 닫기
        },
      ),
      title: Text(title),
      onTap: () {
        setState(() {
          _selectedType = type;
        });
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        actions: [
          TextButton(
            onPressed: () {
              // 저장 로직 (추후 BLoC Event 연결)
              print("저장: ${_titleController.text}, 타입: $_selectedType");
              Navigator.pop(context);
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
            // 카테고리 선택 영역 (스크린샷 UI)
            GestureDetector(
              onTap: _showCategorySheet,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _selectedType == null
                          ? "카테고리를 선택하세요"
                          : (_selectedType == PostType.question ? "질문" : "게시글"),
                      style: TextStyle(
                        color: _selectedType == null ? Colors.grey : Colors.black,
                      ),
                    ),
                    const Icon(Icons.arrow_drop_down, color: Colors.grey),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // 제목 입력
            const Text("제목을 입력해주세요", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                hintText: "제목을 입력해주세요.",
                border: InputBorder.none,
                hintStyle: TextStyle(color: Colors.grey),
              ),
              style: const TextStyle(fontSize: 18),
            ),
            const Divider(),
            // 내용 입력
            Expanded(
              child: TextField(
                controller: _contentController,
                maxLines: null, // 여러 줄 입력 가능
                decoration: const InputDecoration(
                  hintText: "내용을 입력해주세요.",
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.grey),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}