import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:posts_list/features/constants/app_colors.dart';
import 'package:posts_list/features/logic/posts_bloc/posts_bloc.dart';
import 'package:posts_list/features/logic/posts_bloc/posts_events.dart';
import 'package:posts_list/features/logic/posts_bloc/posts_state.dart';
import 'package:posts_list/features/presentation/screens/post_details_screen.dart';
import 'package:posts_list/features/presentation/widgets/loading_indicator.dart';
import 'package:posts_list/features/presentation/widgets/post_item.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    context.read<PostsBloc>().add(LoadInitialPosts());

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      context.read<PostsBloc>().add(LoadMorePosts());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: BlocBuilder<PostsBloc, PostsState>(
        builder: (context, state) {
          if (state is PostsLoading) return const LoadingIndicator();
          if (state is PostsError) return _buildErrorWidget();
          if (state is PostsLoaded) return _buildPostsList(state);
          return const SizedBox();
        },
      ),
    );
  }



  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: kAppBarColor,
      title: Text(
        "Posts",
        style: TextStyle(
          color: kPrimaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 30),
          const Icon(Icons.warning, color: kyellowColor, size: 60),
          const SizedBox(height: 10),
          Text('Failed to Load Posts',
              style: TextStyle(color: kredColor, fontSize: 25)),
          const SizedBox(height: 4),
          const Text('Network Error. Please check your connection',
              style: TextStyle(color: kgreyColor)),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kAppBarColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            onPressed: () =>
                context.read<PostsBloc>().add(LoadInitialPosts()),
            child: Text('Retry', style: TextStyle(color: kPrimaryColor)),
          ),
        ],
      ),
    );
  }

  Widget _buildPostsList(PostsLoaded state) {
    return RefreshIndicator(
      onRefresh: () async =>
          context.read<PostsBloc>().add(RefreshPosts()),
      child: ListView.separated(
        controller: _scrollController,
        itemCount: state.hasMore ? state.posts.length + 1 : state.posts.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          if (index < state.posts.length) {
            return InkWell(
              onTap: () => _openDetails(state.posts[index]),
              child: PostItem(post: state.posts[index]),
            );
          } else {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  CircularProgressIndicator(color: kblueColor),
                  SizedBox(height: 8),
                  Text('Loading more posts...',
                      style: TextStyle(color: kgreyColor)),
                ],
              ),
            );
          }
        },
      ),
    );
  }

  void _openDetails(post) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, __, ___) => PostDetailsScreen(post: post),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }
}
