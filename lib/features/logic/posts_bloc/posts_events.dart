import 'package:equatable/equatable.dart';

abstract class PostsEvents  extends Equatable{

    @override
  List<Object> get props => [];

}

class LoadInitialPosts extends PostsEvents{}
class LoadMorePosts extends PostsEvents{}
class RefreshPosts extends PostsEvents{}