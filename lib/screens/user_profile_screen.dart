import 'package:flutter/material.dart';
import 'package:userhub_noragmi/models/post_model.dart';
import 'package:userhub_noragmi/models/todo_model.dart';
import 'package:userhub_noragmi/models/user_model.dart';
import '../services/api_service.dart';

class UserProfileScreen extends StatefulWidget {
  final String userId;
  const UserProfileScreen({super.key, required this.userId});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  late Future<List<dynamic>> postsFuture;
  late Future<UserModel> userFuture;
  late Future<List<dynamic>> todosFuture;

  @override
  void initState() {
    super.initState();
    postsFuture = ApiService().getPosts(widget.userId);
    userFuture = ApiService().getUserById(widget.userId);
    todosFuture = ApiService().getTodos(widget.userId);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'User ${widget.userId}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'posts'),
              Tab(text: 'Todos'),
            ],
          ),
        ),
        body: Column(
          children: [
            //Header
            FutureBuilder(
              future: userFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: CircularProgressIndicator(),
                  );
                }
                if (snapshot.hasError) {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('Error loading user info'),
                  );
                }
                final user = snapshot.data as UserModel;
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Card(
                    color: Colors.grey.shade50,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(16),
                    ),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.phone, size: 18),
                              const SizedBox(width: 8),
                              Text(user.phone),
                            ],
                          ),

                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.language, size: 18),
                              const SizedBox(width: 8),
                              Text(user.website),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.home, size: 18),
                              const SizedBox(width: 8),
                              Text(user.address.city),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

            //Tabs Content
            Expanded(
              child: TabBarView(
                children: [
                  FutureBuilder(
                    future: postsFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return const Center(child: Text('Error loading posts'));
                      }
                      final posts = snapshot.data as List<PostModel>;
                      return ListView.builder(
                        itemCount: posts.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            title: Text(posts[index].title),
                            subtitle: Text(posts[index].body),
                          );
                        },
                      );
                    },
                  ),
                  FutureBuilder(
                    future: todosFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return const Center(
                          child: Text("Error loadding todos"),
                        );
                      }
                      final todos = snapshot.data as List<TodoModel>;
                      return ListView.builder(
                        itemCount: todos.length,
                        itemBuilder: (context, index) {
                          final todo = todos[index];

                          return ListTile(
                            leading: Icon(
                              todo.completed
                                  ? Icons.check_circle
                                  : Icons.cancel,
                              color: todo.completed ? Colors.green : Colors.red,
                            ),
                            title: Text(todo.title),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
