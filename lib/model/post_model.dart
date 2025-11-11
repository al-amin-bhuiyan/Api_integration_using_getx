class post_model{
  final int? id;
  final int userId;
  final String title;
  final String body;

  post_model({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,

  });
  factory post_model.fromJson(Map<String,dynamic>json)=>
     post_model(id: json['id'], userId: json['userId']
        , title: json['title'],
        body: json['body']);
    Map<String,dynamic>toJson()=>{
      'userId':userId,
      'title':title,
      'body':body

    };
  }
