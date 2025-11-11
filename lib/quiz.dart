import 'package:first_app/data/questions.dart';

import 'package:first_app/questions_screen.dart';

import 'package:flutter/material.dart';

import 'package:first_app/start_screen.dart';

import 'package:first_app/results_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers = [];
  var activeScreen = 'start-screen';

  void switchScreen() {
    setState(() {
      activeScreen = 'questions-screen';
    });
  }
  
  void chooseAnswers(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'results-screen';
      });
    }
  }
   // 👇 هاي الفنكشن بتصفّر كلشي وبترجعك للبداية
   void restartQuiz() {
    setState(() {
      selectedAnswers = [];
      activeScreen = 'start-screen';
    });
  }

  @override
  Widget build(context) {
    Widget screenwidget = StartScreen(switchScreen);

    if (activeScreen == 'questions-screen') {
      screenwidget = QuestionsScreen(onSelectAnswer: chooseAnswers);
    }

    if (activeScreen == 'results-screen') {
      screenwidget = ResultsScreen(
        chosenAnswers: selectedAnswers,
        onRestart: restartQuiz,  // 👈 مرّرنا الفنكشن
        );
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 63, 13, 151),
                Color.fromARGB(255, 121, 9, 159),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: screenwidget,
        ),
      ),
    );
  }
}
