import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SuggestionScreen(),
    );
  }
}

class SuggestionScreen extends StatefulWidget {
  SuggestionScreen({super.key});

  @override
  State<SuggestionScreen> createState() => _SuggestionScreenState();
}

class _SuggestionScreenState extends State<SuggestionScreen> {
  String suggestion = "Press any button to get a suggestion!";

  // Activity suggestions
  final List<String> activitySuggestions = [
    "Try a short walk in a new place.",
    "Clean and organize your desk today.",
    "Call a friend you miss.",
    "Listen to your favorite music for 10 minutes.",
  ];

  // Meal suggestions
  final List<String> mealSuggestions = [
    "Suggested meal: Grilled chicken with rice.",
    "Suggested meal: Burger with fries.",
    "Suggested meal: Pasta with white sauce.",
    "Suggested meal: Salad with tuna and bread.",
  ];

  // Learning suggestions
  final List<String> learningSuggestions = [
    "Learn 5 new English words today.",
    "Watch a short programming tutorial.",
    "Read about Flutter basics for 15 minutes.",
    "Practice one simple coding exercise.",
  ];

  int activityIndex = 0;
  int mealIndex = 0;
  int learningIndex = 0;

  void suggestActivity() {
    setState(() {
      suggestion = activitySuggestions[activityIndex];
      activityIndex++;

      if (activityIndex >= activitySuggestions.length) {
        activityIndex = 0;
      }
    });
  }

  void suggestMeal() {
    setState(() {
      suggestion = mealSuggestions[mealIndex];
      mealIndex++;

      if (mealIndex >= mealSuggestions.length) {
        mealIndex = 0;
      }
    });
  }

  void suggestLearning() {
    setState(() {
      suggestion = learningSuggestions[learningIndex];
      learningIndex++;

      if (learningIndex >= learningSuggestions.length) {
        learningIndex = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text("Daily Suggestions"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 6,
                    color: Colors.black12,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Text(
                suggestion,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: suggestActivity,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text(
                  "Suggest Activity",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: suggestMeal,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text(
                  "Suggest Meal",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: suggestLearning,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text(
                  "Suggest Learning",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
