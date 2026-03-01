import 'package:dio/dio.dart';
import '../models/user_model.dart';
import '../models/post_model.dart';
import '../models/todo_model.dart';

class ApiService {
  ApiService._privateConstructor();

  static final ApiService _instance = ApiService._privateConstructor();
  factory ApiService() {
    return _instance;
  }
  final Dio _dio = Dio(
    BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'),
  );
  Future<List<UserModel>> getUsers() async {
    final response = await _dio.get('/users');

    return (response.data as List)
        .map((user) => UserModel.fromJson(user))
        .toList();
  }

  Future<List<PostModel>> getPosts(String userId) async {
    final response = await _dio.get(
      '/posts',
      queryParameters: {'userId': userId},
    );

    return (response.data as List)
        .map((post) => PostModel.fromJson(post))
        .toList();
  }

  Future<List<TodoModel>> getTodos(String userId) async {
    final response = await _dio.get(
      '/todos',
      queryParameters: {'userId': userId},
    );
    return (response.data as List)
        .map((todo) => TodoModel.fromJson(todo))
        .toList();
  }

  Future<UserModel> getUserById(String userId) async {
    final response = await _dio.get('/users/$userId');
    return UserModel.fromJson(response.data);
  }
}
