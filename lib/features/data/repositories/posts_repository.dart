import 'dart:convert';

import 'package:posts_list/features/data/models/post_model.dart';
import "package:http/http.dart" as http;

class PostsRepository {
  final String baseUrl = "https://jsonplaceholder.typicode.com/posts";

  Future<List<PostModel>> fetchPosts(int page) async {
    final url = Uri.parse("$baseUrl?_page=$page&_limit=20");

    final response = await http.get(url,headers: { "User-Agent":
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36",
    "Accept": "application/json",});

    if (response.statusCode == 200) {
    
      final List list = jsonDecode(response.body);
      return list.map((json) => PostModel.fromJson(json)).toList();
    } else {
        
      throw Exception("Failed to load Posts");
    }
  }
}
