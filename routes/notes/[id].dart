import 'package:dart_frog/dart_frog.dart';
import 'package:note_api/services/note_service.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  switch (context.request.method) {
    case HttpMethod.get:
      final note = await MongoService.getNoteId(id);
      if (note == null) {
        return Response.json(body: {'error': 'Note not found'}, statusCode: 404);
      }
      return Response.json(body: note);

    case HttpMethod.put:
      final body = await context.request.json() as Map<String, dynamic>;
      await MongoService.updateNote(id, body);
      return Response.json(body: {'message': 'Note updated successfully'});

    case HttpMethod.delete:
      await MongoService.deleteNote(id);
      return Response.json(body: {'message': 'Note deleted successfully'});

    default:
      return Response(statusCode: 405);
  }
}
