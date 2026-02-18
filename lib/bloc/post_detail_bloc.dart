import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';
import '../data/repository/post_repository.dart';
import '../data/model/post_model.dart';

abstract class PostDetailEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class SavePost extends PostDetailEvent {
  final String? id;
  final String title;
  final String content;
  final PostType type;
  final PostCategory? category;

  SavePost({
    this.id,
    required this.title,
    required this.content,
    required this.type,
    this.category,
  });
}

class DeletePost extends PostDetailEvent {
  final String id;
  DeletePost(this.id);
}

abstract class PostDetailState extends Equatable {
  @override
  List<Object> get props => [];
}

class PostDetailInitial extends PostDetailState {}
class PostDetailLoading extends PostDetailState {}
class PostDetailSuccess extends PostDetailState {}
class PostDetailError extends PostDetailState {
  final String message;
  PostDetailError(this.message);
}

class PostDetailBloc extends Bloc<PostDetailEvent, PostDetailState> {
  final PostRepository repository;

  PostDetailBloc({required this.repository}) : super(PostDetailInitial()) {
    on<SavePost>(_onSavePost);
    on<DeletePost>(_onDeletePost);
  }

  Future<void> _onSavePost(SavePost event, Emitter<PostDetailState> emit) async {
    emit(PostDetailLoading());
    try {
      final newPost = Post(
        id: event.id ?? const Uuid().v4(),
        title: event.title,
        content: event.content,
        type: event.type,
        category: event.category,
        author: "나",
        createdAt: DateTime.now(),
      );

      await repository.savePost(newPost);
      emit(PostDetailSuccess());
    } catch (e) {
      emit(PostDetailError("저장에 실패했습니다."));
    }
  }

  Future<void> _onDeletePost(DeletePost event, Emitter<PostDetailState> emit) async {
    emit(PostDetailLoading());
    try {
      await repository.deletePost(event.id);
      emit(PostDetailSuccess());
    } catch (e) {
      emit(PostDetailError("삭제에 실패했습니다."));
    }
  }
}