import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:googleapis/youtube/v3.dart';
import 'package:http/http.dart' as http;

class AuthedUserPlaylists extends ChangeNotifier {
  YouTubeApi? _api;

  // Setter para asignar cliente autenticado
  set authClient(http.Client client) {
    _api = YouTubeApi(client);
    _loadPlaylists();
  }

  bool get isLoggedIn => _api != null;

  String? _error;
  String? get error => _error;

  final List<Playlist> _playlists = [];
  List<Playlist> get playlists => UnmodifiableListView(_playlists);

  final Map<String, List<PlaylistItem>> _playlistItems = {};
  List<PlaylistItem> playlistItems({required String playlistId}) {
    if (!_playlistItems.containsKey(playlistId)) {
      _playlistItems[playlistId] = [];
      _retrievePlaylist(playlistId);
    }
    return UnmodifiableListView(_playlistItems[playlistId]!);
  }

  // Método para cerrar sesión
  void signOut() {
    _api = null;
    _playlists.clear();
    _error = null;
    notifyListeners();
  }
  Future<void> _loadPlaylists() async {
    try {
      String? nextPageToken;
      _playlists.clear();
      _error = null;

      do {
        final response = await _api!.playlists.list(
          ['snippet', 'contentDetails', 'id'],
          mine: true,
          maxResults: 50,
          pageToken: nextPageToken,
        );
        _playlists.addAll(response.items!);
        _playlists.sort((a, b) => a.snippet!.title!
            .toLowerCase()
            .compareTo(b.snippet!.title!.toLowerCase()));
        notifyListeners();
        nextPageToken = response.nextPageToken;
      } while (nextPageToken != null);
    } catch (e) {
      _error = 'Error al cargar playlists. ¿Tienes un canal de YouTube?';
      debugPrint('Error al cargar playlists: $e');
      notifyListeners();
    }
  }

  Future<void> _retrievePlaylist(String playlistId) async {
    try {
      String? nextPageToken;
      do {
        final response = await _api!.playlistItems.list(
          ['snippet', 'contentDetails'],
          playlistId: playlistId,
          maxResults: 25,
          pageToken: nextPageToken,
        );
        final items = response.items;
        if (items != null) {
          _playlistItems[playlistId]!.addAll(items);
        }
        notifyListeners();
        nextPageToken = response.nextPageToken;
      } while (nextPageToken != null);
    } catch (e) {
      debugPrint('Error al recuperar la playlist $playlistId: $e');
      notifyListeners();
    }
  }
}
