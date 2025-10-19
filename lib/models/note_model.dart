class NoteModel{
  int id;
  String title;
  String content;


  NoteModel({required this.id, required this.title, required this.content});

Map<String, dynamic> toMap()=>{
  'id':id,
  'title':title,
  'content':content,
};

factory NoteModel.fromMap(Map<String, dynamic> map)=>NoteModel(
  id: map['id'] as int,
  title: map['title']as String,
  content:  map['content'] as String,
);

}