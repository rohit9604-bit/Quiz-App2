import 'package:flutter/material.dart';
import 'package:quiz_app/Start_Screen.dart';
import 'package:quiz_app/questionscreen.dart';
import 'package:quiz_app/result_screen.dart';
import 'data/questions.dart';

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> with TickerProviderStateMixin {
  List<String> selectedAnswers = [];
  Widget? activeScreen;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    activeScreen = StartScreen(switchToQuestions);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      _fadeController.reset();
      setState(() {
        activeScreen = ResultScreen(
          chosenAnswers: selectedAnswers,
          onRestart: restartQuiz,
        );
      });
      _fadeController.forward();
    }
  }

  void switchToQuestions() {
    _fadeController.reset();
    setState(() {
      activeScreen = QuestionScreen(onAnswerSelected: chooseAnswer);
    });
    _fadeController.forward();
  }

  void restartQuiz() {
    selectedAnswers.clear();
    _fadeController.reset();
    setState(() {
      activeScreen = StartScreen(switchToQuestions);
    });
    _fadeController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Quiz',
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Roboto'),
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF667eea),
                Color(0xFF764ba2),
                Color(0xFF6B73FF),
                Color(0xFF9A9CE1),
              ],
              stops: [0.0, 0.3, 0.7, 1.0],
            ),
          ),
          child: FadeTransition(opacity: _fadeAnimation, child: activeScreen),
        ),
      ),
    );
  }
}
