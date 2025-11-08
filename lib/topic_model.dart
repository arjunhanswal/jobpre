class Topic {
  final String title;
  final String description;
  final String definition;
  final String codeSnippet;
  final String realExample;
  final String question;
  final String answer;
  final String videoUrl;

  Topic({
    required this.title,
    required this.description,
    required this.definition,
    required this.codeSnippet,
    required this.realExample,
    required this.question,
    required this.answer,
    required this.videoUrl,
  });

  factory Topic.fromJson(Map<String, dynamic> json) {
    return Topic(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      definition: json['definition'] ?? '',
      codeSnippet: json['codeSnippet'] ?? '',
      realExample: json['realExample'] ?? '',
      question: json['question'] ?? '',
      answer: json['answer'] ?? '',
      videoUrl: json['videoUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'definition': definition,
      'codeSnippet': codeSnippet,
      'realExample': realExample,
      'question': question,
      'answer': answer,
      'videoUrl': videoUrl,
    };
  }
}
