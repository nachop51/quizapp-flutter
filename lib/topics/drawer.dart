import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quizapp/quiz/quiz.dart';
import 'package:quizapp/services/models.dart';

class TopicDrawer extends StatelessWidget {
  final List<Topic> topics;
  const TopicDrawer({super.key, required this.topics});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: topics.length,
        itemBuilder: (context, index) {
          final topic = topics[index];

          return Column(
            crossAxisAlignment: .start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  topic.title,
                  style: const TextStyle(fontSize: 18, fontWeight: .bold),
                ),
              ),
              QuizList(topic: topic),
            ],
          );
        },
        separatorBuilder: (context, index) => const Divider(),
      ),
    );
  }
}

class QuizList extends StatelessWidget {
  final Topic topic;
  const QuizList({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: topic.quizzes.map((quiz) {
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          elevation: 4,
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: InkWell(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return QuizScreen(quizId: quiz.id);
                  },
                ),
              );
            },
            child: ListTile(
              title: Text(
                quiz.title,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              subtitle: Text(
                quiz.description,
                overflow: .fade,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              leading: QuizBadge(topic: topic, quizId: quiz.id),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class QuizBadge extends StatelessWidget {
  final Topic topic;
  final String quizId;

  const QuizBadge({super.key, required this.topic, required this.quizId});

  @override
  Widget build(BuildContext context) {
    Report report = Provider.of<Report>(context);
    List completed = report.topics[topic.id] ?? [];

    if (completed.contains(quizId)) {
      return const Icon(Icons.check_circle, color: Colors.green);
    }

    return const Icon(Icons.radio_button_unchecked, color: Colors.grey);
  }
}
