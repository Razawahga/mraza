import 'package:flutter_neumorphic/flutter_neumorphic.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../app/configs.dart';
import '../../../app/icons.dart';
import '../../../core/utils/ScreenUiHelper.dart';
import '../../widgets/icon_wrapper.dart';
import '../../widgets/translate_on_hover.dart';

import 'home_view_model.dart';

class HomeDesktopView extends StatelessWidget {
  final ScreenUiHelper? uiHelpers;
  final HomeViewModel? model;

  const HomeDesktopView({Key? key, this.uiHelpers, this.model})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: uiHelpers!.backgroundColor,
        body: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(60),
          child: Neumorphic(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            style: NeumorphicStyle(
              color: uiHelpers!.surfaceColor,
              depth: NeumorphicTheme.embossDepth(context),
              boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(8)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hello,I'm",
                          style: uiHelpers!.headline,
                        ),
                        Text(
                          'Muhammad Raza Wahga',
                          style: uiHelpers!.title,
                        )
                      ],
                    ),
                    Row(
                      children: [
                        TranslateOnHover(
                          child: TextButton(
                              onPressed: () => model!
                                  .navigateToUrl(PersonalDetails.resumeLink),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  'Resume',
                                  style: uiHelpers!.title,
                                ),
                              )),
                        ),
                        TranslateOnHover(
                          child: TextButton(
                              onPressed: () => model!
                                  .navigateToUrl(PersonalDetails.whatsappLink),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  'Contact',
                                  style: uiHelpers!.title,
                                ),
                              )),
                        )
                      ],
                    )
                  ],
                ),
                SizedBox(
                  height: uiHelpers!.width! * 0.05,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [

                        SizedBox.square(
                          dimension: uiHelpers!.width! * 0.25,
                          child: const PhysicalModel(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            elevation: 10,
                            child: Padding(
                              padding: EdgeInsets.all(8),
                              child: CircleAvatar(
                                foregroundImage: AssetImage('assets/images/d.jpg') ),
                            ),
                          ),
                        ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: uiHelpers!.width! * 0.3,
                          child: Text(
                            PersonalDetails.shortIntro,
                            style: uiHelpers!.body!.copyWith(
                                fontWeight: FontWeight.w400,
                                height: 1.2,
                                color: uiHelpers!.textPrimaryColor),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        IconWrrapper(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 15, vertical: 12),
                          onTap: () =>
                              model!.navigateToUrl(SocialLinks.githubLink),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _CircularLinkButton(
                                link: SocialLinks.kMyGithubUrl,
                                svgPath: kGithubSvgPath,
                              ),
                              _CircularLinkButton(
                                link:SocialLinks.kMyLinkedinUrl,
                                svgPath: kLinkedinSvgPath,
                              ),
                              _CircularLinkButton(
                                link: SocialLinks.kMyInstagramUrl,
                                svgPath: kInstagramSvgPath,
                              ),
                            ],
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ],
            ),
          ),
        ));
  }
}

class _CircularLinkButton extends StatelessWidget {
  const _CircularLinkButton({
    required this.link,
    required this.svgPath,
  });

  final String link;
  final String svgPath;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => launchUrlOnWebBrowser(link),
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(),
        backgroundColor: Colors.black,
        padding: const EdgeInsets.all(20),
      ),
      child: SvgPicture.asset(
        svgPath,
        height: 18,
        width: 18,
        colorFilter: const ColorFilter.mode(
          Colors.white,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}

Future<void> launchUrlOnWebBrowser(String url) async {
  try {
    final parsedUrl = Uri.parse(url);
    final result = await launchUrl(parsedUrl, mode: LaunchMode.externalApplication);
    if (result) return;
    debugPrint('Failed to open url: $url');
  } catch (e) {
    debugPrint('Something goes wrong when trying to open $url \nerror: $e');
  }
}
