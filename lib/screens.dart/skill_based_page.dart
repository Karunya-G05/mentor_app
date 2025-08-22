import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens.dart/skill_test_page.dart';

class SkillBasedCoursesPage extends StatelessWidget {
  const SkillBasedCoursesPage({super.key});

  static const Color kBlue = Color(0xFF3B5377);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Top-left red header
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
                padding: const EdgeInsets.all(16),
                child: const Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    "skill\nBased\nCourses",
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

            // Main blue card with scrollable buttons
            Column(
              children: [
                const SizedBox(height: 100),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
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
                    child: SingleChildScrollView(   // 👈 scrollable container
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          buildCourseButton(context,"JavaScript"),
                          buildCourseButton(context,"TypeScript"),
                          buildCourseButton(context,"Node.js"),
                          buildCourseButton(context,"React"),
                          buildCourseButton(context,"Vue.js"),
                          buildCourseButton(context,"Angular"),
                          buildCourseButton(context,"GraphQL"),
                          buildCourseButton(context,"PHP"),
                          buildCourseButton(context,"Python"),
                          buildCourseButton(context,"Java"),
                          buildCourseButton(context,"c++"),
                          buildCourseButton(context,"Go"),
                          buildCourseButton(context,"Rust"),
                          buildCourseButton(context,"SQL"),
                          buildCourseButton(context,"MongoDB"),
                          buildCourseButton(context,"Redis"),
                          buildCourseButton(context,"Docker"),
                          buildCourseButton(context,"Kubernetes"),
                          buildCourseButton(context,"Linux"),
                          buildCourseButton(context,"AWS"),
                          buildCourseButton(context,"Cloudflare"),
                          buildCourseButton(context,"Terraform"),
                          buildCourseButton(context,"Spring Boot"),
                          buildCourseButton(context,"System Design"),
                          buildCourseButton(context,"Computer Science"),
                          buildCourseButton(context,"Fundamentals of DSA"),
                          buildCourseButton(context,"Design system"),
                          buildCourseButton(context,"Software Design & Architecture"),
                          buildCourseButton(context,"Code Review"),
                          buildCourseButton(context,"API Security"),
                          buildCourseButton(context,"Prompt Engineering"),
                          buildCourseButton(context,"AI Agents"),
                          buildCourseButton(context,"AI Red Teaming"),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Reusable button widget
  Widget buildCourseButton(BuildContext context, String title) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SkillTestPage(courseName: title),
            ),
          ); 
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF4E688F),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
}
