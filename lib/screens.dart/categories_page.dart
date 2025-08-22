import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens.dart/role_based_page.dart';
import 'package:flutter_application_1/screens.dart/skill_based_page.dart';

class CourseCategoriesPage extends StatelessWidget {
  const CourseCategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Top Red Circle & Title
          Container(
            width: double.infinity,
            height: 120,
            color: Colors.white,
            child: Stack(
              children: [
                Positioned(
                  left: -40,
                  top: -40,
                  child: Container(
                    width: 180,
                    height: 180,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                const Positioned(
                  left: 20,
                  top: 40,
                  child: Text(
                    "Courses\nCategories",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Blue Container
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0xFF3D5A80), // Blue
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Skill Based Courses Button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade600,
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 30),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                    context,
                      MaterialPageRoute(
                    builder: (context) => const SkillBasedCoursesPage(),
                      ),
                    ); 
                    },
                    child: const Text(
                      "Skill Based Courses",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Role Based Courses Button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade600,
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 30),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                    context,
                      MaterialPageRoute(
                    builder: (context) => const RoleBasedCoursesPage(),
                      ),
                    ); 
                    },
                    child: const Text(
                      "Role Based Courses",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
