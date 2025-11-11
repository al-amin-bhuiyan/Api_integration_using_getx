import 'package:api_integration/utils/config.dart';

class endpoint{
  static Uri allpost=Uri.parse('${ApiConfig.baseUrl}/posts');
  static Uri post_req=Uri.parse('${ApiConfig.baseUrl}/posts');
  static String singlepost='${allpost}/';
}