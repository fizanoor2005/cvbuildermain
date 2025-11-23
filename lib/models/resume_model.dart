class ResumeModel {
  final PersonalInfo personalInfo;
  final List<Experience> experiences;
  final List<Education> education;
  final List<String> skills;
  final List<Project> projects; // NEW
  final List<Certification> certifications; // NEW
  final String fileName;
  final int selectedTemplateIndex;

  const ResumeModel({
    required this.personalInfo,
    required this.experiences,
    required this.education,
    required this.skills,
    required this.projects, // NEW
    required this.certifications, // NEW
    this.fileName = '',
    this.selectedTemplateIndex = 4, // Default to Card 5
  });

  factory ResumeModel.empty() {
    return ResumeModel(
      personalInfo: PersonalInfo(),
      experiences: [],
      education: [],
      skills: [],
      projects: [], // NEW
      certifications: [], // NEW
      fileName: '',
      selectedTemplateIndex: 4, // Default to Card 5
    );
  }

  ResumeModel copyWith({
    PersonalInfo? personalInfo,
    List<Experience>? experiences,
    List<Education>? education,
    List<String>? skills,
    List<Project>? projects, // NEW
    List<Certification>? certifications, // NEW
    String? fileName,
    int? selectedTemplateIndex,
  }) {
    return ResumeModel(
      personalInfo: personalInfo ?? this.personalInfo,
      experiences: experiences ?? this.experiences,
      education: education ?? this.education,
      skills: skills ?? this.skills,
      projects: projects ?? this.projects, // NEW
      certifications: certifications ?? this.certifications, // NEW
      fileName: fileName ?? this.fileName,
      selectedTemplateIndex: selectedTemplateIndex ?? this.selectedTemplateIndex,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'personalInfo': personalInfo.toJson(),
      'experiences': experiences.map((e) => e.toJson()).toList(),
      'education': education.map((e) => e.toJson()).toList(),
      'skills': skills,
      'projects': projects.map((e) => e.toJson()).toList(), // NEW
      'certifications': certifications.map((e) => e.toJson()).toList(), // NEW
      'fileName': fileName,
      'selectedTemplateIndex': selectedTemplateIndex,
    };
  }

  factory ResumeModel.fromJson(Map<String, dynamic> json) {
    return ResumeModel(
      personalInfo: PersonalInfo.fromJson(json['personalInfo'] ?? {}),
      experiences: (json['experiences'] as List?)
              ?.map((e) => Experience.fromJson(e))
              .toList() ??
          [],
      education: (json['education'] as List?)
              ?.map((e) => Education.fromJson(e))
              .toList() ??
          [],
      skills: (json['skills'] as List?)?.cast<String>() ?? [],
      projects: (json['projects'] as List?) // NEW
              ?.map((e) => Project.fromJson(e))
              .toList() ??
          [],
      certifications: (json['certifications'] as List?) // NEW
              ?.map((e) => Certification.fromJson(e))
              .toList() ??
          [],
      fileName: json['fileName'] ?? '',
      selectedTemplateIndex: json['selectedTemplateIndex'] ?? 4,
    );
  }
}

class PersonalInfo {
  final String fullName;
  final String email;
  final String phone;
  final String location;
  final String website;
  final String linkedIn;
  final String professionalSummary;
  final String? profileImage;

  const PersonalInfo({
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.location = '',
    this.website = '',
    this.linkedIn = '',
    this.professionalSummary = '',
    this.profileImage,
  });

  PersonalInfo copyWith({
    String? fullName,
    String? email,
    String? phone,
    String? location,
    String? website,
    String? linkedIn,
    String? professionalSummary,
    String? profileImage,
  }) {
    return PersonalInfo(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      website: website ?? this.website,
      linkedIn: linkedIn ?? this.linkedIn,
      professionalSummary: professionalSummary ?? this.professionalSummary,
      profileImage: profileImage ?? this.profileImage,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'location': location,
      'website': website,
      'linkedIn': linkedIn,
      'professionalSummary': professionalSummary,
    };
  }

  factory PersonalInfo.fromJson(Map<String, dynamic> json) {
    return PersonalInfo(
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      location: json['location'] ?? '',
      website: json['website'] ?? '',
      linkedIn: json['linkedIn'] ?? '',
      professionalSummary: json['professionalSummary'] ?? '',
    );
  }
}

class Experience {
  final String jobTitle;
  final String company;
  final String location;
  final String startDate;
  final String endDate;
  final String description;
  final String? website;

  const Experience({
    this.jobTitle = '',
    this.company = '',
    this.location = '',
    this.startDate = '',
    this.endDate = '',
    this.description = '',
    this.website,
  });

  Experience copyWith({
    String? jobTitle,
    String? company,
    String? location,
    String? startDate,
    String? endDate,
    String? description,
    String? website,
  }) {
    return Experience(
      jobTitle: jobTitle ?? this.jobTitle,
      company: company ?? this.company,
      location: location ?? this.location,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      description: description ?? this.description,
      website: website ?? this.website,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'jobTitle': jobTitle,
      'company': company,
      'location': location,
      'startDate': startDate,
      'endDate': endDate,
      'description': description,
      'website': website,
    };
  }

  factory Experience.fromJson(Map<String, dynamic> json) {
    return Experience(
      jobTitle: json['jobTitle'] ?? '',
      company: json['company'] ?? '',
      location: json['location'] ?? '',
      startDate: json['startDate'] ?? '',
      endDate: json['endDate'] ?? '',
      description: json['description'] ?? '',
      website: json['website'],
    );
  }
}

class Education {
  final String degree;
  final String school;
  final String location;
  final String graduationDate;
  final String gpa;
  final String description; // NEW description field added

  const Education({
    this.degree = '',
    this.school = '',
    this.location = '',
    this.graduationDate = '',
    this.gpa = '',
    this.description = '', // NEW
  });

  Education copyWith({
    String? degree,
    String? school,
    String? location,
    String? graduationDate,
    String? gpa,
    String? description, // NEW
  }) {
    return Education(
      degree: degree ?? this.degree,
      school: school ?? this.school,
      location: location ?? this.location,
      graduationDate: graduationDate ?? this.graduationDate,
      gpa: gpa ?? this.gpa,
      description: description ?? this.description, // NEW
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'degree': degree,
      'school': school,
      'location': location,
      'graduationDate': graduationDate,
      'gpa': gpa,
      'description': description, // NEW
    };
  }

  factory Education.fromJson(Map<String, dynamic> json) {
    return Education(
      degree: json['degree'] ?? '',
      school: json['school'] ?? '',
      location: json['location'] ?? '',
      graduationDate: json['graduationDate'] ?? '',
      gpa: json['gpa'] ?? '',
      description: json['description'] ?? '', // NEW
    );
  }
}

// NEW PROJECT CLASS
class Project {
  final String name;
  final String description;
  final String? technologies;
  final String? link;

  const Project({
    required this.name,
    required this.description,
    this.technologies,
    this.link,
  });

  Project copyWith({
    String? name,
    String? description,
    String? technologies,
    String? link,
  }) {
    return Project(
      name: name ?? this.name,
      description: description ?? this.description,
      technologies: technologies ?? this.technologies,
      link: link ?? this.link,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'technologies': technologies,
      'link': link,
    };
  }

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      technologies: json['technologies'],
      link: json['link'],
    );
  }
}

// NEW CERTIFICATION CLASS
class Certification {
  final String name;
  final String organization;
  final String issueDate;
  final String? expiryDate;
  final String? url;

  const Certification({
    required this.name,
    required this.organization,
    required this.issueDate,
    this.expiryDate,
    this.url,
  });

  Certification copyWith({
    String? name,
    String? organization,
    String? issueDate,
    String? expiryDate,
    String? url,
  }) {
    return Certification(
      name: name ?? this.name,
      organization: organization ?? this.organization,
      issueDate: issueDate ?? this.issueDate,
      expiryDate: expiryDate ?? this.expiryDate,
      url: url ?? this.url,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'organization': organization,
      'issueDate': issueDate,
      'expiryDate': expiryDate,
      'url': url,
    };
  }

  factory Certification.fromJson(Map<String, dynamic> json) {
    return Certification(
      name: json['name'] ?? '',
      organization: json['organization'] ?? '',
      issueDate: json['issueDate'] ?? '',
      expiryDate: json['expiryDate'],
      url: json['url'],
    );
  }
}