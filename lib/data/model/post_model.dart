import 'package:equatable/equatable.dart';

enum PostType { post, question }

enum PostCategory {
  job("취업/자소서"),
  portfolio("이력서/포트폴리오"),
  essay("에세이/스토리텔링"),
  marketing("마케팅/광고"),
  daily("일상");

  final String label;
  const PostCategory(this.label);
}

class Post extends Equatable {
  final String id;
  final String title;
  final String content;
  final PostType type;
  final PostCategory? category;
  final String author;
  final DateTime createdAt;

  const Post({
    required this.id,
    required this.title,
    required this.content,
    required this.type,
    this.category,
    required this.author,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, title, content, type, category, author, createdAt];

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      title: json['title'],
      content: json['content'],
      type: PostType.values.firstWhere((e) => e.toString() == json['type']),

      category: json['category'] != null
          ? PostCategory.values.firstWhere(
            (e) => e.toString() == json['category'],
        orElse: () => PostCategory.daily,
      )
          : null,
      author: json['author'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'type': type.toString(),
      'category': category.toString(),
      'author': author,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  Post copyWith({
    String? id,
    String? title,
    String? content,
    PostType? type,
    PostCategory? category,
    String? author,
    DateTime? createdAt,
  }) {
    return Post(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      type: type ?? this.type,
      category: category ?? this.category,
      author: author ?? this.author,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}