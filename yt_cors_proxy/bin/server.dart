import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';
import 'package:shelf_cors_headers/shelf_cors_headers.dart';
import 'package:http/http.dart' as http;

final _router = Router()
  ..get('/<path|.*>', (Request request, String path) async {
    try {
      final url = Uri.parse('https://i.ytimg.com/$path');
      final resp = await http.get(url);

      return Response(resp.statusCode,
          body: resp.bodyBytes,
          headers: {
            ...resp.headers,
            'Access-Control-Allow-Origin': '*',
          });
    } catch (e) {
      return Response.internalServerError(body: e.toString());
    }
  });

void main() async {
  final port = int.parse(Platform.environment['PORT'] ?? '8080');
  final handler = const Pipeline()
      .addMiddleware(corsHeaders())
      .addHandler(_router);

  final server = await io.serve(handler, '0.0.0.0', port);
  print('Server listening on port ${server.port}');
}
