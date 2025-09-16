
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

mixin MenuIcons {
  static const IconData homeIcon = Icons.home;
  static const IconData experienceIcon = Icons.show_chart; // similar to graph
  static const IconData aboutIcon = Icons.person_outline;
  static const IconData projectIcon = Icons.folder_open;
  static const IconData contactIcon = Icons.mail_outline;
  static const IconData menuIcon = Icons.grid_view;
  static const IconData sunIcon = Icons.wb_sunny_outlined;
  static const IconData moonIcon = Icons.nights_stay_outlined;
}

mixin ProjectIcons {
  static const IconData githubIcon = FontAwesomeIcons.github;
  static const IconData playstoreIcon = Icons.shop; // no exact icon, use generic store icon
  static const IconData folderIcon = Icons.folder_open;
  static const IconData websiteIcon = Icons.link;
}

mixin ContactIcons {
  static const IconData githubIcon = FontAwesomeIcons.github;
  static const IconData twitterIcon = FontAwesomeIcons.twitter;
  static const IconData linkedinIcon = FontAwesomeIcons.linkedin;
  static const IconData instagramIcon = FontAwesomeIcons.instagram;
  static const IconData facebookIcon = FontAwesomeIcons.facebook;
  static const IconData telegramIcon = FontAwesomeIcons.telegram;
}

mixin FormIcon {
  static const IconData nameIcon = Icons.person_outline;
  static const IconData messageIcon = Icons.message_outlined;
}

mixin ExperienceIcon {
  static const IconData arrowIcon = Icons.play_arrow;
  static const IconData timeIcon = Icons.access_time_outlined;
}

mixin ToastIcons {
  static const IconData successIcon = Icons.check_circle_outline;
}

mixin TechnologiesIcon {
  static const IconData reactJsIcon = FontAwesomeIcons.react;
  static const IconData javaIcon = FontAwesomeIcons.java; // provided by fontawesome_flutter
  static const IconData pythonIcon = FontAwesomeIcons.python;
  static const IconData githubIcon = FontAwesomeIcons.github;
}

mixin SkillDisplayIcons {
  static const IconData appIcon = Icons.phone_android_outlined;
  static const IconData websiteIcon = Icons.laptop_outlined;
  static const IconData mlIcon = Icons.memory; // no exact icon for brain, memory is close
  static const IconData databaseIcon = Icons.storage_outlined;
}
