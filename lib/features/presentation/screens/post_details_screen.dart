import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
import 'package:posts_list/features/constants/app_colors.dart';
import 'package:posts_list/features/data/models/post_model.dart';

class PostDetailsScreen extends StatelessWidget {
  final PostModel post;

  const PostDetailsScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  
  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: kAppBarColor,
      title: SizedBox(
        height: 30,
        child: Marquee(
          text: '${post.title}   ',
          velocity: 30,
        ),
      ),
    );
  }

  
  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Hero(
            tag: "post-title-${post.id}",
            child: Material(
              color: Colors.transparent,
              child: Text(
                post.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          Text(
            "Post No: ${post.id}",
            style: TextStyle(color: kgreyColor),
          ),

          const SizedBox(height: 24),

          Text(
            post.body,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
