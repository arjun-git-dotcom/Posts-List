import 'package:flutter/material.dart';
import 'package:posts_list/features/data/models/post_model.dart';

class PostItem extends StatelessWidget {
  final PostModel post;
  const PostItem({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Hero(
          tag: "post-title-${post.id}",
          child: Material(
              color: Colors.transparent,
              child: Text(
                post.title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ))),
      subtitle: Text(post.body),
    );
  }
}
