import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:multi_variant_themes_switcher/config/app_icons.dart';
import 'package:multi_variant_themes_switcher/extensions/context_extensions.dart';
import 'package:multi_variant_themes_switcher/presentation/widgets/animated_check_box.dart';
import 'package:multi_variant_themes_switcher/presentation/widgets/themes_variants_list.dart';
import 'package:multi_variant_themes_switcher/providers/theme_provider.dart';
import 'package:multi_variant_themes_switcher/presentation/widgets/toggle_switch.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.select(
      (ThemeProvider provider) => provider.themeMode,
    );
    final useSystem = themeMode == ThemeMode.system;
    final brightness = context.colorScheme.brightness;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 30,
                children: [
                  Column(
                    spacing: 12,
                    children: [
                      //* DAY-NIGHT ICON
                      Builder(
                        builder: (context) {
                          return AnimatedCrossFade(
                            firstChild: SvgPicture.asset(
                              AppIconPaths.sunColor,
                              height: 112,
                            ),
                            secondChild: SvgPicture.asset(
                              AppIconPaths.cloudMoon,
                              height: 112,
                            ),
                            crossFadeState: brightness == Brightness.light
                                ? CrossFadeState.showFirst
                                : CrossFadeState.showSecond,
                            duration: Durations.medium2,
                            firstCurve: Curves.easeOut,
                            secondCurve: Curves.easeOut,
                          );
                        },
                      ),

                      //* HEADER TEXT
                      Text(
                        "Choose a style",
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 20,
                          color: Theme.of(context).colorScheme.inverseSurface,
                        ),
                      ),

                      //* SUBTITLE
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          "Pop or subtle. Day or night. Customize your interface",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),

                  //* TOGGLE SWITCH
                  ToggleSwitch(
                    value: context.colorScheme.brightness,
                    values: Brightness.values.reversed,
                    customIconBuilder: (context, local, global) {
                      final value = local.value;
                      final text = switch (value) {
                        Brightness.light => "Light",
                        Brightness.dark => "Dark",
                      };

                      return Text(
                        text,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Color.lerp(
                            brightness == Brightness.light
                                ? Theme.of(context).colorScheme.inverseSurface
                                : context.colorScheme.surface,
                            brightness == Brightness.light
                                ? Theme.of(context).colorScheme.surface
                                : context.colorScheme.inverseSurface,
                            local.animationValue,
                          ),
                        ),
                      );
                    },
                    onChanged: (value) {
                      context.read<ThemeProvider>().toggleTheme(
                        currentBrightness: context.colorScheme.brightness,
                      );
                    },
                  ),

                  //* VARIANTS SECTION
                  Row(
                    children: [
                      Text(
                        "Variants",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  ThemesVariantsList(),
                ],
              ),
            ),
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16, bottom: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Use system",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),

              AnimatedCheckBox(
                value: useSystem,
                onChanged: (newValue) {
                  context.read<ThemeProvider>().useSystemTheme();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
