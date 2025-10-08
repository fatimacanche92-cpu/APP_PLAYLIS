import 'package:flutter/material.dart';
import 'package:googleapis/youtube/v3.dart';

class PlaylistDetailsListView extends StatelessWidget {
  const PlaylistDetailsListView({required this.playlistItems});

  final List<PlaylistItem> playlistItems;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: playlistItems.length,
      itemBuilder: (context, index) {
        final item = playlistItems[index];
        return Card(
          child: ListTile(
            leading: item.snippet?.thumbnails?.default_?.url != null
                ? Image.network(item.snippet!.thumbnails!.default_!.url!)
                : null,
            title: Text(item.snippet?.title ?? 'No Title'),
            subtitle: Text(item.snippet?.description ?? 'No Description'),
          ),
        );
      },
    );
  }
}
