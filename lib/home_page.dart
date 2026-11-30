import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:test_themes_switcher/constants/app_colors.dart';
import 'package:test_themes_switcher/constants/app_icons.dart';
import 'package:test_themes_switcher/extensions/context_extensions.dart';
import 'package:test_themes_switcher/widgets/toggle_switch.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Brightness brightness = Brightness.light;

  final brightnessValues = Brightness.values.reversed;
  bool useSystem = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Center(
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

                        return SvgPicture.asset(
                          brightness == Brightness.light
                              ? AppIconPaths.sunColor
                              : AppIconPaths.cloudMoon,
                          width: 112,
                          height: 112,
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
                  value: brightness,
                  values: brightnessValues,
                  customIconBuilder: (context, local, global) {
                    final value = local.value;
                    final text = switch (value) {
                      Brightness.light => "Light",
                      Brightness.dark => "Dark",
                    };
                    final currentBrightness = context.colorScheme.brightness;

                    return Text(
                      text,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Color.lerp(
                          currentBrightness == Brightness.light
                              ? Theme.of(context).colorScheme.inverseSurface
                              : context.colorScheme.surface,
                          currentBrightness == Brightness.light
                              ? Theme.of(context).colorScheme.surface
                              : context.colorScheme.inverseSurface,
                          local.animationValue,
                        ),
                      ),
                    );
                  },
                  onChanged: (value) {
                    setState(() {
                      brightness = value;
                      useSystem = false;
                    });
                  },
                ),
              ],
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
                  setState(() {
                    useSystem = !useSystem;
                  });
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
                      color: context.colorScheme.surface,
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
