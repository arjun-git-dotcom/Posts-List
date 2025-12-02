import 'package:bloc/bloc.dart';
import 'package:posts_list/features/data/repositories/posts_repository.dart';
import 'package:posts_list/features/logic/posts_bloc/posts_events.dart';
import 'package:posts_list/features/logic/posts_bloc/posts_state.dart';

class PostsBloc extends Bloc<PostsEvents, PostsState> {
  final PostsRepository repo;
  int page = 1;
  bool isLoadingMore = false;
  PostsBloc(this.repo) : super(PostsInitial()) {
    on<LoadInitialPosts>(_loadInitialPosts);
    on<LoadMorePosts>(_loadMorePosts);
    on<RefreshPosts>(_refreshPosts);
  }

  Future<void> _loadInitialPosts(
      LoadInitialPosts event, Emitter<PostsState> emit) async {
    emit(PostsLoading());
    try {
      page = 1;
      final posts = await repo.fetchPosts(page);
      emit(PostsLoaded(posts, posts.length == 20));
    } catch (e) {
      emit(PostsError(e.toString()));
    }
  }

  _loadMorePosts(LoadMorePosts event, Emitter<PostsState> emit) async {
    if (state is PostsLoaded && !isLoadingMore) {
      isLoadingMore = true;
      try {
        page++;
        final morePosts = await repo.fetchPosts(page);
        final currentState = state as PostsLoaded;
        emit(PostsLoaded(
            [...currentState.posts, ...morePosts], morePosts.length == 20));
      } catch (e) {
        emit(PostsError(e.toString()));
      }
      isLoadingMore = false;
    }
  }

  _refreshPosts(RefreshPosts event, Emitter<PostsState> emit) async {
    try {
      page = 1;
      final posts = await repo.fetchPosts(page);
      emit(PostsLoaded(posts, posts.length == 20));
    } catch (e) {
      emit(PostsError(e.toString()));
    }
  }
}
