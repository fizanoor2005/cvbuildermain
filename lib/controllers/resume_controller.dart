import 'package:cv_builder_main/models/resume_model.dart';
import 'package:cv_builder_main/services/file_parser_service.dart';
import 'package:cv_builder_main/services/storage_service.dart';
import 'package:cv_builder_main/views/widgets/pdf_generator.dart';
import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

// import 'package:team/services/pdf_generator.dart';

class ResumeController extends ChangeNotifier {
  ResumeModel _resume = ResumeModel.empty();
  int _selectedIndex = 0;
  int _pressedIndex = 0;
  bool _isClicked = false;
  bool _isHovered = false;
  bool _isLoading = true;
  bool _isSaving = false;
  bool _isUploading = false;

  final StorageService _storageService = StorageService();
  final FileParserService _fileParserService = FileParserService();

  BuildContext? _currentContext;

  // Template designs mapping
  final Map<int, String> _templateDesigns = {
    0: 'creative',
    1: 'basic', 
    2: 'modern',
    3: 'professional',
    4: 'simple',
    5: 'professional',
    6: 'professional',
    7: 'modern',
    8: 'modern',
  };

  ResumeModel get resume => _resume;
  int get selectedIndex => _selectedIndex;
  int get pressedIndex => _pressedIndex;
  bool get isClicked => _isClicked;
  bool get isHovered => _isHovered;
  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
  bool get isUploading => _isUploading;

  PersonalInfo get personalInfo => _resume.personalInfo;
  List<Experience> get experiences => _resume.experiences;
  List<Education> get education => _resume.education;
  List<String> get skills => _resume.skills;
  List<Project> get projects => _resume.projects;
  List<Certification> get certifications => _resume.certifications;

  String get selectedTemplateDesign {
    return _templateDesigns[_resume.selectedTemplateIndex] ?? 'simple';
  }

  ResumeController() {
    _initializeData();
  }

  Future<void> _initializeData() async {
    await loadData();
  }

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void setPressedIndex(int index) {
    _pressedIndex = index;
    notifyListeners();
  }

  void setIsClicked(bool value) {
    _isClicked = value;
    notifyListeners();
  }

  void setIsHovered(bool value) {
    _isHovered = value;
    notifyListeners();
  }

  void setContext(BuildContext context) {
    _currentContext = context;
  }

  Future<void> pickFile() async {
    try {
      print("🎯 Pick file method called");
      _isUploading = true;
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 100));

      final parsedData = await _fileParserService.pickAndParseFile();
      
      if (parsedData != null) {
        print("✅ File parsed successfully with ACTUAL DATA");
        _updateResumeWithParsedData(parsedData);
        
        _resume = _resume.copyWith(fileName: parsedData['fileName'] ?? 'uploaded_cv.pdf');
        
        await _saveResumeData();
        
        _selectedIndex = 1;
        notifyListeners();
        
        _showUploadSuccess();
        
        print("🎉 Actual CV data loaded into forms successfully!");
      } else {
        print("❌ No data parsed from file");
        _showUploadError("No file selected or file could not be read");
      }
    } catch (e) {
      print('❌ Error uploading file: $e');
      _showUploadError(e.toString());
    } finally {
      _isUploading = false;
      notifyListeners();
    }
  }

  void _updateResumeWithParsedData(Map<String, dynamic> parsedData) {
    final personalInfo = _resume.personalInfo.copyWith(
      fullName: parsedData['fullName'] ?? _resume.personalInfo.fullName,
      email: parsedData['email'] ?? _resume.personalInfo.email,
      phone: parsedData['phone'] ?? _resume.personalInfo.phone,
      location: parsedData['location'] ?? _resume.personalInfo.location,
      website: parsedData['website'] ?? _resume.personalInfo.website,
      linkedIn: parsedData['linkedIn'] ?? _resume.personalInfo.linkedIn,
      professionalSummary: parsedData['summary'] ?? _resume.personalInfo.professionalSummary,
    );

    final List<Experience> newExperiences = [];
    final parsedExperiences = parsedData['experiences'] ?? [];
    for (var exp in parsedExperiences) {
      newExperiences.add(Experience(
        jobTitle: exp['jobTitle']?.toString() ?? '',
        company: exp['company']?.toString() ?? '',
        location: exp['location']?.toString() ?? '',
        startDate: exp['startDate']?.toString() ?? '',
        endDate: exp['endDate']?.toString() ?? '',
        description: exp['description']?.toString() ?? '',
      ));
    }

    final List<Education> newEducation = [];
    final parsedEducation = parsedData['education'] ?? [];
    for (var edu in parsedEducation) {
      newEducation.add(Education(
        degree: edu['degree']?.toString() ?? '',
        school: edu['school']?.toString() ?? '',
        location: edu['location']?.toString() ?? '',
        graduationDate: edu['graduationDate']?.toString() ?? '',
        gpa: edu['gpa']?.toString() ?? '',
      ));
    }

    final List<String> newSkills = [];
    final parsedSkills = parsedData['skills'] ?? [];
    for (var skill in parsedSkills) {
      if (skill.toString().isNotEmpty) {
        newSkills.add(skill.toString());
      }
    }

    _resume = _resume.copyWith(
      personalInfo: personalInfo,
      experiences: newExperiences.isNotEmpty ? newExperiences : _resume.experiences,
      education: newEducation.isNotEmpty ? newEducation : _resume.education,
      skills: newSkills.isNotEmpty ? newSkills : _resume.skills,
    );

    print("📊 Actual Data Summary:");
    print("   👤 Name: ${personalInfo.fullName}");
    print("   📧 Email: ${personalInfo.email}");
    print("   📞 Phone: ${personalInfo.phone}");
    print("   💼 Experiences: ${newExperiences.length}");
    print("   🎓 Education: ${newEducation.length}");
    print("   🔧 Skills: ${newSkills.length}");
  }

  void _showUploadSuccess() {
    if (_currentContext != null && _currentContext!.mounted) {
      ScaffoldMessenger.of(_currentContext!).showSnackBar(
        const SnackBar(
          content: Text('CV uploaded successfully! Your actual data has been extracted and filled in the forms.'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 4),
        ),
      );
    }
  }

  void _showUploadError(String error) {
    if (_currentContext != null && _currentContext!.mounted) {
      ScaffoldMessenger.of(_currentContext!).showSnackBar(
        SnackBar(
          content: Text('Error: $error'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    try {
      _resume = await _storageService.getResumeData();
      print('✅ Data loaded successfully: ${_resume.personalInfo.fullName}');
    } catch (e) {
      print('❌ Error loading data: $e');
      _resume = ResumeModel.empty();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _saveResumeData() async {
    if (_isSaving) return;
    
    _isSaving = true;
    notifyListeners();

    try {
      await _storageService.saveResumeData(_resume);
      print('💾 Data saved: ${_resume.personalInfo.fullName}');
    } catch (e) {
      print('❌ Error saving data: $e');
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  Future<void> saveResume(BuildContext context) async {
    await _saveResumeData();
    
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Resume saved successfully!'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  // ✅ FIXED PDF Download Method
Future<void> downloadPDF(BuildContext context) async {
  try {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: Color(0xffff6900)),
      ),
    );

    await _saveResumeData();
    
    final pdfBytes = await PdfGenerator.generateResumePDFBytes(
      personalInfo: _resume.personalInfo,
      experiences: _resume.experiences,
      education: _resume.education,
      skills: _resume.skills,
      projects: _resume.projects,
      certifications: _resume.certifications,
      templateDesign: selectedTemplateDesign,
    );

    if (context.mounted) {
      Navigator.of(context).pop();
    }

    await Printing.sharePdf(
      bytes: pdfBytes,
      filename: '${_resume.personalInfo.fullName.isNotEmpty ? _resume.personalInfo.fullName.replaceAll(' ', '_') : 'resume'}_resume.pdf',
    );

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('PDF downloaded successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  } catch (e) {
    if (context.mounted) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
    print("PDF Error: $e");
  }
}

  // Personal Info Methods
  void updatePersonalInfo(PersonalInfo newInfo) {
    _resume = _resume.copyWith(personalInfo: newInfo);
    _saveResumeData();
  }

  // Experience Methods
  void addExperience(Experience experience) {
    final newExperiences = List<Experience>.from(_resume.experiences)..add(experience);
    _resume = _resume.copyWith(experiences: newExperiences);
    _saveResumeData();
    notifyListeners();
  }

  void updateExperience(int index, Experience experience) {
    if (index >= 0 && index < _resume.experiences.length) {
      final newExperiences = List<Experience>.from(_resume.experiences);
      newExperiences[index] = experience;
      _resume = _resume.copyWith(experiences: newExperiences);
      _saveResumeData();
      notifyListeners();
    }
  }

  void removeExperience(int index) {
    if (index >= 0 && index < _resume.experiences.length) {
      final newExperiences = List<Experience>.from(_resume.experiences);
      newExperiences.removeAt(index);
      _resume = _resume.copyWith(experiences: newExperiences);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Education Methods
  void addEducation(Education education) {
    final newEducation = List<Education>.from(_resume.education)..add(education);
    _resume = _resume.copyWith(education: newEducation);
    _saveResumeData();
    notifyListeners();
  }

  void updateEducation(int index, Education education) {
    if (index >= 0 && index < _resume.education.length) {
      final newEducation = List<Education>.from(_resume.education);
      newEducation[index] = education;
      _resume = _resume.copyWith(education: newEducation);
      _saveResumeData();
      notifyListeners();
    }
  }

  void removeEducation(int index) {
    if (index >= 0 && index < _resume.education.length) {
      final newEducation = List<Education>.from(_resume.education);
      newEducation.removeAt(index);
      _resume = _resume.copyWith(education: newEducation);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Skills Methods
  void addSkill(String skill) {
    final newSkills = List<String>.from(_resume.skills)..add(skill);
    _resume = _resume.copyWith(skills: newSkills);
    _saveResumeData();
    notifyListeners();
  }

  void updateSkill(int index, String skill) {
    if (index >= 0 && index < _resume.skills.length) {
      final newSkills = List<String>.from(_resume.skills);
      newSkills[index] = skill;
      _resume = _resume.copyWith(skills: newSkills);
      _saveResumeData();
      notifyListeners();
    }
  }

  void removeSkill(int index) {
    if (index >= 0 && index < _resume.skills.length) {
      final newSkills = List<String>.from(_resume.skills);
      newSkills.removeAt(index);
      _resume = _resume.copyWith(skills: newSkills);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Projects Methods
  void addProject(Project project) {
    final newProjects = List<Project>.from(_resume.projects)..add(project);
    _resume = _resume.copyWith(projects: newProjects);
    _saveResumeData();
    notifyListeners();
  }

  void updateProject(int index, Project project) {
    if (index >= 0 && index < _resume.projects.length) {
      final newProjects = List<Project>.from(_resume.projects);
      newProjects[index] = project;
      _resume = _resume.copyWith(projects: newProjects);
      _saveResumeData();
      notifyListeners();
    }
  }

  void removeProject(int index) {
    if (index >= 0 && index < _resume.projects.length) {
      final newProjects = List<Project>.from(_resume.projects);
      newProjects.removeAt(index);
      _resume = _resume.copyWith(projects: newProjects);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Certifications Methods
  void addCertification(Certification certification) {
    final newCertifications = List<Certification>.from(_resume.certifications)..add(certification);
    _resume = _resume.copyWith(certifications: newCertifications);
    _saveResumeData();
    notifyListeners();
  }

  void updateCertification(int index, Certification certification) {
    if (index >= 0 && index < _resume.certifications.length) {
      final newCertifications = List<Certification>.from(_resume.certifications);
      newCertifications[index] = certification;
      _resume = _resume.copyWith(certifications: newCertifications);
      _saveResumeData();
      notifyListeners();
    }
  }

  void removeCertification(int index) {
    if (index >= 0 && index < _resume.certifications.length) {
      final newCertifications = List<Certification>.from(_resume.certifications);
      newCertifications.removeAt(index);
      _resume = _resume.copyWith(certifications: newCertifications);
      _saveResumeData();
      notifyListeners();
    }
  }

  // Template Methods
  void selectTemplate(int index) {
    _resume = _resume.copyWith(selectedTemplateIndex: index);
    _saveResumeData();
    notifyListeners();
  }

  // Clear all data
  Future<void> clearAll() async {
    _resume = ResumeModel.empty();
    await _storageService.clearAllData();
    notifyListeners();
  }
}