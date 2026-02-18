import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repository/post_repository.dart';
import '../data/model/post_model.dart';
import 'post_event.dart';
import 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository repository;
  List<Post> _allPosts = [];

  PostBloc({required this.repository}) : super(PostLoading()) {
    on<LoadPosts>(_onLoadPosts);
    on<ChangeFilter>(_onChangeFilter);
  }

  Future<void> _onLoadPosts(LoadPosts event, Emitter<PostState> emit) async {
    emit(PostLoading());
    try {
      _allPosts = await repository.getPosts();
      emit(PostLoaded(posts: _allPosts, activeFilter: null));
    } catch (e) {
      emit(PostError("데이터를 불러오는데 실패했습니다."));
    }
  }

  void _onChangeFilter(ChangeFilter event, Emitter<PostState> emit) {
    if (state is PostLoaded) {
      final filtered = event.filterType == null
          ? _allPosts
          : _allPosts.where((p) => p.type == event.filterType).toList();

      emit(PostLoaded(posts: filtered, activeFilter: event.filterType));
    }
  }
}