import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens.dart/categories_page.dart';

class WelcomeMessagePage extends StatelessWidget {
  const WelcomeMessagePage({super.key});

  static const Color kBlue = Color(0xFF3B5377);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // Disable back navigation
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(
            children: [
              // Top-left red curved header with greeting
              Align(
                alignment: Alignment.topLeft,
                child: Container(
                  height: 120,
                  width: 180,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(120),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                  child: const Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Hey\nprogrammers !!",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        height: 1.1,
                      ),
                    ),
                  ),
                ),
              ),

              // Main card
              Column(
                children: [
                  const SizedBox(height: 90),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                      decoration: BoxDecoration(
                        color: kBlue,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: const [
                          BoxShadow(
                            offset: Offset(0, 8),
                            blurRadius: 20,
                            color: Color(0x1A000000),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            "Let's enjoy our journey",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Scrollable message text
                          Expanded(
                            child: SingleChildScrollView(
                              child: const Text(
                                "Welcome to Training Trains Mentor 🚀\n"
              "This is your space to learn, challenge yourself, and grow — one quiz at a time.\n\n"
              "No long lectures, no boring notes — just fun, interactive questions that help you sharpen your skills and boost your confidence.\n\n"
              "Learning doesn’t have to be hard — it can be exciting, fast, and full of rewards.\n\n"
              "So pick a course, dive into the questions, and start building your skills today.\n\n"
              "Here, learning is fun and simple!\n"
              "Answer quizzes, test your knowledge, and grow step by step.\n"
              "No stress, no long notes — just quick questions to sharpen your skills.\n"
              "Let’s learn, play, and achieve together. 🌟",
                                textAlign: TextAlign.justify,
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Let's Start button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                               Navigator.push(
                              context,
                               MaterialPageRoute(
                              builder: (context) => const CourseCategoriesPage(),
                             ),
                               ); 
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                padding: const EdgeInsets.symmetric(vertical: 14),
                              ),
                              child: const Text(
                                "Let's Start",
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
