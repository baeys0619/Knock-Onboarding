import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'data/repository/post_repository.dart';
import 'bloc/post_bloc.dart';
import 'bloc/post_detail_bloc.dart';
import 'ui/pages/post_list_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    final postRepository = PostRepository();

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => postRepository),
      ],
      child: MultiBlocProvider(
        providers: [

          BlocProvider(
            create: (context) => PostBloc(repository: postRepository),
          ),

          BlocProvider(
            create: (context) => PostDetailBloc(repository: postRepository),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: '게시판 미션',
          theme: ThemeData(
            scaffoldBackgroundColor: Colors.white,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              elevation: 0,
            ),
            useMaterial3: true,
          ),
          home: const PostListPage(),
        ),
      ),
    );
  }
}