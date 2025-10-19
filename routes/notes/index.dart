import 'dart:convert';
import 'package:dart_frog/dart_frog.dart';
import 'package:note_api/services/note_service.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method == HttpMethod.get) {
    final notes = await MongoService.getNotes();
    return Response.json(body: notes);
  }

  if (context.request.method == HttpMethod.post) {
    final body = await context.request.body();
    final data = jsonDecode(body);
    await MongoService.createNote({
      'title': data['title'],
      'content': data['content'],
      'createdAt': DateTime.now().toIso8601String(),
    });
    return Response.json(body: {'message': 'Note created successfully'});
  }

  return Response(statusCode: 405);
}
