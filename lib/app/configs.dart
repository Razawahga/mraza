import 'package:flutter/material.dart';

import '../core/models/project.dart';
import '../core/models/skill_display.dart';
import '../core/models/skill_model.dart';
import '../core/models/technologies.dart';
import '../core/models/timeline_experience.dart';
import 'icons.dart';

//*Social Media Links
mixin SocialLinks {
  static const String linkedinUrl = 'https://www.linkedin.com/in/mrwahga/';
  static const String mediumLink = 'https://medium.com/@ben75930';
  static const String twitterLink = 'https://x.com/Razawahga';
  static const String githubLink = 'https://github.com/RazaWahga';
  static const String facebookLink = 'https://www.facebook.com/shashiben7997';
  static const String kMyGithubUrl = 'https://github.com/Razawahga';
  static const String kMyTelegramUrl = 'https://telegram.me/mr';
  static const String kMyInstagramUrl = 'https://wa.me/923448089100';
  static const String kMyLinkedinUrl = 'https://www.linkedin.com/in/mrWahga';
  static const String instagramLink =
      'https://www.instagram.com/shashikumar7997/';
  static const String telegramLink = 'https://t.me/shashiben';
}

//*System Defaults
mixin SystemProperties {
  static const String fontName = 'Montserrat';
  static const String titleFont = 'Lato';
}

//*Education Details
mixin EducationDetails {
  static const String collegeName = 'Islamia College Civil Lines Lahore';
  static const String collegeTimeline = '2010 - 2012';
  static const String schoolName = 'EVS';

  static const String schoolTimeline = '2014 - 2015';
  static const String universityName =
      'Imperial College of Business Studies Lahore';
  static const String universityTimeline = '2013 - 2017';

  static const String universityStream = 'BS Computer Science';
  static const String schoolStream = 'Android Development Course';
  static const String collegeStream = 'Intermediate Pre Eng.';

  static const double universityPercentage = 75.4;
  static const double schoolPercentage = 95.2;
  static const double collegePercentage = 93;
}

//*Personal details
mixin PersonalDetails {
  static const List<SkillDisplay> skillDisplayList = [
    SkillDisplay(
        title: 'Mobile Application Developement',
        color: Color(0xFFE2A599),
        iconData: SkillDisplayIcons.appIcon),
    SkillDisplay(
        title: 'Full Stack Web Developement',
        color: Color(0xFF5E57BB),
        iconData: SkillDisplayIcons.websiteIcon),
    SkillDisplay(
        title: 'AI/ML Engineering',
        color: Color(0xFFE45447),
        iconData: SkillDisplayIcons.mlIcon),
    SkillDisplay(
        title: 'Database Management',
        color: Color(0xFFFFB300),
        iconData: SkillDisplayIcons.databaseIcon)
  ];
  static const String resumeLink =
      'https://drive.google.com/file/d/1UnDYpcGgRRxAoWTdX6QIS53L9TwnufZk/view?usp=sharing';
  static const String whatsappLink = 'https://wa.me/923448089100';
  static const List<Technologies> techList = [
    Technologies(icon: TechnologiesIcon.reactJsIcon, name: 'React JS'),
    Technologies(icon: TechnologiesIcon.javaIcon, name: 'Java'),
    Technologies(icon: TechnologiesIcon.pythonIcon, name: 'Python')
  ];
  static const String githubUserName = 'shashiben';
  static const String githubDataUrl =
      'https://api.github.com/users/$githubUserName/repos';
  static List<Project> projectsList = [
    Project(
        id: '0',
        type: ['Application', 'Website'],
        title: 'Field Ops',
        githubLink: '',
        websiteLink: '',
        description:
            'Developed a comprehensive tablet-based mobile app for field technicians available on Android, iOS, and web. Features included work schedule tracking, route navigation with mapped directions, AI chatbot for real-time assistance, ticket resolution and note-taking (including voice input), truck inventory management, and performance analytics. Enhanced operational efficiency and technician productivity.',
        tools: [
          'Flutter',
          'Dart',
          'Firebase',
          'Google Maps API',
          'AI Integration'
        ]),
    Project(
        id: '1',
        type: ['Application'],
        title: 'Como School Link App',
        githubLink: '',
        websiteLink: '',
        description:
            'Developed a mobile app for students to manage their academic journey. Features included course selection, viewing course plans and schedules, grade tracking, fee payments, digital certificate downloads, admin chat, and other student services. Streamlined academic management and enhanced student engagement.',
        tools: [
          'Flutter',
          'Dart',
          'Sockets',
          'Stripe (Payment Gateway)',
          'Chat'
        ]),
    Project(
        id: '2',
        type: ['Application'],
        title: 'MoHRM App',
        githubLink: '',
        websiteLink: '',
        description:
            'Streamlined employee management with attendance tracking, leave requests, performance monitoring, payroll management, and employee profiles.',
        tools: ['Flutter', 'Dart', 'Biometrics', 'Location', 'Local IP']),
    Project(
        id: '3',
        type: ['Application'],
        title: 'Kyakhana',
        githubLink: '',
        websiteLink: '',
        description:
            'Mobile app to find restaurants offering discounts based on users’ bank cards, featuring location-based search and personalized discount recommendations.',
        tools: [
          'Flutter',
          'Dart',
          'Google Maps API',
          'REST API',
          'FCM',
          'Google Pay',
          'Google Ads'
        ]),
    Project(
        id: '4',
        type: ['Application'],
        title: 'Remote Patient Devices (RPD)',
        githubLink: '',
        websiteLink: '',
        description:
            'Remote patient monitoring app syncing data from medical devices via Bluetooth, providing alerts, graphs, and reports for health analysis.',
        tools: ['Android', 'Java', 'FCM', 'Firebase', 'Bluetooth']),
    Project(
        id: '5',
        type: ['Application'],
        title: 'Quiz Patente',
        githubLink: '',
        websiteLink: '',
        description:
            'App for preparing for the Italian driving license exam with quizzes, exam simulation, multi-language support, offline functionality, and progress tracking.',
        tools: ['Android', 'Java', 'FCM', 'Room'])
  ];
  static const List<String> skillsList = [
    'Flutter',
    'Dart',
    'Riverpod',
    'Provider',
    'Git',
    'Firebase',
    'Android',
    'IOS',
    'Java',
    'Generative AI',
    'Google Maps',
    'Stripe',
    'Native Bridging',
    'Sockets',
    'Rest Api',
    'Hive',
    'SQL Lite',
    'Room',
    'App Localization'
  ];

  static const List<ExperienceTimeline> experienceList = [
    ExperienceTimeline(
        title: 'The Daily Technologies',
        position: 'Jr. Android Developer',
        timePeriod: '2018 - 2018',
        description: [
          'As a Junior Android Developer, I built and maintained native Android apps using Java and Kotlin. I collaborated with senior developers to implement features, fix bugs, and optimize performance. This role helped me gain a solid foundation in Android development and teamwork.'
        ],
        tools: [
          'Android',
          'Java',
          'XML',
          'Retrofit',
          'Android Studio',
          'Firebase',
          'Room',
        ]),
    ExperienceTimeline(
        title: 'CT Products',
        position: 'Android Developer',
        timePeriod: '2018 - 2019',
        description: [
          'As an Android Developer, I developed and maintained high-quality Android applications using Java and Kotlin. I focused on implementing user-friendly interfaces, integrating APIs, and optimizing app performance. I worked closely with cross-functional teams to deliver reliable and efficient mobile solutions.'
        ],
        tools: [
          'Android',
          'Java',
          'XML',
          'Retrofit',
          'Android Studio',
          'Firebase',
          'Room',
        ]),
    ExperienceTimeline(
        title: 'i10Studio/VU 360 Solutions',
        position: 'Mobile App Developer',
        timePeriod: '2019 - 2025',
        description: [
          'As a Flutter Mobile App Developer, I built cross-platform applications for both Android and iOS using Flutter. I focused on creating scalable, performant, and visually appealing apps while collaborating with designers and backend teams. I integrated APIs, managed state efficiently, and ensured high-quality user experiences across devices.',
        ],
        tools: [
          'Flutter',
          'Dart',
          'Riverpod',
          'Provider',
          'Git',
          'Firebase',
          'Android',
          'IOS',
          'Generative AI',
          'Google Maps',
          'Stripe',
          'Native Bridging',
          'Sockets',
          'Rest Api',
          'Hive',
          'Room',
        ]),
  ];
  static const String email = 'raza.wahga@gmail.com';
  static List<SkillModel> featuredSkills = [
    SkillModel(name: 'Mobile Application Development', percent: 95),
  ];

  static const String userName = 'Muhammad Raza Wahga';
  static const String mySelf =
      'From 2019 to 2024, I worked as a Mobile App Developer, designing and delivering numerous scalable, user-friendly, and high-performance Flutter applications across various industries. I collaborated closely with cross-functional teams—including designers, backend developers, QA, and stakeholders—to integrate APIs, implement new features, and ensure the highest quality standards. My focus has been on building innovative solutions that enhance user experience while meeting business goals and technical requirements. Prior to this, I developed and maintained robust Android applications using Java, Kotlin, and the Android SDK. I applied modern design principles and best practices to optimize app performance, manage databases, and implement effective state management solutions. Throughout my career, I have demonstrated strong problem-solving skills, effective communication, and a commitment to staying updated with the latest mobile development trends and technologies to continuously deliver impactful results.';
  static const String shortIntro =
      'I started my career as an Android developer, building native Android applications using Java. Later, I discovered Flutter, which allows creating modern, high-performance cross-platform apps for both Android and iOS. After gaining solid experience with Flutter, my previous company recognized my skills and promoted me to Lead Mobile App Developer. Since then, I have successfully delivered numerous applications across various business domains, including e-commerce, healthcare, and finance. I am passionate about leveraging the latest Flutter features and best practices to build scalable, maintainable, and user-friendly apps. Currently, my focus remains on developing innovative and efficient Flutter applications for both Android and iOS platforms.';
  static const String intro =
      "I started my career into development as android developer.First I built android applications in native android using JAVA language.Later I heared about flutter which helps in building cross platform applications.After gaining experience in flutter,I applied to internships,through which I was able to learn communication skills and code architectures.After that I worked as a freelancer and gained experience of how to build applications in production level.Presently I'm focusing on web developement.I learnt MERN Stack.And working projects on it.";
}

const kGithubSvgPath = 'assets/icons/github.svg';
const kLinkedinSvgPath = 'assets/icons/linkedin.svg';
const kInstagramSvgPath = 'assets/icons/instagram.svg';
const kTelegramSvgPath = 'assets/icons/telegram.svg';
