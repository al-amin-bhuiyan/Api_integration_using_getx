import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../controlller/post_controller.dart';

class PostDetailsPage extends StatelessWidget {
  final String postID;

  const PostDetailsPage({super.key, required this.postID});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PostController>();
    controller.fetchSinglePost(postID);

    return Scaffold(
      appBar: AppBar(title: const Text("Post Details")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final post = controller.singlePost.value;
        if (post == null) {
          return const Center(child: Text("No data found"));
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Post ID: ${post.id}",
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              Text("User ID: ${post.userId}"),
              const SizedBox(height: 10),
              Text("Title: ${post.title}",
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 8),
              Text(post.body, style: const TextStyle(fontSize: 16)),
            ],
          ),
        );
      }),
    );
  }
}
