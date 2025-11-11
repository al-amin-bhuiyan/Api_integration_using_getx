import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:api_integration/Post_Details/postDetails.dart';
import 'package:api_integration/pages/post_page.dart';

import '../controlller/post_controller.dart';

class MyHomePage extends StatelessWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final PostController postController = Get.put(PostController());

    return Scaffold(
      body: Obx(() {
        if (postController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (postController.posts.isEmpty) {
          return const Center(child: Text("No posts available"));
        }

        return ListView.builder(
          itemCount: postController.posts.length,
          itemBuilder: (context, index) {
            var value = postController.posts[index];
            return InkWell(
              onTap: () => Get.to(() => PostDetailsPage(postID: value.id.toString())),
              child: Card(
                child: ListTile(
                  leading: Text("${value.id}"),
                  title: Text(value.title),
                  subtitle: Text(value.body),
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          var result = await Get.to(() => const CreatePostPage());
          if (result == true) {
            postController.fetchPosts();
            print("Created post");
          }
        },
        child: const Icon(Icons.add),
        tooltip: "Create Post",
      ),
    );
  }
}
