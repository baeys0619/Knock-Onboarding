import 'package:equatable/equatable.dart';
import '../data/model/post_model.dart';

abstract class PostEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoadPosts extends PostEvent {}

class ChangeFilter extends PostEvent {
  final PostType? filterType;
  ChangeFilter(this.filterType);
}