import 'dart:io';
import 'dart:convert'; // <- necesario para utf8.decoder

import 'package:http/http.dart';
import 'package:test/test.dart';

void main() {
  final port = '8080';
  final host = 'http://0.0.0.0:$port';
  late Process p;

  setUp(() async {
    p = await Process.start(
      'dart',
      ['run', 'bin/server.dart'],
      environment: {'PORT': port},
    );
    // Wait for server to start and print to stdout.
    await p.stdout
    .transform(utf8.decoder)
    .firstWhere((line) => line.contains('Server listening on port'));
  });

  tearDown(() => p.kill());

  test('Solicitud de proxy exitosa', () async {
    // URL de una miniatura de YouTube válida
    final imageUrl = '/vi/sNhhvQGsMEc/hqdefault.jpg';
    final response = await get(Uri.parse('$host$imageUrl'));

    expect(response.statusCode, 200);
    expect(response.headers['content-type'], startsWith('image/'));
    expect(response.headers['access-control-allow-origin'], '*');
  });

  test('Solicitud de proxy fallida (404 Not Found)', () async {
    // URL de una imagen que no existe
    final imageUrl = '/vi/invalid-id/hqdefault.jpg';
    final response = await get(Uri.parse('$host$imageUrl'));

    // El servidor proxy debe devolver el mismo código de estado que el servidor de origen.
    expect(response.statusCode, 404);
    expect(response.headers['access-control-allow-origin'], '*');
  });
}
