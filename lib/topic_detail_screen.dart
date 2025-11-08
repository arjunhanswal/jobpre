import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'topic_model.dart';
import 'package:flutter/services.dart';

class TopicDetailScreen extends StatefulWidget {
  final Topic topic;
  const TopicDetailScreen({super.key, required this.topic});

  @override
  State<TopicDetailScreen> createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends State<TopicDetailScreen> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    final videoId = YoutubePlayer.convertUrlToId(widget.topic.videoUrl);
    _controller = YoutubePlayerController(
      initialVideoId: videoId ?? '',
      flags: const YoutubePlayerFlags(autoPlay: false),
    );
  }

  void copyCode() {
    Clipboard.setData(ClipboardData(text: widget.topic.codeSnippet));
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Code copied!')));
  }

  @override
  Widget build(BuildContext context) {
    final topic = widget.topic;
    return Scaffold(
      appBar: AppBar(title: Text(topic.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            YoutubePlayer(controller: _controller),
            const SizedBox(height: 16),
            Text(
              "📘 Definition",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(topic.definition),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(
                  "💻 Code Snippet",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                IconButton(
                  onPressed: copyCode,
                  icon: const Icon(Icons.copy, size: 18),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(topic.codeSnippet),
            ),
            const SizedBox(height: 16),
            Text(
              "🌍 Real Example",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(topic.realExample),
            const SizedBox(height: 16),
            Text(
              "❓ Interview Question",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(topic.question),
            const SizedBox(height: 8),
            Text("💡 Answer", style: Theme.of(context).textTheme.titleMedium),
            Text(topic.answer),
          ],
        ),
      ),
    );
  }
}
