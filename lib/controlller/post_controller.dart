import 'package:get/get.dart';
import '../model/post_model.dart';
import '../model/PostDetailsModel.dart';
import '../api_services/apiServices.dart';

class PostController extends GetxController {
  // Observable list of posts
  var posts = <PostDetailsModel>[].obs;
  var isLoading = false.obs;

  // Single post
  var singlePost = Rxn<PostDetailsModel>();

  @override
  void onInit() {
    fetchPosts();
    super.onInit();
  }

  /// Fetch all posts
  void fetchPosts() async {
    try {
      isLoading(true);
      final result = await apiServices.fetchData();
      posts.assignAll(result);
    } finally {
      isLoading(false);
    }
  }

  /// Fetch single post
  void fetchSinglePost(String id) async {
    final result = await apiServices.singlepost(id);
    if (result != null) singlePost.value = result;
  }

  /// Create new post
  void createPost(post_model model) async {
    final result = await apiServices.createpost(model);
    if (result != null) {
      final newPost = PostDetailsModel(
        id: result.id ?? posts.length + 1,
        userId: result.userId,
        title: result.title,
        body: result.body,
      );
      posts.insert(0, newPost); // insert at top
    }
  }
}
