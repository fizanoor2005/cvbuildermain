import 'package:cv_builder_main/models/resume_model.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:typed_data';


class PdfGenerator {
  
  static Future<Uint8List> generateResumePDFBytes({
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required String templateDesign,
    List<Project> projects = const [],
    List<Certification> certifications = const [],
  }) async {
    
    final pdf = pw.Document();
    
    if (templateDesign == 'creative') {
      await _buildMultiPageCard1(
        pdf,
        personalInfo: personalInfo,
        experiences: experiences,
        education: education,
        skills: skills,
        projects: projects,
        certifications: certifications,
      );
    } else {
      await _buildMultiPageCard5(
        pdf,
        personalInfo: personalInfo,
        experiences: experiences,
        education: education,
        skills: skills,
        projects: projects,
        certifications: certifications,
      );
    }
    
    return await pdf.save();
  }

  // ========== MULTI-PAGE CARD 1 (CREATIVE) ==========
  static Future<void> _buildMultiPageCard1(
    pw.Document pdf, {
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
  }) async {
    
    // PAGE 1 - Header and Main Sections
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.all(20),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // HEADER SECTION
              _buildCard1Header(personalInfo),
              pw.SizedBox(height: 20),
              
              // CONTENT SECTIONS - Only include what fits on first page
              _buildContentSectionsCard1(
                personalInfo: personalInfo,
                experiences: experiences,
                education: education,
                skills: skills,
                projects: projects,
                certifications: certifications,
                isFirstPage: true,
              ),
            ],
          );
        },
      ),
    );

    // ADDITIONAL PAGES - If content is too long
    final hasMoreContent = _hasRemainingContent(
      experiences: experiences,
      education: education,
      projects: projects,
      certifications: certifications,
    );

    if (hasMoreContent) {
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: pw.EdgeInsets.all(20),
          build: (pw.Context context) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Page 2+ Header
                pw.Text(
                  'Resume - Continued',
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColor.fromHex('#384c41'),
                  ),
                ),
                pw.SizedBox(height: 15),
                pw.Divider(color: PdfColor.fromHex('#384c41')),
                pw.SizedBox(height: 20),
                
                // Remaining content
                _buildContentSectionsCard1(
                  personalInfo: personalInfo,
                  experiences: experiences,
                  education: education,
                  skills: skills,
                  projects: projects,
                  certifications: certifications,
                  isFirstPage: false,
                ),
              ],
            );
          },
        ),
      );
    }
  }

  // ========== MULTI-PAGE CARD 5 (SIMPLE) ==========
  static Future<void> _buildMultiPageCard5(
    pw.Document pdf, {
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
  }) async {
    
    // PAGE 1 - Header and Main Sections
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (pw.Context context) {
          return pw.Column(
            children: [
              // HEADER SECTION
              _buildCard5Header(personalInfo),
              
              // CONTENT SECTION
              pw.Padding(
                padding: pw.EdgeInsets.all(20),
                child: _buildContentSectionsCard5(
                  personalInfo: personalInfo,
                  experiences: experiences,
                  education: education,
                  skills: skills,
                  projects: projects,
                  certifications: certifications,
                  isFirstPage: true,
                ),
              ),
            ],
          );
        },
      ),
    );

    // ADDITIONAL PAGES - If content is too long
    final hasMoreContent = _hasRemainingContent(
      experiences: experiences,
      education: education,
      projects: projects,
      certifications: certifications,
    );

    if (hasMoreContent) {
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: pw.EdgeInsets.all(20),
          build: (pw.Context context) {
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // Page 2+ Header
                pw.Text(
                  'Resume - Continued',
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColor.fromHex('#A52C4A'),
                  ),
                ),
                pw.SizedBox(height: 15),
                pw.Divider(color: PdfColor.fromHex('#A52C4A')),
                pw.SizedBox(height: 20),
                
                // Remaining content
                _buildContentSectionsCard5(
                  personalInfo: personalInfo,
                  experiences: experiences,
                  education: education,
                  skills: skills,
                  projects: projects,
                  certifications: certifications,
                  isFirstPage: false,
                ),
              ],
            );
          },
        ),
      );
    }
  }

  // ========== HEADER SECTIONS ==========

  static pw.Widget _buildCard1Header(PersonalInfo personalInfo) {
    return pw.Container(
      width: double.infinity,
      color: PdfColors.white,
      padding: pw.EdgeInsets.all(15),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                if (personalInfo.fullName.isNotEmpty)
                  pw.Text(
                    personalInfo.fullName.toUpperCase(),
                    style: pw.TextStyle(
                      color: PdfColor.fromHex('#384c41'),
                      fontSize: 18,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                pw.SizedBox(height: 4),

                if (personalInfo.professionalSummary.isNotEmpty)
                  pw.Text(
                    personalInfo.professionalSummary.length > 80
                        ? '${personalInfo.professionalSummary.substring(0, 80)}...'
                        : personalInfo.professionalSummary,
                    style: pw.TextStyle(
                      color: PdfColor.fromHex('#384c41'),
                      fontSize: 10,
                    ),
                  ),
                pw.SizedBox(height: 8),

                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    if (personalInfo.phone.isNotEmpty)
                      _buildContactRow(personalInfo.phone, PdfColor.fromHex('#384c41')),
                    if (personalInfo.email.isNotEmpty)
                      _buildContactRow(personalInfo.email, PdfColor.fromHex('#384c41')),
                    if (personalInfo.linkedIn.isNotEmpty)
                      _buildContactRow(personalInfo.linkedIn, PdfColor.fromHex('#384c41')),
                    if (personalInfo.location.isNotEmpty)
                      _buildContactRow(personalInfo.location, PdfColor.fromHex('#384c41')),
                  ],
                ),
              ],
            ),
          ),

          pw.Container(
            width: 60,
            height: 60,
            decoration: pw.BoxDecoration(
              color: PdfColors.grey,
              shape: pw.BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildCard5Header(PersonalInfo personalInfo) {
    return pw.Container(
      width: double.infinity,
      color: PdfColor.fromHex('#A52C4A'),
      padding: pw.EdgeInsets.all(20),
      child: pw.Column(
        children: [
          pw.Container(
            width: 50,
            height: 50,
            decoration: pw.BoxDecoration(
              color: PdfColors.white,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.SizedBox(height: 10),

          if (personalInfo.fullName.isNotEmpty)
            pw.Text(
              personalInfo.fullName.toUpperCase(),
              style: pw.TextStyle(
                color: PdfColors.white,
                fontSize: 18,
                fontWeight: pw.FontWeight.bold,
              ),
              textAlign: pw.TextAlign.center,
            ),

          pw.SizedBox(height: 5),

          if (personalInfo.professionalSummary.isNotEmpty)
            pw.Text(
              personalInfo.professionalSummary.length > 80
                  ? '${personalInfo.professionalSummary.substring(0, 80)}...'
                  : personalInfo.professionalSummary,
              style: pw.TextStyle(
                color: PdfColors.white,
                fontSize: 10,
              ),
              textAlign: pw.TextAlign.center,
            ),

          pw.SizedBox(height: 10),

          pw.Column(
            children: [
              if (personalInfo.phone.isNotEmpty)
                _buildContactRowWhite(personalInfo.phone),
              if (personalInfo.email.isNotEmpty)
                _buildContactRowWhite(personalInfo.email),
              if (personalInfo.linkedIn.isNotEmpty)
                _buildContactRowWhite(personalInfo.linkedIn),
            ],
          ),
        ],
      ),
    );
  }

  // ========== CONTENT SECTIONS WITH PAGE MANAGEMENT ==========

  static pw.Widget _buildContentSectionsCard1({
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    required bool isFirstPage,
  }) {
    final sections = <pw.Widget>[];
    
    // On first page, include summary and first few items
    if (isFirstPage) {
      if (personalInfo.professionalSummary.isNotEmpty) {
        sections.addAll([
          _buildSectionTitle('PROFESSIONAL SUMMARY'),
          pw.SizedBox(height: 8),
          pw.Text(
            personalInfo.professionalSummary,
            style: pw.TextStyle(fontSize: 10, height: 1.4),
          ),
          pw.SizedBox(height: 15),
        ]);
      }

      // First 2 experiences
      if (experiences.isNotEmpty) {
        sections.addAll([
          _buildSectionTitle('WORK EXPERIENCE'),
          pw.SizedBox(height: 8),
        ]);
        final experiencesToShow = experiences.take(2).toList();
        sections.addAll(experiencesToShow.map((exp) => _buildExperienceItem(exp)).toList());
        if (experiences.length > 2) {
          sections.add(pw.Text(
            '... and ${experiences.length - 2} more experiences (continued on next page)',
            style: pw.TextStyle(fontSize: 9, fontStyle: pw.FontStyle.italic),
          ));
        }
        sections.add(pw.SizedBox(height: 15));
      }

      // First 2 education items
      if (education.isNotEmpty) {
        sections.addAll([
          _buildSectionTitle('EDUCATION'),
          pw.SizedBox(height: 8),
        ]);
        final educationToShow = education.take(2).toList();
        sections.addAll(educationToShow.map((edu) => _buildEducationItem(edu)).toList());
        if (education.length > 2) {
          sections.add(pw.Text(
            '... and ${education.length - 2} more education entries (continued on next page)',
            style: pw.TextStyle(fontSize: 9, fontStyle: pw.FontStyle.italic),
          ));
        }
        sections.add(pw.SizedBox(height: 15));
      }

      // Skills (always show on first page)
      if (skills.isNotEmpty) {
        sections.addAll([
          _buildSectionTitle('SKILLS'),
          pw.SizedBox(height: 8),
          _buildSkillsSection(skills),
          pw.SizedBox(height: 15),
        ]);
      }
    } else {
      // On subsequent pages, show remaining content
      
      // Remaining experiences (skip first 2)
      if (experiences.length > 2) {
        sections.addAll([
          _buildSectionTitle('WORK EXPERIENCE (CONTINUED)'),
          pw.SizedBox(height: 8),
        ]);
        final remainingExperiences = experiences.skip(2).toList();
        sections.addAll(remainingExperiences.map((exp) => _buildExperienceItem(exp)).toList());
        sections.add(pw.SizedBox(height: 15));
      }

      // Remaining education (skip first 2)
      if (education.length > 2) {
        sections.addAll([
          _buildSectionTitle('EDUCATION (CONTINUED)'),
          pw.SizedBox(height: 8),
        ]);
        final remainingEducation = education.skip(2).toList();
        sections.addAll(remainingEducation.map((edu) => _buildEducationItem(edu)).toList());
        sections.add(pw.SizedBox(height: 15));
      }

      // Projects
      if (projects.isNotEmpty) {
        sections.addAll([
          _buildSectionTitle('PROJECTS'),
          pw.SizedBox(height: 8),
        ]);
        sections.addAll(projects.map((project) => _buildProjectItem(project)).toList());
        sections.add(pw.SizedBox(height: 15));
      }

      // Certifications
      if (certifications.isNotEmpty) {
        sections.addAll([
          _buildSectionTitle('CERTIFICATIONS'),
          pw.SizedBox(height: 8),
        ]);
        sections.addAll(certifications.map((cert) => _buildCertificationItem(cert)).toList());
      }
    }

    return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: sections);
  }

  static pw.Widget _buildContentSectionsCard5({
    required PersonalInfo personalInfo,
    required List<Experience> experiences,
    required List<Education> education,
    required List<String> skills,
    required List<Project> projects,
    required List<Certification> certifications,
    required bool isFirstPage,
  }) {
    final sections = <pw.Widget>[];
    
    if (isFirstPage) {
      if (personalInfo.professionalSummary.isNotEmpty) {
        sections.addAll([
          _buildSectionTitleRed('PROFESSIONAL SUMMARY'),
          pw.SizedBox(height: 8),
          pw.Text(
            personalInfo.professionalSummary,
            style: pw.TextStyle(fontSize: 10, height: 1.4),
          ),
          pw.SizedBox(height: 15),
        ]);
      }

      // First 2 experiences
      if (experiences.isNotEmpty) {
        sections.addAll([
          _buildSectionTitleRed('WORK EXPERIENCE'),
          pw.SizedBox(height: 8),
        ]);
        final experiencesToShow = experiences.take(2).toList();
        sections.addAll(experiencesToShow.map((exp) => _buildExperienceItem(exp)).toList());
        if (experiences.length > 2) {
          sections.add(pw.Text(
            '... and ${experiences.length - 2} more experiences',
            style: pw.TextStyle(fontSize: 9, fontStyle: pw.FontStyle.italic),
          ));
        }
        sections.add(pw.SizedBox(height: 15));
      }

      // First 2 education items
      if (education.isNotEmpty) {
        sections.addAll([
          _buildSectionTitleRed('EDUCATION'),
          pw.SizedBox(height: 8),
        ]);
        final educationToShow = education.take(2).toList();
        sections.addAll(educationToShow.map((edu) => _buildEducationItem(edu)).toList());
        if (education.length > 2) {
          sections.add(pw.Text(
            '... and ${education.length - 2} more education entries',
            style: pw.TextStyle(fontSize: 9, fontStyle: pw.FontStyle.italic),
          ));
        }
        sections.add(pw.SizedBox(height: 15));
      }

      // Skills
      if (skills.isNotEmpty) {
        sections.addAll([
          _buildSectionTitleRed('SKILLS'),
          pw.SizedBox(height: 8),
          _buildSkillsSection(skills),
          pw.SizedBox(height: 15),
        ]);
      }
    } else {
      // Remaining experiences
      if (experiences.length > 2) {
        sections.addAll([
          _buildSectionTitleRed('WORK EXPERIENCE (CONTINUED)'),
          pw.SizedBox(height: 8),
        ]);
        final remainingExperiences = experiences.skip(2).toList();
        sections.addAll(remainingExperiences.map((exp) => _buildExperienceItem(exp)).toList());
        sections.add(pw.SizedBox(height: 15));
      }

      // Remaining education
      if (education.length > 2) {
        sections.addAll([
          _buildSectionTitleRed('EDUCATION (CONTINUED)'),
          pw.SizedBox(height: 8),
        ]);
        final remainingEducation = education.skip(2).toList();
        sections.addAll(remainingEducation.map((edu) => _buildEducationItem(edu)).toList());
        sections.add(pw.SizedBox(height: 15));
      }

      // Projects
      if (projects.isNotEmpty) {
        sections.addAll([
          _buildSectionTitleRed('PROJECTS'),
          pw.SizedBox(height: 8),
        ]);
        sections.addAll(projects.map((project) => _buildProjectItem(project)).toList());
        sections.add(pw.SizedBox(height: 15));
      }

      // Certifications
      if (certifications.isNotEmpty) {
        sections.addAll([
          _buildSectionTitleRed('CERTIFICATIONS'),
          pw.SizedBox(height: 8),
        ]);
        sections.addAll(certifications.map((cert) => _buildCertificationItem(cert)).toList());
      }
    }

    return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: sections);
  }

  // ========== HELPER METHODS ==========

  static bool _hasRemainingContent({
    required List<Experience> experiences,
    required List<Education> education,
    required List<Project> projects,
    required List<Certification> certifications,
  }) {
    return experiences.length > 2 || 
           education.length > 2 || 
           projects.isNotEmpty || 
           certifications.isNotEmpty;
  }

  static pw.Widget _buildSectionTitle(String title) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(
            color: PdfColor.fromHex('#384c41'),
            fontSize: 12,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Container(
          height: 1,
          width: double.infinity,
          color: PdfColor.fromHex('#384c41'),
        ),
      ],
    );
  }

  static pw.Widget _buildSectionTitleRed(String title) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(
            color: PdfColor.fromHex('#A52C4A'),
            fontSize: 12,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Container(
          height: 1,
          width: double.infinity,
          color: PdfColor.fromHex('#A52C4A'),
        ),
      ],
    );
  }

  static pw.Widget _buildContactRow(String text, PdfColor color) {
    return pw.Padding(
      padding: pw.EdgeInsets.only(bottom: 2),
      child: pw.Row(
        children: [
          pw.Container(
            width: 4,
            height: 4,
            margin: pw.EdgeInsets.only(right: 6),
            decoration: pw.BoxDecoration(
              color: color,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.Text(text, style: pw.TextStyle(fontSize: 9)),
        ],
      ),
    );
  }

  static pw.Widget _buildContactRowWhite(String text) {
    return pw.Padding(
      padding: pw.EdgeInsets.only(bottom: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.center,
        children: [
          pw.Container(
            width: 4,
            height: 4,
            margin: pw.EdgeInsets.only(right: 6),
            decoration: pw.BoxDecoration(
              color: PdfColors.white,
              shape: pw.BoxShape.circle,
            ),
          ),
          pw.Text(
            text,
            style: pw.TextStyle(color: PdfColors.white, fontSize: 9),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildExperienceItem(Experience exp) {
    return pw.Container(
      margin: pw.EdgeInsets.only(bottom: 10),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  exp.jobTitle.isNotEmpty ? exp.jobTitle : 'Job Title',
                  style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
                ),
              ),
              pw.Text(
                '${exp.startDate}${exp.endDate.isNotEmpty ? ' - ${exp.endDate}' : ' - Present'}',
                style: pw.TextStyle(fontSize: 9, color: PdfColors.grey),
              ),
            ],
          ),
          if (exp.company.isNotEmpty)
            pw.Text(
              exp.company,
              style: pw.TextStyle(fontSize: 10, fontStyle: pw.FontStyle.italic),
            ),
          if (exp.description.isNotEmpty) ...[
            pw.SizedBox(height: 4),
            pw.Text(
              exp.description.length > 200 
                  ? '${exp.description.substring(0, 200)}...' 
                  : exp.description,
              style: pw.TextStyle(fontSize: 9, height: 1.3),
            ),
          ],
        ],
      ),
    );
  }

  static pw.Widget _buildEducationItem(Education edu) {
    return pw.Container(
      margin: pw.EdgeInsets.only(bottom: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Text(
                  edu.degree.isNotEmpty ? edu.degree : 'Degree',
                  style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
                ),
              ),
              if (edu.graduationDate.isNotEmpty)
                pw.Text(
                  edu.graduationDate,
                  style: pw.TextStyle(fontSize: 9, color: PdfColors.grey),
                ),
            ],
          ),
          if (edu.school.isNotEmpty)
            pw.Text(edu.school, style: pw.TextStyle(fontSize: 10)),
        ],
      ),
    );
  }

  static pw.Widget _buildSkillsSection(List<String> skills) {
    return pw.Wrap(
      spacing: 8,
      runSpacing: 4,
      children: skills.take(15).map((skill) => // Limit skills to prevent overflow
        pw.Container(
          padding: pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: pw.BoxDecoration(
            color: PdfColors.grey100,
            borderRadius: pw.BorderRadius.circular(12),
          ),
          child: pw.Text(skill, style: pw.TextStyle(fontSize: 9)),
        ),
      ).toList(),
    );
  }

  static pw.Widget _buildProjectItem(Project project) {
    return pw.Container(
      margin: pw.EdgeInsets.only(bottom: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            project.name.isNotEmpty ? project.name : 'Project Name',
            style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
          ),
          if (project.description.isNotEmpty) ...[
            pw.SizedBox(height: 2),
            pw.Text(
              project.description.length > 150 
                  ? '${project.description.substring(0, 150)}...' 
                  : project.description,
              style: pw.TextStyle(fontSize: 9),
            ),
          ],
        ],
      ),
    );
  }

  static pw.Widget _buildCertificationItem(Certification cert) {
    return pw.Container(
      margin: pw.EdgeInsets.only(bottom: 8),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            cert.name.isNotEmpty ? cert.name : 'Certification',
            style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
          ),
          if (cert.organization.isNotEmpty)
            pw.Text(cert.organization, style: pw.TextStyle(fontSize: 10)),
        ],
      ),
    );
  }
}