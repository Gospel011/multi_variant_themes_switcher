import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:test_themes_switcher/config/app_colors.dart';
import 'package:test_themes_switcher/config/app_icons.dart';
import 'package:test_themes_switcher/config/app_theme.dart';
import 'package:test_themes_switcher/extensions/context_extensions.dart';
import 'package:test_themes_switcher/providers/theme_provider.dart';
import 'package:test_themes_switcher/presentation/widgets/toggle_switch.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeProvider>().themeMode;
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
                          final brightness = context.colorScheme.brightness;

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

                  //* TOOGLE SWITCH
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
                      context.read<ThemeProvider>().toggleTheme(context);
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

                  Builder(
                    builder: (context) {
                      final variants = brightness == Brightness.light
                          ? AppThemeVariant.lightThemes
                          : AppThemeVariant.darkThemes;

                      final selectedVariant = context.select(
                        (ThemeProvider provider) =>
                            provider.getThemeVariant(context),
                      );

                      return Column(
                        children: List<Widget>.generate(variants.length, (
                          int index,
                        ) {
                          final variant = variants.elementAt(index);

                          return Theme(
                            data: AppTheme.getThemeFromVariant(
                              variant: variant,
                            ),
                            child: Builder(
                              builder: (context) {
                                return ListTile(
                                  selectedTileColor: context
                                      .colorScheme
                                      .secondaryContainer
                                      .withValues(alpha: 0.5),
                                  selected: variant == selectedVariant,
                                  title: Text(variant.describe),
                                  trailing: AnimatedContainer(
                                    duration: Durations.medium2,
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: context.colorScheme.primary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  onTap: () {
                                    context
                                        .read<ThemeProvider>()
                                        .updateBrightnessThemeVariant(
                                          brightness,
                                          variant: variant,
                                        );
                                  },
                                );
                              },
                            ),
                          );
                        }),
                      );
                    },
                  ),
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

              GestureDetector(
                onTap: () {
                  context.read<ThemeProvider>().useSystemTheme();
                },
                child: AnimatedContainer(
                  duration: Durations.short2,
                  curve: Curves.easeOut,
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: useSystem
                        ? context.colorScheme.surfaceContainer
                        : null,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: context.colorScheme.surfaceContainer,
                    ),
                  ),
                  child: AnimatedOpacity(
                    duration: Durations.short2,
                    curve: Curves.easeOut,
                    opacity: useSystem ? 1 : 0,
                    child: Icon(
                      Icons.check,
                      size: 32,
                      color: brightness == Brightness.light
                          ? context.colorScheme.inverseSurface
                          : context.colorScheme.surface,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
