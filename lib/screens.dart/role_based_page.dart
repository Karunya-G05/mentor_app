import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens.dart/role_test_page.dart';


class RoleBasedCoursesPage extends StatelessWidget {
  const RoleBasedCoursesPage({super.key});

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
                    "Role\nBased\nCourses",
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
                          buildCourseButton(context,"Frontend Developer"),
                          buildCourseButton(context,"Backend Developer"),
                          buildCourseButton(context,"DevOps Beginner"),
                          buildCourseButton(context,"Full Stack Developer"),
                          buildCourseButton(context,"API Design"),
                          buildCourseButton(context,"QA/Test Engineer"),
                          buildCourseButton(context,"AI Engineer"),
                          buildCourseButton(context,"Data Analyst"),
                          buildCourseButton(context,"Android Developer"),
                          buildCourseButton(context,"iOS Developer"),
                          buildCourseButton(context,"PostgreSQL Specialist"),
                          buildCourseButton(context,"Blockchain Developer"),
                          buildCourseButton(context,"Cyber Security Specialist"),
                          buildCourseButton(context,"Software Architect"),
                          buildCourseButton(context,"UX(UI/UX) Designer"),
                          buildCourseButton(context,"Game Developer"),
                          buildCourseButton(context,"Technical Writer"),
                          buildCourseButton(context,"Developer Relations Engineer"),
                          buildCourseButton(context,"MLOps Engineer"),
                          buildCourseButton(context,"Product Manager"),
                          buildCourseButton(context,"Engineering Manager"),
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
              builder: (context) => RoleTestPage(courseName: title),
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
