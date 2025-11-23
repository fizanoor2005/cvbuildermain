import 'package:cv_builder_main/models/resume_model.dart';
import 'package:flutter/material.dart';


class PreviewSection extends StatelessWidget {
  final PersonalInfo personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<String> skills;
  final int selectedTemplateIndex;
  final VoidCallback onChooseTemplate;

  const PreviewSection({
    super.key,
    required this.personalInfo,
    required this.experiences,
    required this.education,
    required this.skills,
    required this.selectedTemplateIndex,
    required this.onChooseTemplate,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        final isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 1200;

        return Padding(
          padding:  EdgeInsets.only(left: 20,right: 20),
          child: Container(
            width: double.infinity,
            constraints: BoxConstraints(
              minHeight: isMobile ? 300 : 400,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.visibility,
                  size: isMobile ? 48 : 64,
                  color: Colors.grey.shade400,
                ),
                SizedBox(height: isMobile ? 16 : 20),
                Text(
                  'Resume Preview',
                  style: TextStyle(
                    fontSize: isMobile ? 20 : 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade600,
                  ),
                ),
                SizedBox(height: isMobile ? 8 : 10),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 20),
                  child: Text(
                    'Select a template and fill in your information to see the preview',
                    style: TextStyle(
                      fontSize: isMobile ? 14 : 16,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: isMobile ? 20 : 30),
                ElevatedButton(
                  onPressed: onChooseTemplate,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff4B2AA4),
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 20 : 30,
                      vertical: isMobile ? 12 : 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Choose Template',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isMobile ? 14 : 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}