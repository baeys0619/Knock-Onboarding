import 'package:flutter/material.dart';

class CustomDialog extends StatelessWidget {
  final String title;
  final String content;
  final VoidCallback onConfirm;
  final String confirmText;

  const CustomDialog({
    Key? key,
    required this.title,
    required this.content,
    required this.onConfirm,
    this.confirmText = "확인",
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      content: Text(content),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("취소", style: TextStyle(color: Colors.grey)),
        ),
        TextButton(
          onPressed: () {
            onConfirm();
            Navigator.pop(context); // 다이얼로그 닫기
          },
          child: Text(confirmText, style: const TextStyle(color: Colors.red)),
        ),
      ],
    );
  }
}

// 사용 편의를 위한 함수
void showDeleteConfirmDialog(BuildContext context, VoidCallback onConfirm) {
  showDialog(
    context: context,
    builder: (context) => CustomDialog(
      title: "게시글 삭제",
      content: "정말로 이 게시글을 삭제하시겠습니까?\n삭제된 글은 복구할 수 없습니다.",
      confirmText: "삭제",
      onConfirm: onConfirm,
    ),
  );
}