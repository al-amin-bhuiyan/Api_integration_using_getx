import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/PostDetailsModel.dart';
import '../model/post_model.dart';
import '../utils/endpoint.dart';

class apiServices {
  // Fetch all posts
  static Future<List<PostDetailsModel>> fetchData() async {
    final response = await http.get(endpoint.allpost);
    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body) as List;
      return jsonData.map((json) => PostDetailsModel.formJson(json)).toList();
    }
    return [];
  }

  // Fetch single post
  static Future<PostDetailsModel?> singlepost(String id) async {
    final response = await http.get(Uri.parse('${endpoint.singlepost}/$id'));
    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      return PostDetailsModel.formJson(decoded);
    } else {
      print('Error: ${response.body}');
    }
  }

  // Create post
  static Future<post_model?> createpost(post_model model) async {
    final response = await http.post(
      endpoint.post_req,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(model.toJson()),
    );

    if (response.statusCode == 201) {
      final decode = jsonDecode(response.body);
      return post_model.fromJson(decode);
    } else {
      print('Error: ${response.statusCode} - ${response.body}');
    }
  }
}
