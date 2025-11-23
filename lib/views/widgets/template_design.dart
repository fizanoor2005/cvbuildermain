// lib/views/widgets/template_design.dart
import 'package:flutter/material.dart';

class TemplateDesigns {
static Map<String, dynamic> getDesignConfig(int templateId) {
  switch (templateId) {
    case 0:
      return getCard1Design(); // Creative Design
    case 1:
      return getCard2Design(); // Basic Layout
    case 2:
      return getCard3Design(); // Modern Interface
    case 3:
      return getCard4Design(); // Executive Profile
    case 4:
      return getCard5Design(); // Simple Format
    case 5:
      return getCard6Design(); // Professional Simple
    case 6:
      return getCard7Design(); // Modern Simple
    case 7:
      return getCard8Design(); // Modern Professional
    case 8:
      return getCard9Design(); // Blue Professional
    case 9:
      return getCard10Design(); // Clean Professional
    case 10:
      return getCard11Design(); // Creative Dark Theme
    case 11:
      // return getCard12Design(); // Modern Tech
    case 12:
      // return getCard13Design(); // Minimalist Design
    case 13:
      // return getCard14Design(); // Corporate Professional
    case 14:
      // return getCard15Design(); // Green Theme
    case 15:
      // return getCard16Design(); // Colorful Creative
    case 16:
      // return getCard17Design(); // Executive Premium
    case 17:
      // return getCard18Design(); // Tech Focused
    case 18:
      // return getCard19Design(); // Academic CV
    case 19:
      // return getCard20Design(); // Portfolio Resume
    default:
      return getCard1Design(); // Default to Creative Design
  }
}

static String getTemplateName(int templateId) {
  switch (templateId) {
    case 0:
      return 'Creative Design';
    case 1:
      return 'Basic Layout';
    case 2:
      return 'Modern Interface';
    case 3:
      return 'Executive Profile';
    case 4:
      return 'Simple Format';
    case 5:
      return 'Professional Simple';
    case 6:
      return 'Modern Simple';
    case 7:
      return 'Modern Professional';
    case 8:
      return 'Blue Professional';
    case 9:
      return 'Clean Professional';
    case 10:
      return 'Creative Dark Theme';
    case 11:
      return 'Modern Tech';
    case 12:
      return 'Minimalist Design';
    case 13:
      return 'Corporate Professional';
    case 14:
      return 'Green Theme';
    case 15:
      return 'Colorful Creative';
    case 16:
      return 'Executive Premium';
    case 17:
      return 'Tech Focused';
    case 18:
      return 'Academic CV';
    case 19:
      return 'Portfolio Resume';
    default:
      return 'Creative Design';
  }
}

static String getTemplateTag(int templateId) {
  switch (templateId) {
    case 0:
      return 'Creative';
    case 1:
      return 'Basic';
    case 2:
      return 'Modern';
    case 3:
      return 'Executive';
    case 4:
      return 'Simple';
    case 5:
      return 'Professional';
    case 6:
      return 'Modern';
    case 7:
      return 'Professional';
    case 8:
      return 'Professional';
    case 9:
      return 'Clean';
    case 10:
      return 'Creative';
    case 11:
      return 'Tech';
    case 12:
      return 'Minimalist';
    case 13:
      return 'Corporate';
    case 14:
      return 'Eco';
    case 15:
      return 'Creative';
    case 16:
      return 'Executive';
    case 17:
      return 'Tech';
    case 18:
      return 'Academic';
    case 19:
      return 'Portfolio';
    default:
      return 'Creative';
  }
}

  // CARD 1 - CREATIVE DESIGN TEMPLATE
static Map<String, dynamic> getCard1Design() {
  return {
    'name': 'Creative Design',
    'tag': 'Creative',
    'sections': {
      'header': {
        'backgroundColor': '#FFFFFF',
        'textColor': '#384c41',
        'fontSize': {'name': 22.0, 'title': 8.0, 'contact': 8.0},
        'layout': 'split-header',
        'imageSize': 80.0,
        'hasProfileImage': true,
        'imagePosition': 'right',
      },
      'body': {
        'sectionTitleColor': '#384c41',
        'backgroundColor': '#FFFFFF',
        'textColor': '#000000',
        'fontSize': {
          'sectionTitle': 10.0,
          'content': 8.0,
          'itemTitle': 8.0,
          'description': 8.0,
        },
        'sectionStyle': 'underline-header',
        'divider': {
          'color': '#384c41',
          'thickness': 1.0,
          'height': 0.0,
        },
      },
    },
    'layout': {
      'headerHeight': 0.0,
      'padding': 14.0,
      'showContactInfo': true,
      'skillsColumns': 3,
      'hasProfileImage': true,
      'imagePosition': 'right',
      'sidebarEnabled': false,
      'twoColumnLayout': false,
    },
    'colors': {
      'primary': '#384c41',
      'secondary': '#FFFFFF',
      'accent': '#384c41',
      'sectionBackground': '#FFFFFF',
      'bullet': '#384c41',
    },
  };
}

  // CARD 2 - BASIC LAYOUT TEMPLATE
static Map<String, dynamic> getCard2Design() {
  return {
    'name': 'Basic Layout',
    'tag': 'Basic',
    'sections': {
      'header': {
        'backgroundColor': '#B9CDC2',
        'textColor': '#000000',
        'fontSize': {'name': 28.0, 'title': 9.0, 'contact': 8.0},
        'layout': 'center-aligned',
        'imageSize': 0.0,
        'headerHeight': 150.0,
      },
      'body': {
        'sectionTitleColor': '#384c41',
        'backgroundColor': '#FFFFFF',
        'textColor': '#000000',
        'fontSize': {
          'sectionTitle': 10.0,
          'content': 8.0,
          'itemTitle': 9.0,
          'description': 8.0,
        },
        'sectionStyle': 'underline-header',
        'divider': {
          'color': '#384c41',
          'thickness': 1.0,
          'height': 0.0,
        },
      },
    },
    'layout': {
      'headerHeight': 150.0,
      'padding': 14.0,
      'showContactInfo': true,
      'skillsColumns': 3,
      'hasProfileImage': false,
      'imagePosition': 'none',
      'sidebarEnabled': false,
      'twoColumnLayout': false,
    },
    'colors': {
      'primary': '#384c41',
      'secondary': '#B9CDC2',
      'accent': '#384c41',
      'sectionBackground': '#FFFFFF',
      'bullet': '#384c41',
    },
  };
}

  // CARD 3 - MODERN INTERFACE TEMPLATE
// Design configuration method for Card 3
static Map<String, dynamic> getCard3Design() {
  return {
    'name': 'Modern Interface',
    'tag': 'Modern',
    'sections': {
      'header': {
        'backgroundColor': '#FFFFFF',
        'textColor': '#2E7D32', // Green[800]
        'fontSize': {'name': 22.0, 'title': 8.0, 'contact': 8.0},
        'layout': 'left-aligned',
        'imageSize': 0.0,
      },
      'body': {
        'sectionTitleColor': '#2E7D32', // Green[800]
        'backgroundColor': '#F5F5F5', // Grey[200]
        'textColor': '#000000',
        'fontSize': {
          'sectionTitle': 10.0,
          'content': 8.0,
          'itemTitle': 8.0,
          'description': 8.0,
        },
        'sectionStyle': 'banner-header',
      },
    },
    'layout': {
      'headerHeight': 0.0,
      'padding': 0.0,
      'showContactInfo': true,
      'skillsColumns': 3,
      'hasProfileImage': false,
      'imagePosition': 'none',
      'sidebarEnabled': false,
      'twoColumnLayout': false,
    },
    'colors': {
      'primary': '#2E7D32', // Green[800]
      'secondary': '#FFFFFF',
      'accent': '#2E7D32',
      'sectionBackground': '#F5F5F5', // Grey[200]
      'bullet': '#384c41',
    },
  };
}

  // CARD 4 - EXECUTIVE PROFILE TEMPLATE
// Design configuration method for Card 4
static Map<String, dynamic> getCard4Design() {
  return {
    'name': 'Executive Profile',
    'tag': 'Executive',
    'sections': {
      'header': {
        'backgroundColor': '#495963',
        'textColor': '#FFFFFF',
        'fontSize': {'name': 22.0, 'title': 8.0, 'contact': 8.0},
        'layout': 'left-aligned-with-image',
        'imageSize': 60.0,
      },
      'body': {
        'sectionTitleColor': '#384c41',
        'backgroundColor': '#eeeef6',
        'textColor': '#000000',
        'fontSize': {
          'sectionTitle': 10.0,
          'content': 8.0,
          'itemTitle': 8.0,
          'description': 8.0,
        },
        'sectionStyle': 'banner-header',
      },
    },
    'layout': {
      'headerHeight': 150.0,
      'padding': 0.0,
      'showContactInfo': true,
      'skillsColumns': 2,
      'hasProfileImage': true,
      'imagePosition': 'left',
      'sidebarEnabled': false,
      'twoColumnLayout': true,
      'columnSpacing': 20.0,
    },
    'colors': {
      'primary': '#495963',
      'secondary': '#FFFFFF',
      'accent': '#384c41',
      'sectionBackground': '#eeeef6',
      'bullet': '#384c41',
    },
  };
}

  // CARD 5 - SIMPLE FORMAT TEMPLATE
// Design configuration method for Card 5
static Map<String, dynamic> getCard5Design() {
  return {
    'name': 'Modern Red Theme',
    'tag': 'Modern',
    'sections': {
      'header': {
        'backgroundColor': '#A52C4A',
        'textColor': '#FFFFFF',
        'fontSize': {'name': 20.0, 'title': 10.0, 'contact': 8.0},
        'layout': 'centered-banner',
        'headerHeight': 150.0,
      },
      'body': {
        'sectionTitleColor': '#A52C4A',
        'dividerColor': '#A52C4A',
        'bulletColor': '#A52C4A',
        'fontSize': {
          'sectionTitle': 14.0,
          'content': 8.0,
          'itemTitle': 9.0,
          'description': 7.0,
        },
        'sectionStyle': 'title-divider',
      },
    },
    'layout': {
      'headerHeight': 150.0,
      'padding': 0.0,
      'showContactInfo': true,
      'skillsColumns': 3,
      'hasProfileImage': true,
      'imagePosition': 'centered',
      'sidebarEnabled': false,
      'twoColumnLayout': false,
    },
    'colors': {
      'primary': '#A52C4A',
      'secondary': '#FFFFFF',
      'accent': '#A52C4A',
      'bullet': '#A52C4A',
    },
  };
}

  // CARD 6 - PROFESSIONAL SIMPLE TEMPLATE
// Design configuration method for Card 6
static Map<String, dynamic> getCard6Design() {
  return {
    'name': 'Classic Professional',
    'tag': 'Classic',
    'sections': {
      'header': {
        'backgroundColor': '#FFFFFF',
        'textColor': '#000000',
        'fontSize': {'name': 24.0, 'title': 10.0, 'contact': 10.0},
        'layout': 'centered-single-column',
      },
      'body': {
        'sectionTitleColor': '#000000',
        'dividerColor': '#000000',
        'fontSize': {
          'sectionTitle': 14.0,
          'content': 10.0,
          'itemTitle': 10.0,
          'description': 11.0,
        },
        'sectionStyle': 'title-divider',
      },
    },
    'layout': {
      'headerHeight': 0.0,
      'padding': 16.0,
      'showContactInfo': true,
      'skillsColumns': 2,
      'hasProfileImage': false,
      'imagePosition': 'none',
      'sidebarEnabled': false,
      'twoColumnLayout': false,
      'containerWidth': 0.70,
    },
    'colors': {
      'primary': '#000000',
      'secondary': '#FFFFFF',
      'accent': '#000000',
    },
  };
}

  // CARD 7 - MODERN SIMPLE TEMPLATE
// Design configuration method for Card 7
static Map<String, dynamic> getCard7Design() {
  return {
    'name': 'Simple Format',
    'tag': 'Simple',
    'sections': {
      'header': {
        'backgroundColor': '#FFFFFF',
        'textColor': '#9C8B85',
        'fontSize': {'name': 24.0, 'title': 10.0, 'contact': 9.0},
        'layout': 'right-panel',
        'imageSize': 80.0,
      },
      'sidebar': {
        'backgroundColor': '#9C8B85',
        'headerColor': '#3F3F3F',
        'textColor': '#FFFFFF',
        'fontSize': {
          'sectionTitle': 14.0,
          'content': 9.0,
        },
        'width': 140.0,
      },
      'body': {
        'sectionTitleColor': '#000000',
        'dividerColor': '#9C8B85',
        'fontSize': {
          'sectionTitle': 16.0,
          'content': 10.0,
          'itemTitle': 11.0,
          'description': 10.0,
        },
        'sectionStyle': 'title-divider',
      },
    },
    'layout': {
      'headerHeight': 90.0,
      'padding': 16.0,
      'showContactInfo': true,
      'skillsColumns': 1,
      'hasProfileImage': true,
      'imagePosition': 'sidebar',
      'sidebarEnabled': true,
      'sidebarWidth': 140.0,
      'twoColumnLayout': true,
    },
    'colors': {
      'primary': '#9C8B85',
      'secondary': '#FFFFFF',
      'accent': '#9C8B85',
      'sidebar': '#9C8B85',
      'sidebarHeader': '#3F3F3F',
    },
  };
}

  // CARD 8 - MODERN PROFESSIONAL TEMPLATE
 // Design configuration method for Card 8
static Map<String, dynamic> getCard8Design() {
  return {
    'name': 'Modern Professional',
    'tag': 'Modern',
    'sections': {
      'header': {
        'backgroundColor': '#FFFFFF',
        'textColor': '#000000',
        'fontSize': {'name': 24.0, 'title': 14.0, 'contact': 10.0},
        'layout': 'left-aligned-with-image',
        'imageSize': 100.0,
      },
      'body': {
        'sectionTitleColor': '#A2383F',
        'dividerColor': '#A2383F',
        'bulletColor': '#A2383F',
        'fontSize': {
          'sectionTitle': 14.0,
          'content': 10.0,
          'itemTitle': 14.0,
          'description': 10.0,
        },
        'sectionStyle': 'left-header',
        'headerWidth': 120.0,
      },
    },
    'layout': {
      'headerHeight': 100.0,
      'padding': 16.0,
      'showContactInfo': true,
      'skillsColumns': 2,
      'hasProfileImage': true,
      'imagePosition': 'left',
      'sidebarEnabled': false,
      'twoColumnLayout': true,
      'leftColumnWidth': 120.0,
    },
    'colors': {
      'primary': '#A2383F',
      'secondary': '#FFFFFF',
      'accent': '#A2383F',
      'skillBackground': '#A2383F',
    },
  };
}

  // Design configuration method for Card 9
static Map<String, dynamic> getCard9Design() {
  return {
    'name': 'Professional Blue Theme',
    'tag': 'Professional',
    'sections': {
      'header': {
        'backgroundColor': '#FFFFFF',
        'textColor': '#000000',
        'fontSize': {'name': 20.0, 'title': 10.0, 'contact': 10.0},
        'layout': 'left-aligned-with-image',
        'imageSize': 80.0,
      },
      'sidebar': {
        'backgroundColor': '#0D2742',
        'textColor': '#FFFFFF',
        'fontSize': {
          'sectionTitle': 10.0,
          'content': 9.0,
        },
        'width': 124.0,
      },
      'body': {
        'sectionTitleColor': '#0D2742',
        'dividerColor': '#0D2742',
        'fontSize': {
          'sectionTitle': 16.0,
          'content': 11.0,
          'itemTitle': 10.0,
          'description': 11.0,
        },
        'sectionStyle': 'title-divider',
      },
    },
    'layout': {
      'headerHeight': 80.0,
      'padding': 10.0,
      'showContactInfo': true,
      'skillsColumns': 3,
      'hasProfileImage': true,
      'imagePosition': 'left',
      'sidebarEnabled': true,
      'sidebarWidth': 124.0,
    },
    'colors': {
      'primary': '#0D2742',
      'secondary': '#FFFFFF',
      'accent': '#0D2742',
      'sidebar': '#0D2742',
      'skillBackground': '#0D2742',
    },
  };
}
  
  
  // CARD 10 - CLEAN PROFESSIONAL TEMPLATE
  // Design configuration method
static Map<String, dynamic> getCard10Design() {
  return {
    'name': 'Clean Professional',
    'tag': 'Clean',
    'sections': {
      'header': {
        'backgroundColor': '#EFEBF6',
        'textColor': '#000000',
        'fontSize': {'name': 24.0, 'title': 11.0, 'contact': 11.0},
        'layout': 'centered-banner',
      },
      'body': {
        'sectionTitleColor': '#000000',
        'bulletColor': '#000000',
        'fontSize': {
          'sectionTitle': 18.0,
          'content': 12.0,
          'itemTitle': 14.0,
          'description': 12.0,
        },
        'sectionStyle': 'banner',
      },
    },
    'layout': {
      'headerHeight': 60.0,
      'padding': 16.0,
      'showContactInfo': true,
      'skillsColumns': 2,
      'hasProfileImage': false,
      'imagePosition': 'none',
    },
    'colors': {
      'primary': '#EFEBF6',
      'secondary': '#FFFFFF',
      'accent': '#000000',
    },
  };
}






// CARD 11 - CREATIVE DARK THEME TEMPLATE
static Map<String, dynamic> getCard11Design() {
  return {
    'name': 'Creative Dark Theme',
    'tag': 'Creative',
    'sections': {
      'header': {
        'backgroundColor': '#FFFFFF',
        'textColor': '#434A54',
        'fontSize': {'name': 20.0, 'title': 0.0, 'contact': 7.0},
        'layout': 'simple-header',
        'imageSize': 0.0,
        'hasProfileImage': false,
        'imagePosition': 'none',
      },
      'body': {
        'sectionTitleColor': '#434A54',
        'backgroundColor': '#FFFFFF',
        'textColor': '#374151',
        'fontSize': {
          'sectionTitle': 10.0,
          'content': 7.0,
          'itemTitle': 7.0,
          'description': 7.0,
        },
        'sectionStyle': 'divider-header',
        'divider': {
          'color': '#9CA3AF',
          'thickness': 1.0,
          'height': 0.0,
        },
      },
    },
    'layout': {
      'headerHeight': 0.0,
      'padding': 20.0,
      'showContactInfo': false,
      'skillsColumns': 1,
      'hasProfileImage': false,
      'imagePosition': 'none',
      'sidebarEnabled': true,
      'sidebarWidth': 30.0,
      'sidebarColor': '#434A54',
      'twoColumnLayout': false,
      'contentWidth': 520.0,
    },
    'colors': {
      'primary': '#434A54',
      'secondary': '#FFFFFF',
      'accent': '#434A54',
      'sectionBackground': '#FFFFFF',
      'bullet': '#374151',
      'textPrimary': '#374151',
      'textSecondary': '#6B7280',
      'divider': '#D1D5DB',
    },
    'typography': {
      'fontFamily': 'OpenSans',
      'nameFontWeight': 'bold',
      'sectionFontWeight': 'bold',
      'contentFontWeight': 'normal',
    },
    'spacing': {
      'sectionSpacing': 15.0,
      'itemSpacing': 5.0,
      'bulletSpacing': 5.0,
      'lineSpacing': 2.0,
    },
    'features': {
      'hasPersonalDetails': true,
      'hasProfileSummary': true,
      'hasWorkExperience': true,
      'hasEducation': true,
      'hasProjects': true,
      'hasSkills': true,
      'hasAwards': true,
      'hasHobbies': true,
      'hasCertifications': true,
      'hasLanguages': true,
      'useBulletPoints': true,
      'showSectionDividers': true,
    },
    'personalDetails': {
      'layout': 'inline',
      'labelSpacing': {
        'Name': 80.0,
        'Address': 72.0,
        'Phone number': 48.0,
        'Email address': 52.0,
        'Driving license': 50.0,
      },
      'labelStyle': 'normal',
      'valueStyle': 'bold',
    },
    'experience': {
      'layout': 'compact',
      'showPeriod': true,
      'showCompany': true,
      'useBulletPoints': true,
      'bulletSize': 3.0,
    },
    'education': {
      'layout': 'compact',
      'showPeriod': true,
      'showInstitution': true,
      'showDetails': true,
    },
    'skills': {
      'layout': 'inline-category',
      'showBullets': true,
      'bulletSize': 3.0,
      'separator': ' - ',
    },
    'projects': {
      'layout': 'compact',
      'showType': true,
      'showDescription': true,
    }
  };
}

















  // Helper method to parse color from hex string
  static Color parseColor(String colorString) {
    try {
      String hexColor = colorString.replaceAll('#', '');
      if (hexColor.length == 6) {
        hexColor = 'FF$hexColor';
      }
      return Color(int.parse(hexColor, radix: 16));
    } catch (e) {
      return Colors.black;
    }
  }

  // Get template color for UI elements
  static Color getTemplateColor(int templateId) {
    final config = getDesignConfig(templateId);
    final primaryColor = config['colors']['primary'] as String;
    return parseColor(primaryColor);
  }

































  // Get template description
static String getTemplateDescription(int templateId) {
  switch (templateId) {
    case 0:
      return 'Land your dream job in creative industries by using this resume template, which will make your application stand out';
    case 1:
      return 'Easily personalize this basic resume layout that can be completed in under ten minutes through our intuitive process';
    case 2:
      return 'It can be hard to stand out from the crowd, but this modern resume sample will take care of this';
    case 3:
      return 'Executive resume sample with a contemporary approach and eye-catching design that makes sure spotted first';
    case 4:
      return 'Simple resume layout for conservative industries, which is a minimalistic upgrade from the traditional resumes';
    case 5:
      return 'Professional and clean layout perfect for corporate environments and formal job applications';
    case 6:
      return 'Modern design with sidebar layout, ideal for showcasing skills and experience in an organized manner';
    case 7:
      return 'Contemporary professional design with red accent theme, perfect for modern job applications';
    case 8:
      return 'Professional layout with blue sidebar, excellent for corporate and tech industry roles';
    case 9:
      return 'Clean and minimalist design with purple accent theme, suitable for all professional fields';
    case 10:
      return 'Elegant two-column layout with professional typography, perfect for academic and research positions';
    case 11:
      return 'Creative design with dark accent sidebar, ideal for developers and tech professionals to showcase technical skills';
    case 12:
      return 'Modern minimalist design with clean lines and ample white space, perfect for design and creative roles';
    case 13:
      return 'Professional corporate template with traditional layout, optimized for ATS systems and formal industries';
    case 14:
      return 'Contemporary design with green accent theme, suitable for environmental and healthcare professionals';
    case 15:
      return 'Bold and creative layout with colorful sections, perfect for marketing and advertising professionals';
    case 16:
      return 'Executive-level template with premium design elements, ideal for senior management and leadership roles';
    case 17:
      return 'Tech-focused resume with modern icons and skill bars, perfect for IT and software development roles';
    case 18:
      return 'Academic CV template with publication sections, optimized for research and educational positions';
    case 19:
      return 'Creative portfolio resume with project showcase, ideal for designers, artists and creative professionals';
    case 20:
      return 'Compact and efficient single-page design, perfect for entry-level positions and career changers';
    default:
      return 'Professional resume template designed to showcase your skills and experience';
  }
}
}
