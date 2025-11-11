import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:api_integration/model/post_model.dart';

import '../controlller/post_controller.dart';

class CreatePostPage extends StatelessWidget {
  const CreatePostPage({super.key});

  @override
  Widget build(BuildContext context) {
    final PostController postController = Get.find();

    final TextEditingController userIdController = TextEditingController();
    final TextEditingController titleController = TextEditingController();
    final TextEditingController bodyController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Create Post")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: userIdController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'User ID'),
            ),
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: bodyController,
              decoration: const InputDecoration(labelText: 'Body'),
            ),
            const SizedBox(height: 16),
            Obx(() => postController.isLoading.value
                ? const CircularProgressIndicator()
                : ElevatedButton(
              onPressed: () {
                final post = post_model(
                  id: null,
                  userId: int.parse(userIdController.text),
                  title: titleController.text,
                  body: bodyController.text,
                );
                postController.createPost(post);
              },
              child: const Text('Create Post'),
            )),
          ],
        ),
      ),
    );
  }
}
