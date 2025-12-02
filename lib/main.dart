import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:posts_list/features/data/repositories/posts_repository.dart';
import 'package:posts_list/features/logic/posts_bloc/posts_bloc.dart';
import 'package:posts_list/features/presentation/screens/posts_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final PostsRepository repo = PostsRepository();
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
        home: BlocProvider(
            create: (_) => PostsBloc(repo), child: const PostsScreen()));
  }
}
