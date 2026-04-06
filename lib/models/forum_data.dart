import 'package:flutter/material.dart';

class User {
  final String name;
  final String avatarUrl;

  User({required this.name, required this.avatarUrl});
}

class Answer {
  final User user;
  final String content;
  final DateTime timestamp;
  final bool isBestAnswer;

  Answer({
    required this.user,
    required this.content,
    required this.timestamp,
    this.isBestAnswer = false,
  });
}

class Question {
  final String id;
  final User user;
  final String title;
  final String description;
  final DateTime timestamp;
  final List<String> tags;
  final int answersCount;
  final int views;
  final int upvotes;
  final bool isAnswered;
  final bool isExpert;
  final List<Answer> answers;

  Question({
    required this.id,
    required this.user,
    required this.title,
    required this.description,
    required this.timestamp,
    required this.tags,
    required this.answersCount,
    required this.views,
    required this.upvotes,
    required this.isAnswered,
    required this.isExpert,
    required this.answers,
  });
}

// Dummy Data
final User user1 = User(name: 'Rajesh Kumar', avatarUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704d');
final User user2 = User(name: 'Lakshmi Devi', avatarUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026705d');

final List<Question> dummyQuestions = [
  Question(
    id: '1',
    user: user1,
    title: 'What is the best solar pump for a 5-acre farm?',
    description: 'I have a 5-acre farm and I need a solar pump that can provide enough water for my crops. I am looking for a reliable and affordable option. Any recommendations?',
    timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    tags: ['solar-pumps', '5-acre-farm', 'recommendations'],
    answersCount: 2,
    views: 128,
    upvotes: 12,
    isAnswered: true,
    isExpert: false,
    answers: [
      Answer(
        user: user2,
        content: 'I would recommend the Shakti Solar Pump. It is a reliable and affordable option that is perfect for a 5-acre farm.',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        isBestAnswer: true,
      ),
      Answer(
        user: user1,
        content: 'Thanks for the recommendation! I will check it out.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
      ),
    ],
  ),
  Question(
    id: '2',
    user: user2,
    title: 'How to apply for a solar pump subsidy?',
    description: 'I am interested in applying for a solar pump subsidy, but I am not sure where to start. Can someone please guide me through the process?',
    timestamp: DateTime.now().subtract(const Duration(days: 1)),
    tags: ['subsidy', 'application-process', 'guidance'],
    answersCount: 0,
    views: 64,
    upvotes: 5,
    isAnswered: false,
    isExpert: true,
    answers: [],
  ),
];
