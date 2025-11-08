import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'topic_model.dart';
import 'topic_detail_screen.dart';

class TopicsScreen extends StatefulWidget {
  final String title;
  final String fileName;

  const TopicsScreen({super.key, required this.title, required this.fileName});

  @override
  State<TopicsScreen> createState() => _TopicsScreenState();
}

class _TopicsScreenState extends State<TopicsScreen> {
  List<Topic> topics = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadTopics();
  }

  Future<void> loadTopics() async {
    try {
      // Dynamically load JSON file for the selected course
      final data = await rootBundle.loadString('assets/${widget.fileName}');
      final List<dynamic> jsonResult = json.decode(data);
      setState(() {
        topics = jsonResult.map((e) => Topic.fromJson(e)).toList();
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Error loading topics: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: topics.length,
              itemBuilder: (context, index) {
                final topic = topics[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: ListTile(
                    title: Text(
                      topic.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(topic.description),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TopicDetailScreen(topic: topic),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
