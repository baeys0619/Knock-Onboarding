import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/post_model.dart';

class PostRepository {
  static const String _key = 'posts';

  Future<List<Post>> getPosts() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? jsonList = prefs.getStringList(_key);

    if (jsonList == null) return [];

    return jsonList.map((jsonStr) => Post.fromJson(jsonDecode(jsonStr))).toList();
  }


  Future<void> savePost(Post post) async {
    final prefs = await SharedPreferences.getInstance();
    List<Post> posts = await getPosts();

    final index = posts.indexWhere((p) => p.id == post.id);
    if (index >= 0) {
      posts[index] = post;
    } else {
      posts.insert(0, post);
    }

    final List<String> jsonList = posts.map((p) => jsonEncode(p.toJson())).toList();
    await prefs.setStringList(_key, jsonList);
  }


  Future<void> deletePost(String id) async {
    final prefs = await SharedPreferences.getInstance();
    List<Post> posts = await getPosts();

    posts.removeWhere((p) => p.id == id);

    final List<String> jsonList = posts.map((p) => jsonEncode(p.toJson())).toList();
    await prefs.setStringList(_key, jsonList);
  }
}