import 'dart:async';
import 'package:cv_builder_main/models/resume_model.dart';
import 'package:flutter/material.dart';


class EditResumeSection extends StatefulWidget {
  final PersonalInfo personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<String> skills;
  final Function(PersonalInfo) onPersonalInfoUpdated;
  final Function(Experience) onExperienceAdded;
  final Function(int, Experience) onExperienceUpdated;
  final Function(int) onExperienceRemoved;
  final Function(Education) onEducationAdded;
  final Function(int, Education) onEducationUpdated;
  final Function(int) onEducationRemoved;
  final Function(String) onSkillAdded;
  final Function(int, String) onSkillUpdated;
  final Function(int) onSkillRemoved;
  final String selectedTemplateDesign;

  const EditResumeSection({
    super.key,
    required this.personalInfo,
    required this.experiences,
    required this.education,
    required this.skills,
    required this.onPersonalInfoUpdated,
    required this.onExperienceAdded,
    required this.onExperienceUpdated,
    required this.onExperienceRemoved,
    required this.onEducationAdded,
    required this.onEducationUpdated,
    required this.onEducationRemoved,
    required this.onSkillAdded,
    required this.onSkillUpdated,
    required this.onSkillRemoved,
    required this.selectedTemplateDesign,
  });

  @override
  State<EditResumeSection> createState() => _EditResumeSectionState();
}

class _EditResumeSectionState extends State<EditResumeSection> {
  int _innerTabIndex = 0;
  final ScrollController _previewScrollController = ScrollController();
  
  // Add zoom scale factor
  double _zoomScale = 1.0;
  final double _minZoom = 0.5;
  final double _maxZoom = 2.0;
  final double _zoomStep = 0.1;

  void _handleInnerTabChanged(int index) {
    setState(() {
      _innerTabIndex = index;
    });
  }

  // Add zoom in functionality
  void _zoomIn() {
    setState(() {
      if (_zoomScale < _maxZoom) {
        _zoomScale += _zoomStep;
        if (_zoomScale > _maxZoom) {
          _zoomScale = _maxZoom;
        }
      }
    });
  }

  // Add zoom out functionality
  void _zoomOut() {
    setState(() {
      if (_zoomScale > _minZoom) {
        _zoomScale -= _zoomStep;
        if (_zoomScale < _minZoom) {
          _zoomScale = _minZoom;
        }
      }
    });
  }

  // Reset zoom to default
  void _resetZoom() {
    setState(() {
      _zoomScale = 1.0;
    });
  }

  @override
  void dispose() {
    _previewScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 768;
    final bool isSmallMobile = MediaQuery.of(context).size.width < 400;

    return Padding(
      padding: isMobile 
          ? const EdgeInsets.all(12.0)
          : const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: isMobile
          ? _buildMobileLayout(isSmallMobile)
          : _buildDesktopLayout(),
    );
  }

  Widget _buildMobileLayout(bool isSmallMobile) {
    return Column(
      children: [
        // Mobile Header
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.6),
                blurRadius: 8,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.edit_document,
                    color: const Color(0xffff6900),
                    size: isSmallMobile ? 20 : 24,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Edit Resume - ${widget.selectedTemplateDesign.toUpperCase()}',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: isSmallMobile ? 14 : 16,
                        color: Colors.black,
                        fontFamily: 'sora',
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildInnerTabNavigation(isSmallMobile),
            ],
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Mobile Content
        Expanded(
          child: Column(
            children: [
              // Form Section
              Expanded(
                flex: 2,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.6),
                        blurRadius: 8,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: _buildInnerTabContent(isSmallMobile),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Preview Section
              Expanded(
                flex: 3,
                child: _buildPreviewSection(isSmallMobile ? 300 : 400),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Form Section
        Expanded(
          flex: 4,
          child: _buildFormSection(700),
        ),
        
        const SizedBox(width: 20),
        
        // Preview Section
        Expanded(
          flex: 6,
          child: _buildPreviewSection(700),
        ),
      ],
    );
  }

  Widget _buildFormSection(double height) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.6),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.edit_document,
                  color: const Color(0xffff6900),
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Resume Information - ${widget.selectedTemplateDesign.toUpperCase()}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.black,
                      fontFamily: 'sora',
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          
          // Tab Navigation
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            child: _buildInnerTabNavigation(false),
          ),
          
          // Tab Content
          Expanded(
            child: _buildInnerTabContent(false),
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewSection(double height) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.6),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.visibility,
                  color: const Color(0xffff6900),
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Live Preview - ${widget.selectedTemplateDesign.toUpperCase()}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.black,
                      fontFamily: 'sora',
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                
                // Preview Actions
                _buildPreviewActions(),
              ],
            ),
          ),
          
          // Preview Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: _buildResumePreview(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewActions() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Zoom out button
        IconButton(
          onPressed: _zoomOut,
          icon: const Icon(Icons.zoom_out, size: 20),
          tooltip: "Zoom Out",
        ),
        
        // Zoom level indicator
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            '${(_zoomScale * 100).round()}%',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        
        // Zoom in button
        IconButton(
          onPressed: _zoomIn,
          icon: const Icon(Icons.zoom_in, size: 20),
          tooltip: "Zoom In",
        ),
        
        // Reset zoom button
        IconButton(
          onPressed: _resetZoom,
          icon: const Icon(Icons.refresh, size: 20),
          tooltip: "Reset Zoom",
        ),
      ],
    );
  }

  Widget _buildInnerTabNavigation(bool isSmallMobile) {
    final List<String> tabLabels = [
      'Personal',
      'Experience',
      'Education',
      'Skills',
    ];

    final double tabHeight = isSmallMobile ? 36 : 40;
    final double fontSize = isSmallMobile ? 11 : 12;

    return Container(
      height: tabHeight,
      decoration: BoxDecoration(
        color: const Color(0xffff6900),
        borderRadius: BorderRadius.circular(8),
      ),
      child: isSmallMobile
          ? SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(tabLabels.length, (index) {
                  return Container(
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: _innerTabIndex == index
                          ? Colors.white
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: InkWell(
                      onTap: () => _handleInnerTabChanged(index),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        child: Text(
                          tabLabels[index],
                          style: TextStyle(
                            fontSize: fontSize,
                            fontFamily: 'sora',
                            fontWeight: FontWeight.w500,
                            color: _innerTabIndex == index
                                ? const Color(0xffff6900)
                                : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            )
          : Row(
              children: List.generate(tabLabels.length, (index) {
                return Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _handleInnerTabChanged(index),
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: _innerTabIndex == index
                            ? Colors.white
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Text(
                          tabLabels[index],
                          style: TextStyle(
                            fontSize: fontSize,
                            fontFamily: 'sora',
                            fontWeight: FontWeight.w500,
                            color: _innerTabIndex == index
                                ? const Color(0xffff6900)
                                : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
    );
  }

  Widget _buildInnerTabContent(bool isSmallMobile) {
    return Padding(
      padding: isSmallMobile 
          ? const EdgeInsets.all(12.0)
          : const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: _getCurrentTabContent(isSmallMobile),
    );
  }

  Widget _getCurrentTabContent(bool isSmallMobile) {
    switch (_innerTabIndex) {
      case 0:
        return PersonalInfoTab(
          personalInfo: widget.personalInfo,
          onPersonalInfoUpdated: widget.onPersonalInfoUpdated,
          isSmallMobile: isSmallMobile,
        );
      case 1:
        return ExperienceTab(
          experiences: widget.experiences,
          onExperienceAdded: widget.onExperienceAdded,
          onExperienceUpdated: widget.onExperienceUpdated,
          onExperienceRemoved: widget.onExperienceRemoved,
          isSmallMobile: isSmallMobile,
        );
      case 2:
        return EducationTab(
          education: widget.education,
          onEducationAdded: widget.onEducationAdded,
          onEducationUpdated: widget.onEducationUpdated,
          onEducationRemoved: widget.onEducationRemoved,
          isSmallMobile: isSmallMobile,
        );
      case 3:
        return SkillsTab(
          skills: widget.skills,
          onSkillAdded: widget.onSkillAdded,
          onSkillUpdated: widget.onSkillUpdated,
          onSkillRemoved: widget.onSkillRemoved,
          isSmallMobile: isSmallMobile,
        );
      default:
        return PersonalInfoTab(
          personalInfo: widget.personalInfo,
          onPersonalInfoUpdated: widget.onPersonalInfoUpdated,
          isSmallMobile: isSmallMobile,
        );
    }
  }

  Widget _buildResumePreview() {
    final bool hasData =
        widget.personalInfo.fullName.isNotEmpty ||
        widget.personalInfo.email.isNotEmpty ||
        widget.personalInfo.phone.isNotEmpty ||
        widget.personalInfo.professionalSummary.isNotEmpty ||
        widget.experiences.isNotEmpty ||
        widget.education.isNotEmpty ||
        widget.skills.isNotEmpty;

    if (!hasData) {
      return _buildEmptyPreviewState();
    }

    return SingleChildScrollView(
      controller: _previewScrollController,
      child: Transform.scale(
        scale: _zoomScale,
        alignment: Alignment.topCenter,
        child: _buildTemplateDesign(
          widget.selectedTemplateDesign,
          widget.personalInfo,
          widget.experiences,
          widget.education,
          widget.skills,
        ),
      ),
    );
  }

  Widget _buildEmptyPreviewState() {
    final bool isMobile = MediaQuery.of(context).size.width < 768;
    
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.description, 
              size: isMobile ? 48 : 64, 
              color: const Color(0xffff6900)
            ),
            const SizedBox(height: 16),
            Text(
              '${widget.selectedTemplateDesign.toUpperCase()} Template',
              style: TextStyle(
                fontSize: isMobile ? 16 : 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Fill in your information to see the ${widget.selectedTemplateDesign} design',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: isMobile ? 12 : 14, 
                color: Colors.grey
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ========== TEMPLATE DESIGN BUILDER ==========
  Widget _buildTemplateDesign(
    String designType,
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
  ) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 768;
    final bool isSmallMobile = screenWidth < 400;
    
    double scaleFactor = 1.0;
    if (isSmallMobile) {
      scaleFactor = 0.7;
    } else if (isMobile) {
      scaleFactor = 0.85;
    }

    switch (designType.toLowerCase()) {
      case 'creative':
        return _buildCreativeDesign(
          personalInfo,
          experiences,
          education,
          skills,
          scaleFactor,
          isMobile,
        );
      case 'card2':
        return _buildCard2Design(
          personalInfo, 
          experiences, 
          education, 
          skills, 
          scaleFactor,
          isMobile,
        );
      case 'modern':
        return _buildCard3Design(
          personalInfo, 
          experiences, 
          education, 
          skills, 
          scaleFactor,
          isMobile,
        );
      case 'basic':
      case 'professional':
      case 'simple':
      case 'functional':
      case 'college':
      case 'formal':
      case 'executive':
      default:
        return _buildCard5Design(
          personalInfo, 
          experiences, 
          education, 
          skills, 
          scaleFactor,
          isMobile,
        );
    }
  }

  // ========== CREATIVE DESIGN ==========
  Widget _buildCreativeDesign(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    double scaleFactor,
    bool isMobile,
  ) {
    final int skillsColumns = isMobile ? 2 : 3;
    
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            // HEADER SECTION
            Container(
              height: 150,
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(10),
              child: isMobile
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (personalInfo.fullName.isNotEmpty)
                          Text(
                            personalInfo.fullName.toUpperCase(),
                            style: TextStyle(
                              color: const Color(0xff384c41),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        const SizedBox(height: 4),
                        if (personalInfo.professionalSummary.isNotEmpty)
                          Text(
                            personalInfo.professionalSummary,
                            style: TextStyle(
                              color: const Color(0xff384c41),
                              fontSize: 10,
                              fontWeight: FontWeight.normal,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        const SizedBox(height: 8),
                        _buildCreativeContactInfo(personalInfo, isMobile),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (personalInfo.fullName.isNotEmpty)
                                Text(
                                  personalInfo.fullName.toUpperCase(),
                                  style: TextStyle(
                                    color: const Color(0xff384c41),
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              const SizedBox(height: 4),
                              if (personalInfo.professionalSummary.isNotEmpty)
                                Text(
                                  personalInfo.professionalSummary,
                                  style: TextStyle(
                                    color: const Color(0xff384c41),
                                    fontSize: 12,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              const SizedBox(height: 8),
                              _buildCreativeContactInfo(personalInfo, false),
                            ],
                          ),
                        ),
                        _buildProfileImage(),
                      ],
                    ),
            ),

            // CONTENT SECTION
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // OBJECTIVE SECTION
                  if (personalInfo.professionalSummary.isNotEmpty) ...[
                    _buildCreativeSectionTitle('OBJECTIVE'),
                    const SizedBox(height: 8),
                    Text(
                      personalInfo.professionalSummary,
                      style: const TextStyle(fontSize: 10, height: 1.4),
                    ),
                    const SizedBox(height: 16),
                  ],

                  // WORK EXPERIENCE SECTION
                  if (experiences.isNotEmpty) ...[
                    _buildCreativeSectionTitle('WORK EXPERIENCE'),
                    const SizedBox(height: 8),
                    ...experiences.map((exp) => _buildCreativeExperienceItem(exp)),
                    const SizedBox(height: 16),
                  ],

                  // EDUCATION SECTION
                  if (education.isNotEmpty) ...[
                    _buildCreativeSectionTitle('EDUCATION'),
                    const SizedBox(height: 8),
                    ...education.map((edu) => _buildCreativeEducationItem(edu)),
                    const SizedBox(height: 16),
                  ],

                  // SKILLS SECTION
                  if (skills.isNotEmpty) ...[
                    _buildCreativeSectionTitle('SKILLS'),
                    const SizedBox(height: 8),
                    _buildCreativeSkillsSection(skills, skillsColumns),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCreativeContactInfo(PersonalInfo personalInfo, bool isMobile) {
    final contactItems = [
      if (personalInfo.phone.isNotEmpty) personalInfo.phone,
      if (personalInfo.email.isNotEmpty) personalInfo.email,
      if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
    ];

    return isMobile
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: contactItems
                .map((item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        children: [
                          Container(
                            width: 4,
                            height: 4,
                            decoration: BoxDecoration(
                              color: const Color(0xff384c41),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              item,
                              style: const TextStyle(
                                color: Color(0xff384c41),
                                fontSize: 9,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ))
                .toList(),
          )
        : Row(
            children: [
              for (int i = 0; i < contactItems.length; i++) ...[
                Row(
                  children: [
                    Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xff384c41),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      contactItems[i],
                      style: const TextStyle(
                        color: Color(0xff384c41),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
                if (i < contactItems.length - 1) const SizedBox(width: 16),
              ],
            ],
          );
  }

  Widget _buildCreativeSectionTitle(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xff384c41),
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        const Divider(
          color: Color(0xff384c41),
          thickness: 1,
          height: 1,
        ),
      ],
    );
  }

  Widget _buildCreativeExperienceItem(Experience exp) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  exp.jobTitle,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
          Text(
            exp.company,
            style: const TextStyle(fontSize: 11, fontStyle: FontStyle.italic),
          ),
          if (exp.description.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              exp.description,
              style: const TextStyle(fontSize: 10, height: 1.3),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCreativeEducationItem(Education edu) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  edu.degree,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                edu.graduationDate,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
          Text(
            edu.school,
            style: const TextStyle(fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildCreativeSkillsSection(List<String> skills, int columns) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int col = 0; col < columns; col++)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int i = col; i < skills.length; i += columns)
                  if (i < skills.length)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        children: [
                          Container(
                            width: 4,
                            height: 4,
                            margin: const EdgeInsets.only(right: 6),
                            decoration: const BoxDecoration(
                              color: Color(0xff384c41),
                              shape: BoxShape.circle,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              skills[i],
                              style: const TextStyle(fontSize: 10),
                            ),
                          ),
                        ],
                      ),
                    ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildProfileImage() {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xff384c41), width: 2),
      ),
      child: const Icon(Icons.person, color: Colors.grey, size: 40),
    );
  }

  // ========== CARD 2 DESIGN ==========
  Widget _buildCard2Design(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    double scaleFactor,
    bool isMobile,
  ) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: Column(
        children: [
          // HEADER SECTION
          Container(
            height: 150,
            width: double.infinity,
            color: const Color(0xffB9CDC2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  personalInfo.fullName.isNotEmpty
                      ? personalInfo.fullName.toUpperCase()
                      : 'YOUR NAME',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: isMobile ? 20 : 28,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                if (personalInfo.professionalSummary.isNotEmpty)
                  Text(
                    personalInfo.professionalSummary,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: isMobile ? 10 : 12,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                const SizedBox(height: 8),
                _buildCard2ContactInfo(personalInfo, isMobile),
              ],
            ),
          ),

          // CONTENT SECTION
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (personalInfo.professionalSummary.isNotEmpty) ...[
                      _buildCard2SectionTitle('OBJECTIVE'),
                      const SizedBox(height: 8),
                      Text(
                        personalInfo.professionalSummary,
                        style: const TextStyle(fontSize: 10),
                      ),
                      const SizedBox(height: 16),
                    ],

                    if (experiences.isNotEmpty) ...[
                      _buildCard2SectionTitle('WORK EXPERIENCE'),
                      const SizedBox(height: 8),
                      ...experiences.map((exp) => _buildCard2ExperienceItem(exp, isMobile)),
                      const SizedBox(height: 16),
                    ],

                    if (education.isNotEmpty) ...[
                      _buildCard2SectionTitle('EDUCATION'),
                      const SizedBox(height: 8),
                      ...education.map((edu) => _buildCard2EducationItem(edu, isMobile)),
                      const SizedBox(height: 16),
                    ],

                    if (skills.isNotEmpty) ...[
                      _buildCard2SectionTitle('SKILLS'),
                      const SizedBox(height: 8),
                      _buildCard2SkillsSection(skills, isMobile ? 2 : 3),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard2ContactInfo(PersonalInfo personalInfo, bool isMobile) {
    final contactInfo = [
      if (personalInfo.phone.isNotEmpty) personalInfo.phone,
      if (personalInfo.email.isNotEmpty) personalInfo.email,
      if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 4,
      alignment: WrapAlignment.center,
      children: contactInfo
          .map((info) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 4,
                    height: 4,
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    info,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: isMobile ? 8 : 10,
                    ),
                  ),
                ],
              ))
          .toList(),
    );
  }

  Widget _buildCard2SectionTitle(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xff384c41),
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        const Divider(
          color: Color(0xff384c41),
          thickness: 1,
          height: 1,
        ),
      ],
    );
  }

  Widget _buildCard2ExperienceItem(Experience exp, bool isMobile) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exp.jobTitle,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  exp.jobTitle,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          Text(
            exp.company,
            style: const TextStyle(fontSize: 11, fontStyle: FontStyle.italic),
          ),
          if (exp.description.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              exp.description,
              style: const TextStyle(fontSize: 10),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCard2EducationItem(Education edu, bool isMobile) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  edu.degree,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  edu.graduationDate,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  edu.degree,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  edu.graduationDate,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          Text(
            edu.school,
            style: const TextStyle(fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildCard2SkillsSection(List<String> skills, int columns) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int col = 0; col < columns; col++)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int i = col; i < skills.length; i += columns)
                  if (i < skills.length)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        children: [
                          Container(
                            width: 4,
                            height: 4,
                            decoration: const BoxDecoration(
                              color: Color(0xff384c41),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              skills[i],
                              style: const TextStyle(fontSize: 10),
                            ),
                          ),
                        ],
                      ),
                    ),
              ],
            ),
          ),
      ],
    );
  }

  // ========== CARD 3 DESIGN (MODERN) ==========
  Widget _buildCard3Design(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    double scaleFactor,
    bool isMobile,
  ) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: Column(
        children: [
          // HEADER SECTION
          Container(
            height: 120,
            width: double.infinity,
            color: const Color(0xff34495E),
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (personalInfo.fullName.isNotEmpty)
                  Text(
                    personalInfo.fullName.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                const SizedBox(height: 4),
                if (personalInfo.professionalSummary.isNotEmpty)
                  Text(
                    personalInfo.professionalSummary,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                const SizedBox(height: 8),
                _buildCard3ContactInfo(personalInfo, isMobile),
              ],
            ),
          ),

          // CONTENT SECTION
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: isMobile
                  ? SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: _buildCard3Content(
                            personalInfo, experiences, education, skills),
                      ),
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left Column - Experience
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (personalInfo.professionalSummary.isNotEmpty) ...[
                                _buildCard3SectionTitle('PROFILE'),
                                const SizedBox(height: 8),
                                Text(
                                  personalInfo.professionalSummary,
                                  style: const TextStyle(fontSize: 11),
                                ),
                                const SizedBox(height: 16),
                              ],
                              if (experiences.isNotEmpty) ...[
                                _buildCard3SectionTitle('EXPERIENCE'),
                                const SizedBox(height: 8),
                                ...experiences.map((exp) => _buildCard3ExperienceItem(exp)),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Right Column - Skills & Education
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (skills.isNotEmpty) ...[
                                _buildCard3SectionTitle('SKILLS'),
                                const SizedBox(height: 8),
                                _buildCard3SkillsSection(skills),
                                const SizedBox(height: 16),
                              ],
                              if (education.isNotEmpty) ...[
                                _buildCard3SectionTitle('EDUCATION'),
                                const SizedBox(height: 8),
                                ...education.map((edu) => _buildCard3EducationItem(edu)),
                              ],
                            ],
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

  List<Widget> _buildCard3Content(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
  ) {
    return [
      if (personalInfo.professionalSummary.isNotEmpty) ...[
        _buildCard3SectionTitle('PROFILE'),
        const SizedBox(height: 8),
        Text(
          personalInfo.professionalSummary,
          style: const TextStyle(fontSize: 11),
        ),
        const SizedBox(height: 16),
      ],
      if (experiences.isNotEmpty) ...[
        _buildCard3SectionTitle('EXPERIENCE'),
        const SizedBox(height: 8),
        ...experiences.map((exp) => _buildCard3ExperienceItem(exp)),
        const SizedBox(height: 16),
      ],
      if (skills.isNotEmpty) ...[
        _buildCard3SectionTitle('SKILLS'),
        const SizedBox(height: 8),
        _buildCard3SkillsSection(skills),
        const SizedBox(height: 16),
      ],
      if (education.isNotEmpty) ...[
        _buildCard3SectionTitle('EDUCATION'),
        const SizedBox(height: 8),
        ...education.map((edu) => _buildCard3EducationItem(edu)),
      ],
    ];
  }

  Widget _buildCard3ContactInfo(PersonalInfo personalInfo, bool isMobile) {
    final contactItems = [
      if (personalInfo.phone.isNotEmpty)
        _buildCard3ContactItem(Icons.phone, personalInfo.phone),
      if (personalInfo.email.isNotEmpty)
        _buildCard3ContactItem(Icons.email, personalInfo.email),
      if (personalInfo.linkedIn.isNotEmpty)
        _buildCard3ContactItem(Icons.link, personalInfo.linkedIn),
    ];

    return isMobile
        ? Wrap(
            spacing: 8,
            runSpacing: 4,
            children: contactItems,
          )
        : Row(
            children: [
              for (int i = 0; i < contactItems.length; i++) ...[
                contactItems[i],
                if (i < contactItems.length - 1) const SizedBox(width: 12),
              ],
            ],
          );
  }

  Widget _buildCard3ContactItem(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: Colors.white70),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(color: Colors.white70, fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildCard3SectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Color(0xff2C3E50),
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildCard3ExperienceItem(Experience exp) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                exp.jobTitle,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
          Text(
            exp.company,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          if (exp.description.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              exp.description,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCard3EducationItem(Education edu) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            edu.degree,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            edu.school,
            style: const TextStyle(fontSize: 12),
          ),
          if (edu.graduationDate.isNotEmpty)
            Text(
              edu.graduationDate,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
        ],
      ),
    );
  }

  Widget _buildCard3SkillsSection(List<String> skills) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: skills
          .map((skill) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xffE74C3C).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xffE74C3C).withOpacity(0.2)),
                ),
                child: Text(
                  skill,
                  style: const TextStyle(fontSize: 11),
                ),
              ))
          .toList(),
    );
  }

  // ========== CARD 5 DESIGN (DEFAULT) ==========
  Widget _buildCard5Design(
    PersonalInfo personalInfo,
    List<Experience> experiences,
    List<Education> education,
    List<String> skills,
    double scaleFactor,
    bool isMobile,
  ) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: Column(
        children: [
          // HEADER SECTION
          Container(
            height: 150,
            width: double.infinity,
            color: const Color(0xff384c41),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (!isMobile)
                  Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.person, size: 30, color: Color(0xff384c41)),
                  ),
                const SizedBox(height: 8),
                if (personalInfo.fullName.isNotEmpty)
                  Text(
                    personalInfo.fullName.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                const SizedBox(height: 4),
                if (personalInfo.professionalSummary.isNotEmpty)
                  Text(
                    personalInfo.professionalSummary,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                const SizedBox(height: 8),
                _buildCard5ContactInfo(personalInfo, isMobile),
              ],
            ),
          ),

          // CONTENT SECTION
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (personalInfo.professionalSummary.isNotEmpty) ...[
                      _buildCard5SectionTitle('OBJECTIVE'),
                      const SizedBox(height: 8),
                      Text(
                        personalInfo.professionalSummary,
                        style: const TextStyle(fontSize: 11),
                      ),
                      const SizedBox(height: 16),
                    ],

                    if (experiences.isNotEmpty) ...[
                      _buildCard5SectionTitle('WORK EXPERIENCE'),
                      const SizedBox(height: 8),
                      ...experiences.map((exp) => _buildCard5ExperienceItem(exp, isMobile)),
                      const SizedBox(height: 16),
                    ],

                    if (education.isNotEmpty) ...[
                      _buildCard5SectionTitle('EDUCATION'),
                      const SizedBox(height: 8),
                      ...education.map((edu) => _buildCard5EducationItem(edu, isMobile)),
                      const SizedBox(height: 16),
                    ],

                    if (skills.isNotEmpty) ...[
                      _buildCard5SectionTitle('SKILLS'),
                      const SizedBox(height: 8),
                      _buildCard5SkillsSection(skills, isMobile ? 2 : 3),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard5ContactInfo(PersonalInfo personalInfo, bool isMobile) {
    final contactItems = [
      if (personalInfo.phone.isNotEmpty) personalInfo.phone,
      if (personalInfo.email.isNotEmpty) personalInfo.email,
      if (personalInfo.linkedIn.isNotEmpty) personalInfo.linkedIn,
    ];

    return Wrap(
      spacing: isMobile ? 4 : 8,
      runSpacing: 4,
      alignment: WrapAlignment.center,
      children: contactItems
          .map((item) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 4,
                    height: 4,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    item,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ),
                ],
              ))
          .toList(),
    );
  }

  Widget _buildCard5SectionTitle(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xff384c41),
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        const Divider(
          color: Color(0xff384c41),
          thickness: 1,
          height: 1,
        ),
      ],
    );
  }

  Widget _buildCard5ExperienceItem(Experience exp, bool isMobile) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${exp.jobTitle}, ${exp.company}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${exp.jobTitle}, ${exp.company}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          if (exp.description.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              exp.description,
              style: const TextStyle(fontSize: 10),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCard5EducationItem(Education edu, bool isMobile) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${edu.degree}, ${edu.school}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  edu.graduationDate,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${edu.degree}, ${edu.school}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  edu.graduationDate,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildCard5SkillsSection(List<String> skills, int columns) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int col = 0; col < columns; col++)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int i = col; i < skills.length; i += columns)
                  if (i < skills.length)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 4,
                            height: 4,
                            margin: const EdgeInsets.only(top: 4, right: 6),
                            decoration: const BoxDecoration(
                              color: Colors.black,
                              shape: BoxShape.circle,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              skills[i],
                              style: const TextStyle(fontSize: 10),
                            ),
                          ),
                        ],
                      ),
                    ),
              ],
            ),
          ),
      ],
    );
  }
}





// ========== CARD 10 DESIGN (CLEAN PROFESSIONAL) ==========
Widget _buildCard10Design(
  BuildContext context,
  PersonalInfo personalInfo,
  List<Experience> experiences,
  List<Education> education,
  List<String> skills,
  double scaleFactor,
  bool isMobile,
) {
  var size = MediaQuery.of(context).size;

  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey.shade300),
      borderRadius: BorderRadius.circular(8),
      color: Colors.white,
    ),
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(0),
      child: Column(
        children: [
          // CONTENT SECTION
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Center(
                  child: Column(
                    children: [
                      Container(
                        height: 60,
                        width: double.infinity,
                        color: Color(0xffEFEBF6),
                        padding: const EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 12,
                        ),
                        child: Center(
                          child: Text(
                            personalInfo.fullName,
                            style: TextStyle(
                              fontSize: isMobile ? 20 : 24,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Sora",
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "${personalInfo.phone} • ${personalInfo.email} • ${personalInfo.linkedIn}",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                // Professional Summary
                if (personalInfo.professionalSummary.isNotEmpty) ...[
                  Text(
                    personalInfo.professionalSummary,
                    style: TextStyle(fontSize: 10, height: 1.5),
                  ),
                  SizedBox(height: 25),
                ],

                // Experience
                if (experiences.isNotEmpty) ...[
                  _buildCard10SectionTitle("EXPERIENCE"),
                  SizedBox(height: 10),
                  ...experiences.map((exp) => _buildCard10ExperienceItem(exp, isMobile)),
                  SizedBox(height: 15),
                ],

                // Core Skills
                if (skills.isNotEmpty) ...[
                  _buildCard10SectionTitle("CORE SKILLS"),
                  SizedBox(height: 10),
                  _buildCard10SkillsSection(skills, isMobile),
                  SizedBox(height: 15),
                ],

                // Education
                if (education.isNotEmpty) ...[
                  _buildCard10SectionTitle("EDUCATION"),
                  SizedBox(height: 10),
                  ...education.map((edu) => _buildCard10EducationItem(edu, isMobile)),
                  SizedBox(height: 15),
                ],
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

// ========== CARD 10 HELPER METHODS ==========
Widget _buildCard10SectionTitle(String title) {
  return Container(
    width: double.infinity,
    color: Color(0xffEFEBF6),
    padding: const EdgeInsets.all(6),
    child: Text(
      title,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        fontFamily: "Sora",
        color: Colors.black,
      ),
    ),
  );
}

Widget _buildCard10ExperienceItem(Experience exp, bool isMobile) {
  // Handle cases where description might be null or empty
  String description = exp.description ?? ''; // Use null-aware operator
  if (description.isEmpty) {
    description = 'Responsible for ${exp.jobTitle} at ${exp.company}'; // Fallback description
  }

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                exp.jobTitle,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
            Text(
              '${exp.startDate} - ${exp.endDate.isEmpty ? 'Present' : exp.endDate}',
              style: TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
        SizedBox(height: 4),
        Text(
          exp.company,
          style: TextStyle(fontSize: 10, color: Colors.grey.shade700, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 8),
        Text(
          description, // Use the safe description variable
          style: TextStyle(fontSize: 10, height: 1.4),
        ),
        SizedBox(height: 12),
        Divider(height: 1, color: Colors.grey.shade300),
      ],
    ),
  );
}

Widget _buildCard10EducationItem(Education edu, bool isMobile) {
  // Handle cases where description might be null or empty
  String description = edu.description ?? ''; // Use null-aware operator
  if (description.isEmpty) {
    description = 'Completed ${edu.degree} from ${edu.school}'; // Fallback description
  }

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // School/Heading in container with color
        Container(
          height: 40,
          width: double.infinity,
          color: Color(0xffEFEBF6),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              edu.degree,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: "Sora",
                color: Colors.black,
              ),
            ),
          ),
        ),
        SizedBox(height: 8),
        
        // Location and date row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              edu.school,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade700, fontWeight: FontWeight.w500),
            ),
            Text(
              edu.graduationDate,
              style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        SizedBox(height: 8),
        
        // Details
        if (description.isNotEmpty) ...[
          Text(
            description, // Use the safe description variable
            style: TextStyle(fontSize: 12, height: 1.4),
          ),
          SizedBox(height: 12),
        ],
        Divider(height: 1, color: Colors.grey.shade300),
      ],
    ),
  );
}

Widget _buildCard10SkillsSection(List<String> skills, bool isMobile) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Technical Skills',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: skills.map((item) => Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Color(0xffEFEBF6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Color(0xffEFEBF6).withOpacity(0.5)),
            ),
            child: Text(
              item,
              style: TextStyle(fontSize: 11, color: Colors.black87),
            ),
          )).toList(),
        ),
        SizedBox(height: 12),
        Divider(height: 1, color: Colors.grey.shade300),
      ],
    ),
  );
}
















// ... (Keep the rest of the PersonalInfoTab, ExperienceTab, EducationTab, SkillsTab classes exactly as they were)
// The rest of the code remains unchanged - only the zoom functionality in EditResumeSection is fixed

// ========== UPDATED TAB WIDGETS WITH RESPONSIVE SUPPORT ==========

class PersonalInfoTab extends StatefulWidget {
  final PersonalInfo personalInfo;
  final Function(PersonalInfo) onPersonalInfoUpdated;
  final bool isSmallMobile;

  const PersonalInfoTab({
    super.key,
    required this.personalInfo,
    required this.onPersonalInfoUpdated,
    this.isSmallMobile = false,
  });

  @override
  State<PersonalInfoTab> createState() => _PersonalInfoTabState();
}

class _PersonalInfoTabState extends State<PersonalInfoTab> {
  late TextEditingController _fullNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _locationController;
  late TextEditingController _websiteController;
  late TextEditingController _linkedInController;
  late TextEditingController _summaryController;

  bool _isUpdatingFromExternal = false;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _fullNameController = TextEditingController(text: widget.personalInfo.fullName);
    _emailController = TextEditingController(text: widget.personalInfo.email);
    _phoneController = TextEditingController(text: widget.personalInfo.phone);
    _locationController = TextEditingController(text: widget.personalInfo.location);
    _websiteController = TextEditingController(text: widget.personalInfo.website);
    _linkedInController = TextEditingController(text: widget.personalInfo.linkedIn);
    _summaryController = TextEditingController(text: widget.personalInfo.professionalSummary);

    _addControllerListeners();
  }

  void _addControllerListeners() {
    _fullNameController.addListener(_updatePersonalInfo);
    _emailController.addListener(_updatePersonalInfo);
    _phoneController.addListener(_updatePersonalInfo);
    _locationController.addListener(_updatePersonalInfo);
    _websiteController.addListener(_updatePersonalInfo);
    _linkedInController.addListener(_updatePersonalInfo);
    _summaryController.addListener(_updatePersonalInfo);
  }

  void _removeControllerListeners() {
    _fullNameController.removeListener(_updatePersonalInfo);
    _emailController.removeListener(_updatePersonalInfo);
    _phoneController.removeListener(_updatePersonalInfo);
    _locationController.removeListener(_updatePersonalInfo);
    _websiteController.removeListener(_updatePersonalInfo);
    _linkedInController.removeListener(_updatePersonalInfo);
    _summaryController.removeListener(_updatePersonalInfo);
  }

  void _updatePersonalInfo() {
    if (!_isUpdatingFromExternal) {
      widget.onPersonalInfoUpdated(
        PersonalInfo(
          fullName: _fullNameController.text,
          email: _emailController.text,
          phone: _phoneController.text,
          location: _locationController.text,
          website: _websiteController.text,
          linkedIn: _linkedInController.text,
          professionalSummary: _summaryController.text,
        ),
      );
    }
  }

  @override
  void didUpdateWidget(PersonalInfoTab oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!_areControllersEqual(oldWidget.personalInfo)) {
      _isUpdatingFromExternal = true;

      _updateControllerIfChanged(_fullNameController, widget.personalInfo.fullName);
      _updateControllerIfChanged(_emailController, widget.personalInfo.email);
      _updateControllerIfChanged(_phoneController, widget.personalInfo.phone);
      _updateControllerIfChanged(_locationController, widget.personalInfo.location);
      _updateControllerIfChanged(_websiteController, widget.personalInfo.website);
      _updateControllerIfChanged(_linkedInController, widget.personalInfo.linkedIn);
      _updateControllerIfChanged(_summaryController, widget.personalInfo.professionalSummary);

      Future.delayed(Duration.zero, () {
        _isUpdatingFromExternal = false;
      });
    }
  }

  bool _areControllersEqual(PersonalInfo oldInfo) {
    return _fullNameController.text == oldInfo.fullName &&
        _emailController.text == oldInfo.email &&
        _phoneController.text == oldInfo.phone &&
        _locationController.text == oldInfo.location &&
        _websiteController.text == oldInfo.website &&
        _linkedInController.text == oldInfo.linkedIn &&
        _summaryController.text == oldInfo.professionalSummary;
  }

  void _updateControllerIfChanged(TextEditingController controller, String newValue) {
    if (controller.text != newValue) {
      controller.text = newValue;
    }
  }

  @override
  void dispose() {
    _removeControllerListeners();
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _websiteController.dispose();
    _linkedInController.dispose();
    _summaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: widget.isSmallMobile 
            ? const EdgeInsets.all(8.0)
            : const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(
              controller: _fullNameController,
              label: "Full Name",
              hint: "John Doe",
              isSmallMobile: widget.isSmallMobile,
            ),
            const SizedBox(height: 12),
            _buildTextField(
              controller: _emailController,
              label: "Email",
              hint: "john@example.com",
              keyboardType: TextInputType.emailAddress,
              isSmallMobile: widget.isSmallMobile,
            ),
            const SizedBox(height: 12),
            _buildTextField(
              controller: _phoneController,
              label: "Phone",
              hint: "+1 (555) 123-4567",
              keyboardType: TextInputType.phone,
              isSmallMobile: widget.isSmallMobile,
            ),
            const SizedBox(height: 12),
            _buildTextField(
              controller: _locationController,
              label: "Location",
              hint: "New York, NY",
              isSmallMobile: widget.isSmallMobile,
            ),
            const SizedBox(height: 12),
            _buildTextField(
              controller: _websiteController,
              label: "Website",
              hint: "https://johndoe.com",
              keyboardType: TextInputType.url,
              isSmallMobile: widget.isSmallMobile,
            ),
            const SizedBox(height: 12),
            _buildTextField(
              controller: _linkedInController,
              label: "LinkedIn",
              hint: "linkedin.com/in/johndoe",
              keyboardType: TextInputType.url,
              isSmallMobile: widget.isSmallMobile,
            ),
            const SizedBox(height: 12),
            _buildTextField(
              controller: _summaryController,
              label: "Professional Summary",
              hint: "Brief professional summary...",
              maxLines: 4,
              isSmallMobile: widget.isSmallMobile,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    required bool isSmallMobile,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: isSmallMobile ? 13 : 15,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            maxLines: maxLines,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: Color(0xffff6900),
                  width: 2,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: isSmallMobile ? 12 : 16,
                vertical: isSmallMobile ? 10 : 14,
              ),
            ),
            style: TextStyle(
              fontSize: isSmallMobile ? 14 : 16,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}

// Similar responsive updates for ExperienceTab, EducationTab, SkillsTab...
// (The pattern would be similar to PersonalInfoTab)

class ExperienceTab extends StatefulWidget {
  final List<Experience> experiences;
  final Function(Experience) onExperienceAdded;
  final Function(int, Experience) onExperienceUpdated;
  final Function(int) onExperienceRemoved;
  final bool isSmallMobile;

  const ExperienceTab({
    super.key,
    required this.experiences,
    required this.onExperienceAdded,
    required this.onExperienceUpdated,
    required this.onExperienceRemoved,
    this.isSmallMobile = false,
  });

  @override
  State<ExperienceTab> createState() => _ExperienceTabState();
}

class _ExperienceTabState extends State<ExperienceTab> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: widget.isSmallMobile 
              ? const EdgeInsets.all(8.0)
              : const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Work Experience",
                style: TextStyle(
                  fontSize: widget.isSmallMobile ? 16 : 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => widget.onExperienceAdded(Experience()),
                icon: Icon(Icons.add, size: widget.isSmallMobile ? 16 : 18, color: Colors.white),
                label: Text(
                  "Add Experience",
                  style: TextStyle(
                    fontSize: widget.isSmallMobile ? 12 : 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffff6900),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: widget.isSmallMobile ? 12 : 16,
                    vertical: widget.isSmallMobile ? 8 : 10,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: widget.experiences.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: EdgeInsets.only(
                    bottom: 16,
                    left: widget.isSmallMobile ? 8 : 16,
                    right: widget.isSmallMobile ? 8 : 16,
                  ),
                  itemCount: widget.experiences.length,
                  itemBuilder: (context, index) {
                    return ExperienceEntry(
                      key: ValueKey('experience_$index'),
                      experience: widget.experiences[index],
                      onUpdated: (experience) =>
                          widget.onExperienceUpdated(index, experience),
                      onRemoved: () => widget.onExperienceRemoved(index),
                      isSmallMobile: widget.isSmallMobile,
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.work_outline, 
              size: widget.isSmallMobile ? 40 : 60, 
              color: Colors.grey.shade400
            ),
            const SizedBox(height: 12),
            Text(
              "No experience added yet",
              style: TextStyle(
                fontSize: widget.isSmallMobile ? 14 : 16,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Click 'Add Experience' to get started",
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: widget.isSmallMobile ? 12 : 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ExperienceEntry extends StatefulWidget {
  final Experience experience;
  final Function(Experience) onUpdated;
  final VoidCallback onRemoved;
  final bool isSmallMobile;

  const ExperienceEntry({
    super.key,
    required this.experience,
    required this.onUpdated,
    required this.onRemoved,
    this.isSmallMobile = false,
  });

  @override
  State<ExperienceEntry> createState() => _ExperienceEntryState();
}

class _ExperienceEntryState extends State<ExperienceEntry> {
  late TextEditingController _jobTitleController;
  late TextEditingController _companyController;
  late TextEditingController _locationController;
  late TextEditingController _startDateController;
  late TextEditingController _endDateController;
  late TextEditingController _descriptionController;

  bool _isUpdatingFromExternal = false;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _jobTitleController = TextEditingController(text: widget.experience.jobTitle);
    _companyController = TextEditingController(text: widget.experience.company);
    _locationController = TextEditingController(text: widget.experience.location);
    _startDateController = TextEditingController(text: widget.experience.startDate);
    _endDateController = TextEditingController(text: widget.experience.endDate);
    _descriptionController = TextEditingController(text: widget.experience.description);

    _addControllerListeners();
  }

  void _addControllerListeners() {
    _jobTitleController.addListener(_updateExperience);
    _companyController.addListener(_updateExperience);
    _locationController.addListener(_updateExperience);
    _startDateController.addListener(_updateExperience);
    _endDateController.addListener(_updateExperience);
    _descriptionController.addListener(_updateExperience);
  }

  void _removeControllerListeners() {
    _jobTitleController.removeListener(_updateExperience);
    _companyController.removeListener(_updateExperience);
    _locationController.removeListener(_updateExperience);
    _startDateController.removeListener(_updateExperience);
    _endDateController.removeListener(_updateExperience);
    _descriptionController.removeListener(_updateExperience);
  }

  void _updateExperience() {
    if (!_isUpdatingFromExternal) {
      widget.onUpdated(
        Experience(
          jobTitle: _jobTitleController.text,
          company: _companyController.text,
          location: _locationController.text,
          startDate: _startDateController.text,
          endDate: _endDateController.text,
          description: _descriptionController.text,
        ),
      );
    }
  }

  @override
  void didUpdateWidget(ExperienceEntry oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.experience.hashCode != widget.experience.hashCode) {
      _isUpdatingFromExternal = true;

      _updateControllerIfChanged(_jobTitleController, widget.experience.jobTitle);
      _updateControllerIfChanged(_companyController, widget.experience.company);
      _updateControllerIfChanged(_locationController, widget.experience.location);
      _updateControllerIfChanged(_startDateController, widget.experience.startDate);
      _updateControllerIfChanged(_endDateController, widget.experience.endDate);
      _updateControllerIfChanged(_descriptionController, widget.experience.description);

      Future.delayed(Duration.zero, () {
        _isUpdatingFromExternal = false;
      });
    }
  }

  void _updateControllerIfChanged(TextEditingController controller, String newValue) {
    if (controller.text != newValue) {
      controller.text = newValue;
    }
  }

  @override
  void dispose() {
    _removeControllerListeners();
    _jobTitleController.dispose();
    _companyController.dispose();
    _locationController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.isSmallMobile ? 8 : 16),
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(minHeight: widget.isSmallMobile ? 300 : 460),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: widget.isSmallMobile 
              ? const EdgeInsets.all(12.0)
              : const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Experience Entry",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: widget.isSmallMobile ? 14 : 17,
                    ),
                  ),
                  IconButton(
                    onPressed: widget.onRemoved,
                    icon: Icon(
                      Icons.delete_outline,
                      size: widget.isSmallMobile ? 20 : 24,
                      color: const Color(0xffff6900),
                    ),
                    tooltip: "Delete Entry",
                  ),
                ],
              ),
              SizedBox(height: widget.isSmallMobile ? 8 : 16),
              _buildTextField(
                controller: _jobTitleController,
                label: "Job Title",
                hint: "Software Engineer",
                isSmallMobile: widget.isSmallMobile,
              ),
              SizedBox(height: widget.isSmallMobile ? 8 : 16),
              _buildTextField(
                controller: _companyController,
                label: "Company",
                hint: "Tech Corp",
                isSmallMobile: widget.isSmallMobile,
              ),
              SizedBox(height: widget.isSmallMobile ? 8 : 16),
              _buildTextField(
                controller: _locationController,
                label: "Location",
                hint: "San Francisco, CA",
                isSmallMobile: widget.isSmallMobile,
              ),
              SizedBox(height: widget.isSmallMobile ? 8 : 16),
              _buildTextField(
                controller: _startDateController,
                label: "Start Date",
                hint: "Jan 2022",
                isSmallMobile: widget.isSmallMobile,
              ),
              SizedBox(height: widget.isSmallMobile ? 8 : 16),
              _buildTextField(
                controller: _endDateController,
                label: "End Date",
                hint: "Present",
                isSmallMobile: widget.isSmallMobile,
              ),
              SizedBox(height: widget.isSmallMobile ? 8 : 16),
              _buildTextField(
                controller: _descriptionController,
                label: "Description",
                hint: "Describe your responsibilities and achievements...",
                maxLines: 4,
                isSmallMobile: widget.isSmallMobile,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    int maxLines = 1,
    required bool isSmallMobile,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: isSmallMobile ? 13 : 15,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: isSmallMobile ? 4 : 8),
        Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: TextField(
            controller: controller,
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: const Color(0xfff9fafb),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: Color(0xffff6900),
                  width: 2,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: isSmallMobile ? 12 : 16,
                vertical: isSmallMobile ? 10 : 14,
              ),
            ),
            style: TextStyle(
              fontSize: isSmallMobile ? 14 : 16,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}

// Similar responsive implementation for EducationTab and SkillsTab...
// (Following the same pattern as above)

class EducationTab extends StatefulWidget {
  final List<Education> education;
  final Function(Education) onEducationAdded;
  final Function(int, Education) onEducationUpdated;
  final Function(int) onEducationRemoved;
  final bool isSmallMobile;

  const EducationTab({
    super.key,
    required this.education,
    required this.onEducationAdded,
    required this.onEducationUpdated,
    required this.onEducationRemoved,
    this.isSmallMobile = false,
  });

  @override
  State<EducationTab> createState() => _EducationTabState();
}

class _EducationTabState extends State<EducationTab> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: widget.isSmallMobile 
              ? const EdgeInsets.all(8.0)
              : const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Education",
                style: TextStyle(
                  fontSize: widget.isSmallMobile ? 16 : 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => widget.onEducationAdded(Education()),
                icon: Icon(Icons.add, size: widget.isSmallMobile ? 16 : 18, color: Colors.white),
                label: Text(
                  "Add Education",
                  style: TextStyle(
                    fontSize: widget.isSmallMobile ? 12 : 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffff6900),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: widget.isSmallMobile ? 12 : 16,
                    vertical: widget.isSmallMobile ? 8 : 10,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: widget.education.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: EdgeInsets.only(
                    bottom: 16,
                    left: widget.isSmallMobile ? 8 : 16,
                    right: widget.isSmallMobile ? 8 : 16,
                  ),
                  itemCount: widget.education.length,
                  itemBuilder: (context, index) {
                    return EducationEntry(
                      key: ValueKey('education_$index'),
                      education: widget.education[index],
                      onUpdated: (education) =>
                          widget.onEducationUpdated(index, education),
                      onRemoved: () => widget.onEducationRemoved(index),
                      isSmallMobile: widget.isSmallMobile,
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.school_outlined, 
              size: widget.isSmallMobile ? 40 : 60, 
              color: Colors.grey.shade400
            ),
            const SizedBox(height: 12),
            Text(
              "No education added yet",
              style: TextStyle(
                fontSize: widget.isSmallMobile ? 14 : 16,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Click 'Add Education' to get started",
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: widget.isSmallMobile ? 12 : 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EducationEntry extends StatefulWidget {
  final Education education;
  final Function(Education) onUpdated;
  final VoidCallback onRemoved;
  final bool isSmallMobile;

  const EducationEntry({
    super.key,
    required this.education,
    required this.onUpdated,
    required this.onRemoved,
    this.isSmallMobile = false,
  });

  @override
  State<EducationEntry> createState() => _EducationEntryState();
}

class _EducationEntryState extends State<EducationEntry> {
  late TextEditingController _degreeController;
  late TextEditingController _schoolController;
  late TextEditingController _locationController;
  late TextEditingController _graduationDateController;
  late TextEditingController _gpaController;

  bool _isUpdatingFromExternal = false;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _degreeController = TextEditingController(text: widget.education.degree);
    _schoolController = TextEditingController(text: widget.education.school);
    _locationController = TextEditingController(text: widget.education.location);
    _graduationDateController = TextEditingController(text: widget.education.graduationDate);
    _gpaController = TextEditingController(text: widget.education.gpa);

    _addControllerListeners();
  }

  void _addControllerListeners() {
    _degreeController.addListener(_updateEducation);
    _schoolController.addListener(_updateEducation);
    _locationController.addListener(_updateEducation);
    _graduationDateController.addListener(_updateEducation);
    _gpaController.addListener(_updateEducation);
  }

  void _removeControllerListeners() {
    _degreeController.removeListener(_updateEducation);
    _schoolController.removeListener(_updateEducation);
    _locationController.removeListener(_updateEducation);
    _graduationDateController.removeListener(_updateEducation);
    _gpaController.removeListener(_updateEducation);
  }

  void _updateEducation() {
    if (!_isUpdatingFromExternal) {
      widget.onUpdated(
        Education(
          degree: _degreeController.text,
          school: _schoolController.text,
          location: _locationController.text,
          graduationDate: _graduationDateController.text,
          gpa: _gpaController.text,
        ),
      );
    }
  }

  @override
  void didUpdateWidget(EducationEntry oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.education.hashCode != widget.education.hashCode) {
      _isUpdatingFromExternal = true;

      _updateControllerIfChanged(_degreeController, widget.education.degree);
      _updateControllerIfChanged(_schoolController, widget.education.school);
      _updateControllerIfChanged(_locationController, widget.education.location);
      _updateControllerIfChanged(_graduationDateController, widget.education.graduationDate);
      _updateControllerIfChanged(_gpaController, widget.education.gpa);

      Future.delayed(Duration.zero, () {
        _isUpdatingFromExternal = false;
      });
    }
  }

  void _updateControllerIfChanged(TextEditingController controller, String newValue) {
    if (controller.text != newValue) {
      controller.text = newValue;
    }
  }

  @override
  void dispose() {
    _removeControllerListeners();
    _degreeController.dispose();
    _schoolController.dispose();
    _locationController.dispose();
    _graduationDateController.dispose();
    _gpaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.isSmallMobile ? 8 : 16),
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(minHeight: widget.isSmallMobile ? 250 : 400),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: widget.isSmallMobile 
              ? const EdgeInsets.all(12.0)
              : const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Education Entry",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: widget.isSmallMobile ? 14 : 17,
                    ),
                  ),
                  IconButton(
                    onPressed: widget.onRemoved,
                    icon: Icon(
                      Icons.delete_outline,
                      size: widget.isSmallMobile ? 20 : 24,
                      color: const Color(0xffff6900),
                    ),
                    tooltip: "Delete Entry",
                  ),
                ],
              ),
              SizedBox(height: widget.isSmallMobile ? 8 : 16),
              _buildTextField(
                controller: _degreeController,
                label: "Degree",
                hint: "Bachelor of Science in Computer Science",
                isSmallMobile: widget.isSmallMobile,
              ),
              SizedBox(height: widget.isSmallMobile ? 8 : 16),
              _buildTextField(
                controller: _schoolController,
                label: "School",
                hint: "University of Technology",
                isSmallMobile: widget.isSmallMobile,
              ),
              SizedBox(height: widget.isSmallMobile ? 8 : 16),
              _buildTextField(
                controller: _locationController,
                label: "Location",
                hint: "Boston, MA",
                isSmallMobile: widget.isSmallMobile,
              ),
              SizedBox(height: widget.isSmallMobile ? 8 : 16),
              _buildTextField(
                controller: _graduationDateController,
                label: "Graduation Date",
                hint: "May 2020",
                isSmallMobile: widget.isSmallMobile,
              ),
              SizedBox(height: widget.isSmallMobile ? 8 : 16),
              _buildTextField(
                controller: _gpaController,
                label: "GPA (Optional)",
                hint: "3.8/4.0",
                isSmallMobile: widget.isSmallMobile,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    int maxLines = 1,
    required bool isSmallMobile,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: isSmallMobile ? 13 : 15,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: isSmallMobile ? 4 : 8),
        Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: TextField(
            controller: controller,
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.grey),
              filled: true,
              fillColor: const Color(0xfff9fafb),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: Color(0xffff6900),
                  width: 2,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: isSmallMobile ? 12 : 16,
                vertical: isSmallMobile ? 10 : 14,
              ),
            ),
            style: TextStyle(
              fontSize: isSmallMobile ? 14 : 16,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}

class SkillsTab extends StatefulWidget {
  final List<String> skills;
  final Function(String) onSkillAdded;
  final Function(int, String) onSkillUpdated;
  final Function(int) onSkillRemoved;
  final bool isSmallMobile;

  const SkillsTab({
    super.key,
    required this.skills,
    required this.onSkillAdded,
    required this.onSkillUpdated,
    required this.onSkillRemoved,
    this.isSmallMobile = false,
  });

  @override
  State<SkillsTab> createState() => _SkillsTabState();
}

class _SkillsTabState extends State<SkillsTab> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: widget.isSmallMobile 
              ? const EdgeInsets.all(8.0)
              : const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Skills",
                style: TextStyle(
                  fontSize: widget.isSmallMobile ? 16 : 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => widget.onSkillAdded("New Skill"),
                icon: Icon(Icons.add, size: widget.isSmallMobile ? 16 : 18, color: Colors.white),
                label: Text(
                  "Add Skill",
                  style: TextStyle(
                    fontSize: widget.isSmallMobile ? 12 : 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffff6900),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: widget.isSmallMobile ? 12 : 16,
                    vertical: widget.isSmallMobile ? 8 : 10,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: widget.skills.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: EdgeInsets.only(
                    bottom: 16,
                    left: widget.isSmallMobile ? 8 : 16,
                    right: widget.isSmallMobile ? 8 : 16,
                  ),
                  itemCount: widget.skills.length,
                  itemBuilder: (context, index) {
                    return SkillEntry(
                      key: ValueKey('skill_${widget.skills[index]}_$index'),
                      skill: widget.skills[index],
                      onUpdated: (skill) => widget.onSkillUpdated(index, skill),
                      onRemoved: () => widget.onSkillRemoved(index),
                      isSmallMobile: widget.isSmallMobile,
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.star_outline, 
              size: widget.isSmallMobile ? 40 : 60, 
              color: Colors.grey.shade400
            ),
            const SizedBox(height: 12),
            Text(
              "No skills added yet",
              style: TextStyle(
                fontSize: widget.isSmallMobile ? 14 : 16,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Click 'Add Skill' to get started",
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: widget.isSmallMobile ? 12 : 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SkillEntry extends StatefulWidget {
  final String skill;
  final Function(String) onUpdated;
  final VoidCallback onRemoved;
  final bool isSmallMobile;

  const SkillEntry({
    super.key,
    required this.skill,
    required this.onUpdated,
    required this.onRemoved,
    this.isSmallMobile = false,
  });

  @override
  State<SkillEntry> createState() => _SkillEntryState();
}

class _SkillEntryState extends State<SkillEntry> {
  late TextEditingController _skillController;
  late FocusNode _focusNode;
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _skillController = TextEditingController(text: widget.skill);
    _focusNode = FocusNode();
  }

  void _updateSkill() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      if (_skillController.text.trim().isEmpty) {
        widget.onRemoved();
      } else {
        widget.onUpdated(_skillController.text.trim());
      }
    });
  }

  @override
  void didUpdateWidget(SkillEntry oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.skill != widget.skill && _skillController.text != widget.skill) {
      _skillController.text = widget.skill;
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _skillController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.isSmallMobile ? 8 : 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: widget.isSmallMobile 
              ? const EdgeInsets.all(12.0)
              : const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: widget.isSmallMobile ? 24 : 30,
                height: widget.isSmallMobile ? 24 : 30,
                decoration: BoxDecoration(
                  color: const Color(0xffff6900).withOpacity(0.1),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xffff6900)),
                ),
                child: Center(
                  child: Text(
                    "${widget.key.hashCode % 9 + 1}",
                    style: TextStyle(
                      fontSize: widget.isSmallMobile ? 10 : 12,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xffff6900),
                    ),
                  ),
                ),
              ),
              SizedBox(width: widget.isSmallMobile ? 8 : 12),
              Expanded(
                child: TextField(
                  controller: _skillController,
                  focusNode: _focusNode,
                  onChanged: (value) => _updateSkill(),
                  decoration: const InputDecoration(
                    hintText: "Enter skill (e.g., Flutter, Dart, Firebase)",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: TextStyle(
                    fontSize: widget.isSmallMobile ? 14 : 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: widget.isSmallMobile ? 6 : 10),
              IconButton(
                onPressed: widget.onRemoved,
                icon: Icon(
                  Icons.delete_outline,
                  size: widget.isSmallMobile ? 20 : 24,
                  color: const Color(0xffff6900),
                ),
                tooltip: "Delete Skill",
              ),
            ],
          ),
        ),
      ),
    );
  }
}