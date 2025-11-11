class PostDetailsModel{
  final int id;
  final int userId;
  final String body;
  final String title;

  PostDetailsModel({
    required this.id,
    required this.userId,
    required this.body,
    required this.title
});

  factory PostDetailsModel.formJson(Map<String,dynamic>json){
    return PostDetailsModel(id: json['id']
        , userId:json['userId'], body: json['body'],
        title: json['title']);
  }

}