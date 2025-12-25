import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quizapp/services/auth.dart';
import 'package:quizapp/services/models.dart';
import 'package:rxdart/rxdart.dart';

enum Collections { topics, quizzes, reports }

extension CollectionsExtension on Collections {
  String get name {
    switch (this) {
      case Collections.topics:
        return 'topics';
      case Collections.quizzes:
        return 'quizzes';
      case Collections.reports:
        return 'reports';
    }
  }
}

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<List<Topic>> getTopics() async {
    var ref = _db.collection(Collections.topics.name);

    var snapshot = await ref.get();

    var data = snapshot.docs.map((s) => s.data());
    var topics = data.map((d) => Topic.fromJson(d)).toList();

    return topics;
  }

  Future<Quiz> getQuiz(String quizId) async {
    var ref = _db.collection(Collections.quizzes.name).doc(quizId);
    var snapshot = await ref.get();

    return Quiz.fromJson(snapshot.data() ?? {});
  }

  Stream<Report> streamReport() {
    return AuthService().userStream.switchMap((user) {
      if (user == null) {
        return Stream.fromIterable([Report()]);
      }

      var ref = _db.collection(Collections.reports.name).doc(user.uid);

      return ref.snapshots().map((doc) => Report.fromJson(doc.data()!));
    });
  }

  Future<void> updateUserReport(Quiz quiz) {
    var user = AuthService().user;

    if (user == null) {
      return Future.value();
    }

    var ref = _db.collection(Collections.reports.name).doc(user.uid);

    var data = {
      'total': FieldValue.increment(1),
      'topics': {
        quiz.topic: FieldValue.arrayUnion([quiz.id]),
      },
    };

    return ref.set(data, SetOptions(merge: true));
  }
}
