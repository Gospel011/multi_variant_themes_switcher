import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:multi_variant_themes_switcher/config/app_theme.dart';
import 'package:multi_variant_themes_switcher/extensions/context_extensions.dart';
import 'package:multi_variant_themes_switcher/providers/theme_provider.dart';

class ThemesVariantsList extends StatelessWidget {
  const ThemesVariantsList({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = context.colorScheme.brightness;
    return Builder(
      builder: (context) {
        final variants = brightness == Brightness.light
            ? AppThemeVariant.lightThemes
            : AppThemeVariant.darkThemes;

        final selectedVariant = context.select(
          (ThemeProvider provider) =>
              provider.getThemeVariant(context.colorScheme.brightness),
        );

        return Column(
          children: List<Widget>.generate(variants.length, (int index) {
            final variant = variants.elementAt(index);

            return Theme(
              data: AppTheme.getThemeFromVariant(variant: variant),
              child: Builder(
                builder: (context) {
                  return ListTile(
                    selectedTileColor: context.colorScheme.secondaryContainer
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
                          .updateBrightnessThemeVariant(variant);
                    },
                  );
                },
              ),
            );
          }),
        );
      },
    );
  }
}
