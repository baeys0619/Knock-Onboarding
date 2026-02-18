import 'package:equatable/equatable.dart';
import '../data/model/post_model.dart';

abstract class PostState extends Equatable {
  @override
  List<Object> get props => [];
}

class PostLoading extends PostState {}

class PostLoaded extends PostState {
  final List<Post> posts;
  final PostType? activeFilter;

  PostLoaded({required this.posts, this.activeFilter});

  @override
  List<Object> get props => [posts, activeFilter ?? 'all'];
}

class PostError extends PostState {
  final String message;
  PostError(this.message);
}