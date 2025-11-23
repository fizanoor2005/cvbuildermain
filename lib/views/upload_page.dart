import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/resume_controller.dart';
import 'widgets/app_bar_widget.dart';
import 'widgets/upload_section.dart';
import 'widgets/edit_resume_section.dart';
import 'widgets/templates_section.dart';
import 'widgets/preview_section.dart';
import 'widgets/tab_navigation.dart';

class UploadPage extends StatefulWidget {
  const UploadPage({super.key});

  @override
  State<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends State<UploadPage> {
  bool _isDownloading = false;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ResumeController(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Consumer<ResumeController>(
          builder: (context, controller, child) {
            
            // ✅ YAHAN CONTEXT SET KARO
            WidgetsBinding.instance.addPostFrameCallback((_) {
              controller.setContext(context);
            });

            if (controller.isLoading) {
              return _buildLoadingScreen();
            }

            return _buildMainContent(controller, context);
          },
        ),
      ),
    );
  }

  Widget _buildLoadingScreen() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: Color(0xffff6900)),
          SizedBox(height: 16),
          Text(
            'Loading your resume data...',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(ResumeController controller, BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          child: Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Color.fromARGB(255, 219, 206, 255),
                      blurRadius: 100,
                      offset: Offset(0, 0),
                    ),
                  ],
                ),
                child: const AppBarWidget(),
              ),

              const SizedBox(height: 30),

              // Tab Navigation
              TabNavigation(
                selectedIndex: controller.selectedIndex,
                pressedIndex: controller.pressedIndex,
                onTabChanged: (index) {
                  print("🔄 Tab changed to: $index");
                  controller.setSelectedIndex(index);
                },
                onTabPressed: controller.setPressedIndex,
              ),

              const SizedBox(height: 30),

              // Main Content
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _buildContent(controller, context),
              ),

              const SizedBox(height: 30),

              // ✅ YAHAN DOWNLOAD BUTTON ADD KAREIN (Preview tab ke liye)
              if (controller.selectedIndex == 3) // Only show on Preview tab
                Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: _buildDownloadButton(controller),
                ),
            ],
          ),
        ),

        // Loading Indicators
        if (controller.isSaving || controller.isUploading || _isDownloading)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: LinearProgressIndicator(
              backgroundColor: Colors.transparent,
              color: const Color(0xffff6900),
              minHeight: 2,
            ),
          ),
      ],
    );
  }

  // ✅ DOWNLOAD BUTTON WIDGET
  Widget _buildDownloadButton(ResumeController controller) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _isDownloading ? null : () => _downloadResume(controller),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xffff6900), Color(0xffff8520)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xffff6900).withOpacity(0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_isDownloading)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                else
                  const Icon(Icons.download, color: Colors.white, size: 22),
                const SizedBox(width: 12),
                Text(
                  _isDownloading ? 'Generating PDF...' : 'Download PDF',
                  style: const TextStyle(
                    fontFamily: 'Sora',
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ✅ UPDATED DOWNLOAD FUNCTION
  Future<void> _downloadResume(ResumeController controller) async {
    try {
      setState(() {
        _isDownloading = true;
      });

      // Use the controller's downloadPDF method
      await controller.downloadPDF(context);
      
      setState(() {
        _isDownloading = false;
      });
      
    } catch (e) {
      setState(() {
        _isDownloading = false;
      });
      print('❌ Error generating PDF: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error generating PDF: $e')),
        );
      }
    }
  }

  Widget _buildContent(ResumeController controller, BuildContext context) {
    print("📱 Building content for tab: ${controller.selectedIndex}");

    switch (controller.selectedIndex) {
      case 0:
        return UploadSection(
          fileName: controller.resume.fileName,
          isClicked: controller.isClicked,
          isHovered: controller.isHovered,
          onFilePick: controller.pickFile,
          onHover: controller.setIsHovered,
          onTapStatus: controller.setIsClicked,
        );

      case 1:
        return EditResumeSection(
          personalInfo: controller.personalInfo,
          experiences: controller.experiences,
          education: controller.education,
          skills: controller.skills,
          onPersonalInfoUpdated: controller.updatePersonalInfo,
          onExperienceAdded: controller.addExperience,
          onExperienceUpdated: controller.updateExperience,
          onExperienceRemoved: controller.removeExperience,
          onEducationAdded: controller.addEducation,
          onEducationUpdated: controller.updateEducation,
          onEducationRemoved: controller.removeEducation,
          onSkillAdded: controller.addSkill,
          onSkillUpdated: controller.updateSkill,
          onSkillRemoved: controller.removeSkill,
          selectedTemplateDesign: controller.selectedTemplateDesign,
        );

      case 2:
        return TemplatesSection(
          selectedTemplateIndex: controller.resume.selectedTemplateIndex,
          onTemplateSelected: (templateId) {
            print("🎯 Template selected: $templateId");
            controller.selectTemplate(templateId);
          },
          onCustomizePressed: () {
            print("🚀 CUSTOMIZE BUTTON PRESSED");
            controller.setSelectedIndex(1);
          },
        );

      case 3:
        return Column(
          children: [
            PreviewSection(
              personalInfo: controller.personalInfo,
              experiences: controller.experiences,
              education: controller.education,
              skills: controller.skills,
              selectedTemplateIndex: controller.resume.selectedTemplateIndex,
              onChooseTemplate: () {
                controller.setSelectedIndex(2);
              },
            ),
            const SizedBox(height: 20),
          ],
        );

      default:
        return UploadSection(
          fileName: controller.resume.fileName,
          isClicked: controller.isClicked,
          isHovered: controller.isHovered,
          onFilePick: controller.pickFile,
          onHover: controller.setIsHovered,
          onTapStatus: controller.setIsClicked,
        );
    }
  }
}