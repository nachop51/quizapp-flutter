import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:quizapp/quiz/quiz_state.dart';
import 'package:quizapp/routes.dart';
import 'package:quizapp/services/firestore.dart';
import 'package:quizapp/services/models.dart';
import 'package:quizapp/shared/progress_bar.dart';

class QuizScreen extends StatelessWidget {
  final String quizId;
  const QuizScreen({super.key, required this.quizId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => QuizState(),
      child: FutureBuilder(
        future: FirestoreService().getQuiz(quizId),
        builder: (context, snapshot) {
          var state = Provider.of<QuizState>(context);

          if (snapshot.connectionState == .waiting || !snapshot.hasData) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          final quiz = snapshot.data!;

          return Scaffold(
            appBar: AppBar(
              title: AnimatedProgressBar(value: state.progress),
              leading: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(LucideIcons.x400),
              ),
            ),
            body: PageView.builder(
              physics: const NeverScrollableScrollPhysics(),
              scrollDirection: Axis.vertical,
              controller: state.controller,
              onPageChanged: (index) {
                state.progress = (index - 1) / (quiz.questions.length);
              },
              itemBuilder: (context, index) {
                if (index == 0) {
                  return StartPage(quiz: quiz);
                }
                if (index == quiz.questions.length + 1) {
                  return CongratsPage(quiz: quiz);
                }

                return QuestionPage(question: quiz.questions[index - 1]);
              },
            ),
          );
        },
      ),
    );
  }
}

class StartPage extends StatelessWidget {
  final Quiz quiz;
  const StartPage({super.key, required this.quiz});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<QuizState>(context);

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: .start,
        spacing: 12,
        children: [
          Text(quiz.title, style: Theme.of(context).textTheme.headlineLarge),
          const Divider(),
          Text(quiz.description, style: Theme.of(context).textTheme.bodyLarge),

          Container(
            margin: const EdgeInsets.only(top: 20),
            child: OverflowBar(
              alignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: state.nextPage,
                  label: const Text('Start Quiz'),
                  icon: const Icon(LucideIcons.play),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CongratsPage extends StatelessWidget {
  final Quiz quiz;
  const CongratsPage({super.key, required this.quiz});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Wrap(
            children: [
              Text('Congrats! You completed the '),
              Text(
                quiz.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(' quiz!'),
            ],
          ),
          const Divider(),

          Image.asset('assets/congrats.gif'),

          const Divider(),

          ElevatedButton.icon(
            style: TextButton.styleFrom(backgroundColor: Colors.green),
            icon: const Icon(LucideIcons.check400),
            label: const Text('Mark Complete!'),
            onPressed: () {
              FirestoreService().updateUserReport(quiz);
              Navigator.pushNamedAndRemoveUntil(
                context,
                RoutesNames.home,
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}

class QuestionPage extends StatelessWidget {
  final Question question;
  const QuestionPage({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<QuizState>(context);

    return Column(
      mainAxisAlignment: .end,
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            alignment: Alignment.center,
            child: Text(
              question.text,
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
          ),
        ),

        Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: .spaceEvenly,
            children: question.options.map((option) {
              return Container(
                height: 90,
                margin: const EdgeInsets.only(bottom: 10),
                color: Colors.black26,
                child: InkWell(
                  onTap: () {
                    state.selected = option;
                    _bottomSheet(context, option, state);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(
                          state.selected == option
                              ? LucideIcons.circleDot
                              : LucideIcons.circle,
                        ),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(left: 16),
                            child: Text(
                              option.value,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  void _bottomSheet(BuildContext context, Option option, QuizState state) {
    bool correct = option.correct;

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return LayoutBuilder(
          builder: (context, box) {
            return Container(
              height: 250,
              width: box.maxWidth,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: .spaceAround,
                crossAxisAlignment: .center,
                children: [
                  Text(
                    correct ? 'Correct!' : 'Wrong!',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: correct ? Colors.green : Colors.red,
                    ),
                  ),
                  Text(
                    option.detail,
                    style: const TextStyle(fontSize: 18, color: Colors.white54),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: correct ? Colors.green : Colors.red,
                    ),
                    onPressed: () {
                      if (correct) {
                        state.nextPage();
                      }
                      Navigator.pop(context);
                    },
                    child: Text(
                      correct ? 'Great!' : 'Try Again',
                      style: const TextStyle(
                        color: Colors.white,
                        letterSpacing: 1.5,
                        fontWeight: .bold,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
